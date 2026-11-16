#!/usr/bin/env python3
"""Independent exact replay of one strict boundary-face profile separator.

Expand625 integer terms directly, check every retained face coefficient,
and the negative target. The affine boundary reduction is an audited
analytic theorem, separate from the finite arithmetic and pending Lean.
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
DEST = ROOT/"results/5columns/boundary_profile_13_12_0_9"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def elevate(poly):
    out = defaultdict(int)
    for monomial, value in poly.items():
        for j in range(5):
            power = list(monomial)
            power[j] += 1
            out[tuple(power)] += value
    return out


def response(seed, z):
    rows = [[z[j]*seed[(j-i)%4] for j in range(4)]+[seed[4]] for i in range(4)]
    totals = list(map(sum, rows))
    assert min(totals)>0
    return [sum((row[j]/total for row, total in zip(rows, totals)), Q(0))/4
            for j in range(5)]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write-check", action="store_true")
    args = ap.parse_args()
    started = utc()
    path = DEST/"witness.json"
    data = json.loads(path.read_text())
    assert data["q_exponents"] == [13, 12, 0, 9, 0]
    assert data["permutation"] == [3, 0, 1, 2, 4] and data["multiplier_degree"] == 1
    c = list(map(Q, data["c"]))
    assert c == [Q(1, 6)]*4+[Q(1, 3)]
    q = [Q(2)**e for e in data["q_exponents"]]
    z = [q[(j+1)%4]**2/q[(j+2)%4] for j in range(4)]+[Q(1)]
    alpha = sum(cj*zj/qj for cj, zj, qj in zip(c, z, q))
    target = [cj*zj/(alpha*qj) for cj, zj, qj in zip(c, z, q)]
    y = list(map(int, data["integer_separator"]))
    target_dot = sum(a*b for a, b in zip(y, target))
    assert target_dot == Q(data["target_dot"]) < 0
    scale = lcm(*(v.denominator for v in z))
    Z = [int(scale*v) for v in z]
    features = [defaultdict(int) for _ in range(5)]
    denominator = defaultdict(int)
    for columns in product(range(5), repeat=4):
        power = [0]*5
        value = 1
        for row, j in enumerate(columns):
            power[(j-row)%4 if j < 4 else 4] += 1
            value *= Z[j]
        monomial = tuple(power)
        denominator[monomial] += value
        for j in range(5):
            features[j][monomial] += value*columns.count(j)
    assert len(denominator) == 70
    assert all(sum(f[m] for f in features) == 4*v for m, v in denominator.items())
    base = {m: sum(y[j]*features[j][m] for j in range(5)) for m in denominator}
    poly = elevate(base)
    assert len(poly) == 126 and all(sum(m) == 5 for m in poly)
    face = {m: v for m, v in poly.items() if 0 in m}
    interior = {m: v for m, v in poly.items() if 0 not in m}
    assert len(face) == 125 and min(face.values()) >= 0
    assert set(interior) == {(1, 1, 1, 1, 1)} and interior[(1, 1, 1, 1, 1)] < 0

    # A separate raw-quotient check of the affine fiber, not search code.
    for values in ([1, 2, 5, 4, 3], [2, 7, 1, 3, 2]):
        seed = list(map(Q, values))
        S, f = sum(z[:4]), seed[4]
        b = [v+f/S for v in seed[:4]]
        cap = S*min(b)
        theta = f/cap
        assert 0 < theta < 1
        first = b+[Q(0)]
        last = [v-cap/S for v in b]+[cap]
        assert min(last) >= 0 and 0 in last[:4]
        B, B0, B1 = response(seed, z), response(first, z), response(last, z)
        assert all(B[j] == (1-theta)*B0[j]+theta*B1[j] for j in range(5))
        assert sum(a*b for a, b in zip(y, B0)) >= 0
        assert sum(a*b for a, b in zip(y, B1)) >= 0
        assert sum(a*b for a, b in zip(y, B)) >= 0
    result = {
        "started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
        "solver": "none; direct625-term integer expansion and raw quotient replay",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction", "python": platform.python_version(),
        "positive_denominator_integer_scale": scale,
        "checked_boundary_coefficients": 125,
        "positive_boundary_coefficients": sum(v > 0 for v in face.values()),
        "zero_boundary_coefficients": sum(v == 0 for v in face.values()),
        "negative_unconstrained_interior_coefficients": len(interior),
        "target_dot": str(target_dot), "affine_fiber_raw_samples": 2,
        "witness_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Exact retained-face/target PASS; global exclusion uses audited analytic affine bridge, specialized Lean pending",
        "scope": "This fixed rotating profile at any positive row count; no universal C4 exclusion or positive matrix example",
    }
    if args.write_check:
        (DEST/"exact_check.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
