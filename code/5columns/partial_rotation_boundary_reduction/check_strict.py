#!/usr/bin/env python3
"""Replay the additive strictification of the new boundary-profile certificate.

This checker independently convolves four positive linear forms, rather
than importing a search generator or the original625-choice checker.
Only boundary coefficients are required to be positive. The affine
response theorem, not whole-polynomial coefficient positivity, supplies
the positive-seed conclusion. No profile box is computed here.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
from functools import reduce
from math import gcd
import hashlib
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/boundary_profile_13_12_0_9"
ORIGINAL_SHA = "3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def linear(values):
    return {tuple(int(i == j) for i in range(5)): v
            for j, v in enumerate(values) if v}


def multiply(left, right):
    answer = defaultdict(int)
    for a, v in left.items():
        for b, w in right.items():
            answer[tuple(i + j for i, j in zip(a, b))] += v * w
    return dict(answer)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-check", action="store_true")
    args = parser.parse_args()
    started = utc()
    old_raw = (DEST / "witness.json").read_bytes()
    assert hashlib.sha256(old_raw).hexdigest() == ORIGINAL_SHA
    old = json.loads(old_raw)
    path = DEST / "strict_witness.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["original_witness_sha256"] == ORIGINAL_SHA
    assert data["q_exponents"] == old["q_exponents"] == [13, 12, 0, 9, 0]
    assert data["permutation"] == old["permutation"] == [3, 0, 1, 2, 4]
    assert data["c"] == old["c"] == ["1/6"] * 4 + ["1/3"]
    assert data["multiplier_degree"] == old["multiplier_degree"] == 1
    q = [Q(2) ** e for e in data["q_exponents"]]
    z = [q[(j + 1) % 4] ** 2 / q[(j + 2) % 4] for j in range(4)] + [Q(1)]
    Z = [512 * value for value in z]
    assert all(value.denominator == 1 for value in Z)
    Z = list(map(int, Z))
    assert Z == [2 ** 33, 1, 2 ** 14, 2 ** 23, 512]
    c = list(map(Q, data["c"]))
    alpha = sum(cj * zj / qj for cj, zj, qj in zip(c, z, q))
    p = [cj * zj / (alpha * qj) for cj, zj, qj in zip(c, z, q)]
    assert sum(p) == 1
    old_y = list(map(int, old["integer_separator"]))
    old_target = sum(yj * pj for yj, pj in zip(old_y, p))
    assert old_target == Q(old["target_dot"]) < 0
    epsilon = Q(data["epsilon"])
    scalar = Q(data["strictification_scalar"])
    y = list(map(int, data["integer_separator"]))
    assert epsilon == -old_target / 2 and scalar > 0
    assert list(map(Q, y)) == [scalar * (v + epsilon) for v in old_y]
    assert reduce(gcd, map(abs, y)) == 1
    target = sum(yj * pj for yj, pj in zip(y, p))
    assert target == scalar * old_target / 2 == Q(data["target_dot"]) < 0

    forms = []
    for t in range(4):
        coefficients = [0] * 5
        for j in range(5):
            coefficients[(j - t) % 4 if j < 4 else 4] += Z[j]
        forms.append(linear(coefficients))
    denominator = {(0, 0, 0, 0, 0): 1}
    for form in forms:
        denominator = multiply(denominator, form)
    assert len(denominator) == 70 and min(denominator.values()) > 0
    seed_sum = linear([1] * 5)
    denominator = multiply(denominator, seed_sum)
    assert len(denominator) == 126 and min(denominator.values()) > 0

    features = []
    for j in range(5):
        feature = defaultdict(int)
        for t in range(4):
            numerator = [0] * 5
            numerator[(j - t) % 4 if j < 4 else 4] = Z[j]
            term = linear(numerator)
            for h, form in enumerate(forms):
                if h != t:
                    term = multiply(term, form)
            for m, v in term.items():
                feature[m] += v
        features.append(multiply(feature, seed_sum))
    assert all(sum(feature.get(m, 0) for feature in features) == 4 * v
               for m, v in denominator.items())

    old_poly = {m: sum(old_y[j] * features[j].get(m, 0) for j in range(5))
                for m in denominator}
    poly = {m: sum(y[j] * features[j].get(m, 0) for j in range(5))
            for m in denominator}
    assert all(Q(poly[m]) == scalar * (old_poly[m] + 4 * epsilon * v)
               for m, v in denominator.items())
    face = {m: v for m, v in poly.items() if 0 in m}
    assert len(face) == 125
    assert all(old_poly[m] >= 0 for m in face)
    assert min(face.values()) > 0
    interior = {m: v for m, v in poly.items() if 0 not in m}
    assert set(interior) == {(1, 1, 1, 1, 1)}
    old_slope = Q(old_y[4]) - sum(old_y[j] * z[j] for j in range(4)) / sum(z[:4])
    slope = Q(y[4]) - sum(y[j] * z[j] for j in range(4)) / sum(z[:4])
    assert slope == scalar * old_slope < 0

    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "multiplier_degree": 1,
        "solver": "none; independent sparse polynomial convolution",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction", "python": platform.python_version(),
        "positive_boundary_coefficients": len(face), "zero_boundary_coefficients": 0,
        "minimum_boundary_coefficient": str(min(face.values())),
        "full_support_coefficient": str(interior[(1, 1, 1, 1, 1)]),
        "negative_full_support_coefficients": sum(v < 0 for v in interior.values()),
        "target_dot": str(target), "epsilon": str(epsilon),
        "fiber_slope_sign": "strictly negative; unchanged before positive integer scaling",
        "original_witness_sha256": ORIGINAL_SHA,
        "strict_witness_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Exact strict boundary arithmetic PASS; generic affine/robustness proofs analytic, specialized Lean pending",
        "scope": "Fixed profile and qualitative nearby profile region; no concrete q-box or universal C4 assertion",
    }
    if args.write_check:
        (DEST / "strict_exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
