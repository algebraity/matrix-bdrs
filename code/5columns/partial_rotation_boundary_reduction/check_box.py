#!/usr/bin/env python3
"""Exact interval box for the strict boundary-profile separator.

Only the125 retained face coefficients must be positive. The full-support
coefficient is recorded but imposes no condition. The audited affine
response proof supplies the interior-seed implication, with Lean pending.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT/"results/5columns/boundary_profile_13_12_0_9"
STRICT_SHA = "ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6"
HELPER = ROOT/"code/5columns/partial_rotation_polynomial_separator/check_box.py"
HELPER_SHA = "077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2"
assert hashlib.sha256(HELPER.read_bytes()).hexdigest() == HELPER_SHA
spec = importlib.util.spec_from_file_location("frozen_c4_interval_arithmetic", HELPER)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
Interval, elevate = module.Interval, module.elevate


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def bounds(data, delta):
    centers = [Q(2)**e for e in data["q_exponents"]]
    q = [Interval(v*(1-delta), v*(1+delta)) for v in centers[:4]]+[Interval(1)]
    a = Interval((1-delta)/6, (1+delta)/6)
    c = [a]*4+[Interval(1-4*a.hi, 1-4*a.lo)]
    assert min(v.lo for v in q+c)>0
    z = [q[(j+1)%4]*q[(j+1)%4]/q[(j+2)%4] for j in range(4)]+[Interval(1)]
    y = list(map(int, data["integer_separator"]))
    target = sum((y[j]*c[j]*z[j]/q[j] for j in range(5)), Interval())
    alpha = sum((c[j]*z[j]/q[j] for j in range(5)), Interval())
    assert alpha.lo > 0
    Z = [512*v for v in z]
    base = defaultdict(Interval)
    for columns in product(range(5), repeat=4):
        monomial = [0]*5
        value = Interval(1)
        for row, j in enumerate(columns):
            monomial[(j-row)%4 if j < 4 else 4] += 1
            value = value*Z[j]
        scalar = sum(y[j]*columns.count(j) for j in range(5))
        key = tuple(monomial)
        base[key] = base[key]+scalar*value
    assert len(base) == 70
    poly = elevate(base)
    assert len(poly) == 126
    face = {m: v for m, v in poly.items() if 0 in m}
    assert len(face) == 125
    if delta == 0:
        assert target.lo == target.hi
        assert target.lo/alpha.lo == Q(data["target_dot"])
        assert all(v.lo == v.hi for v in poly.values())
        prior = json.loads((DEST/"strict_exact_check.json").read_text())
        assert min(v.lo for v in face.values()) == Q(prior["minimum_boundary_coefficient"])
        assert poly[(1, 1, 1, 1, 1)].hi < 0
    passed = min(v.lo for v in face.values()) > 0 and target.hi < 0
    return passed, q, c, poly, target


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write", action="store_true")
    args = ap.parse_args()
    started = utc()
    raw = (DEST/"strict_witness.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest() == STRICT_SHA
    data = json.loads(raw)
    assert data["q_exponents"] == [13, 12, 0, 9, 0]
    assert data["permutation"] == [3, 0, 1, 2, 4]
    assert data["multiplier_degree"] == 1 and bounds(data, Q(0))[0]
    path = DEST/"box_certificate.json"
    exponents = ([json.loads(path.read_text())["relative_radius_exponent"]]
                 if path.exists() and not args.write else range(2, 101))
    for k in exponents:
        delta = Q(1, 2**k)
        passed, q, c, poly, target = bounds(data, delta)
        if passed:
            break
    else:
        raise RuntimeError("No strict boundary interval certificate found; no conclusion")
    certificate = {
        "columns": 5, "period": 4, "permutation": data["permutation"],
        "center_q_exponents": data["q_exponents"], "multiplier_degree": 1,
        "relative_halfwidth": str(delta), "relative_radius_exponent": k,
        "q_intervals": [v.encode() for v in q],
        "column_marginal_intervals": [v.encode() for v in c],
        "column_marginal_constraint": "c0=c1=c2=c3=a;c4=1-4a",
        "strict_witness_sha256": STRICT_SHA, "interval_helper_sha256": HELPER_SHA,
        "target_numerator_interval": target.encode(),
        "checked_boundary_coefficients": 125,
        "polynomial_coefficient_intervals": [
            {"monomial": list(m), "interval": v.encode(), "retained": 0 in m}
            for m, v in sorted(poly.items())],
        "verification": "Strictly positive retained-face lower bounds and negative target upper bound; affine analytic bridge audited, specialized Lean pending",
        "scope": "Restricted rotating q/invariant-c box at all positive row counts; interior coefficient unconstrained; no general C4/convergence claim",
    }
    if args.write:
        path.write_text(json.dumps(certificate, indent=2)+"\n")
    else:
        assert json.loads(path.read_text()) == certificate
    result = {
        "started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
        "relative_halfwidth": str(delta), "relative_radius_exponent": k,
        "positive_boundary_coefficient_intervals": 125,
        "minimum_boundary_lower_bound": str(min(v.lo for m, v in poly.items() if 0 in m)),
        "target_numerator_upper_bound": str(target.hi),
        "solver": "none; exact rational interval arithmetic",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded rational endpoints; no rounding", "python": platform.python_version(),
        "strict_witness_sha256": STRICT_SHA, "interval_helper_sha256": HELPER_SHA,
        "certificate_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "PASS; boundary/box semantic Lean binding pending",
    }
    if args.write:
        (DEST/"box_exact_check.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
