#!/usr/bin/env python3
"""Compact quadratic certificate for the entire C4 profile tail t>=4096.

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
    path = DEST / "compact_certificate.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["threshold"] == 4096 and data["multiplier_degree"] == 0
    assert data["q"] == ["2*t", "t", "1", "t/8", "1"]
    assert data["c"] == ["1/6"] * 4 + ["1/3"]
    assert data["scaled_input_monomials"] == [[128, 3], [1024, 0], [1, 2], [512, 2], [128, 1]]
    y = data["separator_coefficients_ascending"]
    assert y == [[-192], [8000, 1920, 1], [-523456], [896, 128], [320]]
    zc, ze = zip(*data["scaled_input_monomials"])
    h = data["threshold"]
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
    checked = 0
    for m, p in coefficients.items():
        if m == central:
            continue
        translated = shift(p, h)
        assert p and all(c >= 0 for c in translated) and translated[0] > 0
        checked += len(translated)
    assert checked == 727
    A = []
    for j in range(4):
        A = add(A, mul(y[j], monomial(ze[j], zc[j])))
    assert A == data["uniform_moving_polynomial_ascending"] == [8192000, 1966080, -63680, 40960]
    assert all(c >= 0 for c in shift(A, h)) and shift(A, h)[0] > 0
    S = [1024, 0, 513, 128]
    uniform = []
    for m, p in coefficients.items():
        if m[4] == 0:
            uniform = add(uniform, p)
    assert uniform == scale(mul(mul(S, mul(S, S)), A), 4)
    target = []
    for j, k, c in [(0, 3, 64), (1, 0, 1024), (2, 3, 1), (3, 2, 4096), (4, 2, 256)]:
        target = add(target, mul(y[j], monomial(k, c)))
    assert target == data["target_numerator_polynomial_ascending"] == [8192000, 1966080, 3752960, -11456]
    assert data["target_denominator_polynomial_ascending"] == [1024, 0, 4352, 65]
    negative_target = shift(scale(target, -1), h)
    assert all(c >= 0 for c in negative_target) and negative_target[0] > 0
    assert y[4] == [320]
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "threshold": h,
        "solver": "none; exact univariate polynomial identities and coefficient signs",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer arithmetic; exact binomial translation",
        "python": platform.python_version(), "interval_precision": "not used",
        "separator_degrees": [len(p)-1 for p in y],
        "quartic_seed_monomials": 70, "strict_noncentral_polynomials": 69,
        "shifted_noncentral_coefficients_checked": checked,
        "maximum_coefficient_degree": max(len(p)-1 for p in coefficients.values()),
        "uniform_moving_numerator": A, "target_numerator": target,
        "strict_fixed_coordinate": 320, "all_real_parameters_at_least_threshold": True,
        "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Entire real tail exact coefficient signs PASS; cyclic-AMGM/phase bridge analytic, new Lean pending",
        "scope": "Compact alternative to the preserved high-degree tail; no sample interpolation or universal C4 claim",
    }
    if args.write_check:
        (DEST / "compact_exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
