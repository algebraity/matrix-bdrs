#!/usr/bin/env python3
"""Exact quartic alternative certificates at two already excluded profiles.

Direct625-term expansion checks C4 invariance, all noncentral coefficients,
the uniform-moving condition and the negative target. The analytic cyclic
AMGM positivity theorem and its Lean bridge are separately documented.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from math import lcm
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT/"results/5columns/cyclic_quartic_center_reduction"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def verify(data):
    assert data["q_exponents"] in ([14, 13, 0, 10, 0], [13, 12, 0, 9, 0])
    assert data["permutation"] == [3, 0, 1, 2, 4] and data["multiplier_degree"] == 0
    c = list(map(Q, data["c"]))
    assert c == [Q(1, 6)]*4+[Q(1, 3)]
    q = [Q(2)**e for e in data["q_exponents"]]
    z = [q[(j+1)%4]**2/q[(j+2)%4] for j in range(4)]+[Q(1)]
    scale = lcm(*(v.denominator for v in z))
    Z = [int(scale*v) for v in z]
    y = list(map(int, data["integer_separator"]))
    alpha = sum(cj*zj/qj for cj, zj, qj in zip(c, z, q))
    target = [cj*zj/(alpha*qj) for cj, zj, qj in zip(c, z, q)]
    value = sum(a*b for a, b in zip(y, target))
    assert value == Q(data["target_dot"]) < 0
    coeff = defaultdict(int)
    for columns in product(range(5), repeat=4):
        power = [0]*5
        weight = 1
        for row, j in enumerate(columns):
            power[(j-row)%4 if j < 4 else 4] += 1
            weight *= Z[j]
        coeff[tuple(power)] += weight*sum(y[j]*columns.count(j) for j in range(5))
    assert len(coeff) == 70
    assert all(sum(m) == 4 for m in coeff)
    for m, a in coeff.items():
        rotated = (m[3], m[0], m[1], m[2], m[4])
        assert coeff[rotated] == a
    center = (1, 1, 1, 1, 0)
    assert coeff[center] < 0
    assert min(v for m, v in coeff.items() if m != center) >= 0
    uniform = sum(v for m, v in coeff.items() if m[4] == 0)
    assert uniform >= 0
    # Independent direct uniform-seed response and polynomial normalization.
    S = sum(Z[:4])
    assert uniform == 4*S**3*sum(y[j]*Z[j] for j in range(4))
    slope = Q(y[4])-sum(y[j]*z[j] for j in range(4))/sum(z[:4])
    assert slope == Q(data["source_fiber_slope"]) == 0
    return {
        "q_exponents": data["q_exponents"], "quartic_coefficients": len(coeff),
        "nonnegative_noncentral_coefficients": 69,
        "positive_noncentral_coefficients": sum(v > 0 for m, v in coeff.items() if m != center),
        "zero_noncentral_coefficients": sum(v == 0 for m, v in coeff.items() if m != center),
        "negative_central_coefficient": str(coeff[center]),
        "uniform_moving_coefficient_sum": str(uniform), "target_dot": str(value),
        "fiber_slope": str(slope), "integer_denominator_scale": scale,
        "cyclic_coefficient_invariance": "PASS",
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write-check", action="store_true")
    args = ap.parse_args()
    started = utc()
    path = DEST/"profiles.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    assert len(data["profiles"]) == 2
    checks = [verify(packet) for packet in data["profiles"]]
    result = {
        "started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
        "solver": "none; independent625-term integer expansion",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction", "python": platform.python_version(),
        "checks": checks, "data_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Finite quartic/target checks PASS; generic cyclic-AMGM proof and semantic Lean binding separate",
        "scope": "Alternative certificates at two already excluded profiles; no new positive matrix or universal C4 exclusion",
    }
    if args.write_check:
        (DEST/"profile_exact_check.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
