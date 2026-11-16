#!/usr/bin/env python3
"""Exact polynomial certificate for the entire C4 profile tail t>=4096.

All univariate polynomials use ascending integer coefficient lists. The
checker reconstructs625 quartic seed choices, verifies identities, and
checks coefficients after the EXACT substitution t=4096+u. It imports
neither SymPy nor a solver and draws no sign conclusions from samples.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from math import comb
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/parametric_quartic_tail"
PROFILE_SHA = "03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a


def add(a, b):
    c = [0] * max(len(a), len(b))
    for i, v in enumerate(a):
        c[i] += v
    for i, v in enumerate(b):
        c[i] += v
    return trim(c)


def scale(a, q):
    return trim([v * q for v in a])


def mul(a, b):
    c = [0] * (len(a) + len(b) - 1) if a and b else []
    for i, v in enumerate(a):
        for j, w in enumerate(b):
            c[i + j] += v * w
    return trim(c)


def monomial(k, value=1):
    return [0] * k + [value]


def shift(a, h):
    # Binomial theorem, not evaluation at a finite list of parameters.
    return [sum(a[k] * comb(k, j) * h ** (k - j)
                for k in range(j, len(a))) for j in range(len(a))]


def evaluate(a, t):
    answer = 0
    for c in reversed(a):
        answer = answer * t + c
    return answer


def rotate(m):
    return (m[3], m[0], m[1], m[2], m[4])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-check", action="store_true")
    args = parser.parse_args()
    started = utc()
    path = DEST / "certificate.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["threshold"] == 4096 and data["multiplier_degree"] == 0
    assert data["c"] == ["1/6"] * 4 + ["1/3"]
    assert data["scaled_input_monomials"] == [[128, 3], [1024, 0], [1, 2], [512, 2], [128, 1]]
    y = data["separator_coefficients_ascending"]
    assert len(y) == 5 and all(all(type(v) is int for v in row) for row in y)
    assert [len(row) - 1 for row in y] == [23, 25, 23, 24, 23]
    h = data["threshold"]
    zc, ze = zip(*data["scaled_input_monomials"])

    # Each row entry is one monomial in t. Enumerate numerator positions
    # via the count of each selected column in a denominator-product term.
    features = {}
    for columns in product(range(5), repeat=4):
        seed_monomial = [0] * 5
        value, degree = 1, 0
        for row, j in enumerate(columns):
            seed_monomial[(j - row) % 4 if j < 4 else 4] += 1
            value *= zc[j]
            degree += ze[j]
        row = features.setdefault(tuple(seed_monomial), [defaultdict(int) for _ in range(5)])
        for j in range(5):
            row[j][degree] += value * columns.count(j)
    assert len(features) == 70
    coefficients = {}
    for m, row in features.items():
        polynomial = []
        for j in range(5):
            feature = [row[j].get(k, 0) for k in range(max(row[j], default=-1) + 1)]
            polynomial = add(polynomial, mul(y[j], feature))
        coefficients[m] = polynomial
    assert all(coefficients[rotate(m)] == p for m, p in coefficients.items())
    central = (1, 1, 1, 1, 0)
    nonzero, zeros, checked = [], [], 0
    for m, p in coefficients.items():
        if m == central:
            continue
        translated = shift(p, h)
        assert all(c >= 0 for c in translated)
        if p:
            assert translated[0] > 0
            nonzero.append(m)
        else:
            zeros.append(m)
        checked += len(translated)
    assert len(nonzero) == 57 and len(zeros) == 12 and checked == 1902
    expected_zeros = {tuple(m) for m in data["identically_zero_seed_monomials"]}
    assert set(zeros) == expected_zeros

    S = [1024, 0, 513, 128]
    slope = mul(S, y[4])
    for j in range(4):
        slope = add(slope, scale(mul(y[j], monomial(ze[j], zc[j])), -1))
    assert not slope
    uniform = []
    for m, p in coefficients.items():
        if m[4] == 0:
            uniform = add(uniform, p)
    assert uniform == scale(mul(mul(mul(S, S), mul(S, S)), y[4]), 4)
    fixed_translated = shift(y[4], h)
    assert all(c >= 0 for c in fixed_translated) and fixed_translated[0] > 0

    # p=(64t^3,1024,t^3,4096t^2,256t^2)/(65t^3+4352t^2+1024).
    numerators = [monomial(3, 64), [1024], monomial(3), monomial(2, 4096), monomial(2, 256)]
    denominator = [1024, 0, 4352, 65]
    assert add(add(add(numerators[0], numerators[1]), numerators[2]),
               add(numerators[3], numerators[4])) == denominator
    target = []
    for yi, pi in zip(y, numerators):
        target = add(target, mul(yi, pi))
    negative_target = shift(scale(target, -1), h)
    assert len(target) - 1 == 26
    assert all(c >= 0 for c in negative_target) and negative_target[0] > 0

    # These comparisons establish provenance, not signs between parameters.
    old_path = ROOT / "results/5columns/cyclic_quartic_center_reduction/profiles.json"
    old_raw = old_path.read_bytes()
    assert hashlib.sha256(old_raw).hexdigest() == PROFILE_SHA == data["source_profiles_sha256"]
    for old in json.loads(old_raw)["profiles"]:
        t = 2 ** old["q_exponents"][1]
        old_y = list(map(int, old["integer_separator"]))
        values = [evaluate(yi, t) for yi in y]
        assert values[4] > 0 and old_y[4] > 0
        assert all(values[j] * old_y[4] == old_y[j] * values[4] for j in range(5))
        value = Q(evaluate(target, t), evaluate(denominator, t))
        assert value == Q(values[4], old_y[4]) * Q(old["target_dot"]) < 0

    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "threshold": h,
        "solver": "none; exact univariate polynomial identities and coefficient signs",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction; binomial coefficient translation",
        "python": platform.python_version(), "interval_precision": "not used",
        "separator_degrees": [len(row) - 1 for row in y],
        "quartic_seed_monomials": 70, "noncentral_positive_polynomials": 57,
        "identically_zero_noncentral_polynomials": 12,
        "shifted_noncentral_coefficients_checked": checked,
        "maximum_feature_coefficient_degree": max(len(p) - 1 for p in coefficients.values()),
        "fixed_separator_shift_positive": True, "negative_target_degree": len(target) - 1,
        "negative_target_shift_positive": True, "zero_slope_identity": True,
        "uniform_moving_identity": True, "both_frozen_vectors_proportional": True,
        "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Entire real tail verified by exact coefficient signs; cyclic-AMGM and phase bridge analytic, specialized Lean pending",
        "scope": "All positive kernels/row counts at this one-parameter rotating profile; no universal C4/convergence theorem",
    }
    if args.write_check:
        (DEST / "exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
