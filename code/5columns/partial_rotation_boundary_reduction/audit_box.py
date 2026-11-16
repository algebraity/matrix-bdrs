#!/usr/bin/env python3
"""Independent replay of the frozen forbidden q/marginal box.

No solver, floating-point interval library or search is used. Bound every
coefficient of the fixed degree-five boundary separator directly over one fixed box.
"""
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT/"results/5columns/boundary_profile_13_12_0_9"
SOURCE = DEST/"strict_witness.json"
PIN = "ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6"
BOX_PATH = DEST/"box_certificate.json"


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def times_scalar(c, a):
    lo, hi = c*a[0], c*a[1]
    return (lo, hi) if c >= 0 else (hi, lo)


def times_positive(a, b):
    assert 0 < a[0] <= a[1] and 0 < b[0] <= b[1]
    return a[0]*b[0], a[1]*b[1]


def divide_positive(a, b):
    assert 0 < b[0] <= b[1]
    values = [x/y for x in a for y in b]
    return min(values), max(values)


def elevate(poly):
    out = defaultdict(lambda: (Q(0), Q(0)))
    for monomial, interval in poly.items():
        for j in range(5):
            power = list(monomial)
            power[j] += 1
            key = tuple(power)
            out[key] = add(out[key], interval)
    return out


def main():
    started = datetime.now(timezone.utc).isoformat()
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == PIN
    data = json.loads(raw)
    box_raw = BOX_PATH.read_bytes()
    box = json.loads(box_raw)
    radius = Q(box["relative_halfwidth"])
    assert radius == Q(1, 2**17) and box["relative_radius_exponent"] == 17
    assert box["strict_witness_sha256"] == PIN
    author_check = json.loads((DEST/"box_exact_check.json").read_text())
    assert hashlib.sha256(box_raw).hexdigest() == author_check["certificate_sha256"]
    author_path = ROOT/"code/5columns/partial_rotation_boundary_reduction/check_box.py"
    assert hashlib.sha256(author_path.read_bytes()).hexdigest() == author_check["checker_sha256"]
    helper_path = ROOT/"code/5columns/partial_rotation_polynomial_separator/check_box.py"
    helper_sha = hashlib.sha256(helper_path.read_bytes()).hexdigest()
    assert helper_sha == box["interval_helper_sha256"] == "077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2"
    assert box["center_q_exponents"] == data["q_exponents"] == [13, 12, 0, 9, 0]
    assert box["permutation"] == data["permutation"] == [3, 0, 1, 2, 4]
    assert box["multiplier_degree"] == 1 and box["checked_boundary_coefficients"] == 125
    q0 = [Q(2)**e for e in data["q_exponents"]]
    y = list(map(int, data["integer_separator"]))
    q = [(v*(1-radius), v*(1+radius)) for v in q0[:4]]+[(Q(1), Q(1))]
    assert [[str(v) for v in I] for I in q] == box["q_intervals"]
    assert q[0][0] > q[2][1]
    z = []
    for j in range(4):
        previous = q[(j+1) % 4]
        previous2 = q[(j+2) % 4]
        z.append(divide_positive(times_positive(previous, previous), previous2))
    z.append((Q(1), Q(1)))
    integer_z = [times_scalar(512, v) for v in z]
    polynomial = defaultdict(lambda: (Q(0), Q(0)))
    for columns in product(range(5), repeat=4):
        power = [0]*5
        interval = (Q(1), Q(1))
        for i, j in enumerate(columns):
            power[(j-i) % 4 if j < 4 else 4] += 1
            interval = times_positive(interval, integer_z[j])
        coefficient = sum(y[j] for j in columns)
        key = tuple(power)
        polynomial[key] = add(polynomial[key], times_scalar(coefficient, interval))
    assert len(polynomial) == 70
    polynomial = elevate(polynomial)
    assert len(polynomial) == 126
    face = {m: I for m, I in polynomial.items() if 0 in m}
    assert len(face) == 125
    minimum = min(interval[0] for interval in face.values())
    assert minimum > 0
    expected = [{"monomial": list(m), "interval": [str(v) for v in I], "retained": 0 in m}
                for m, I in sorted(polynomial.items())]
    assert expected == box["polynomial_coefficient_intervals"]

    # The moving marginal equals a; the fixed marginal is exactly1-4a.
    a = (Q(1,6)*(1-radius), Q(1,6)*(1+radius))
    b = (1-4*a[1], 1-4*a[0])
    assert 0 < a[0] <= a[1] and 0 < b[0] <= b[1]
    c = [a]*4+[b]
    assert [[str(v) for v in I] for I in c] == box["column_marginal_intervals"]
    numerator, alpha = (Q(0), Q(0)), (Q(0), Q(0))
    for j in range(5):
        term = divide_positive(times_positive(c[j], z[j]), q[j])
        numerator = add(numerator, times_scalar(y[j], term))
        alpha = add(alpha, term)
    assert numerator[1] < 0 and alpha[0] > 0
    assert list(map(str,numerator)) == box["target_numerator_interval"]
    target_dot = divide_positive(numerator, alpha)
    assert target_dot[1] < 0
    result = {"status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "columns": 5, "period": 4, "permutation": [3,0,1,2,4],
        "q_center": list(map(str,q0)), "q_relative_radius": str(radius),
        "q_fixed_coordinate": "q4=1", "q_box": [[str(v) for v in I] for I in q],
        "marginal_formula": "c=(a,a,a,a,1-4a)", "a_box": list(map(str,a)),
        "fixed_separator_sha256": PIN, "checked_boundary_coefficient_count": len(face), "all_coefficient_intervals_checked": len(polynomial),
        "box_certificate_sha256": hashlib.sha256(box_raw).hexdigest(),
        "author_checker_sha256": author_check["checker_sha256"],
        "author_helper_sha256": helper_sha,
        "all_published_interval_endpoints_matched": True,
        "all_retained_boundary_lower_bounds_positive": True, "full_support_coefficient_unconstrained": True,
        "minimum_polynomial_coefficient_lower_bound": str(minimum),
        "cleared_target_numerator_upper_bound": str(numerator[1]),
        "target_dot_upper_bound": str(target_dot[1]),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "arithmetic": "unbounded Fraction interval endpoints; exact outward algebra",
        "solver": "none; one prescribed parameter box", "solver_variables": 0, "solver_assertions": 0,
        "interval_precision": "exact rational; no numerical rounding",
        "scope": "All positive row counts/kernels at every rotating profile in this q/invariant-c box via audited affine boundary proof; specialized Lean pending"}
    (DEST/"AGENT4_BOX_REPLAY.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result), flush=True)


if __name__ == '__main__':
    main()
