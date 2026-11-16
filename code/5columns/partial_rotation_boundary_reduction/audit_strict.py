#!/usr/bin/env python3
"""Agent4's direct625-term audit of the second-profile strict packet.

The production strict checker uses sparse convolution. This checker
instead enumerates one column choice from each denominator. The global
claim separately uses the audited affine boundary and phase-mixture proof.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
from functools import reduce
import hashlib
from itertools import product
import json
from math import gcd
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/boundary_profile_13_12_0_9"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", type=Path)
    args = ap.parse_args()
    started = utc()
    old_path, new_path = DEST / "witness.json", DEST / "strict_witness.json"
    assert sha(old_path) == "3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c"
    assert sha(new_path) == "ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6"
    old, new = (json.loads(path.read_text()) for path in (old_path, new_path))
    for item in (old, new):
        assert item["q_exponents"] == [13, 12, 0, 9, 0]
        assert item["permutation"] == [3, 0, 1, 2, 4]
        assert item["c"] == ["1/6"] * 4 + ["1/3"]
        assert item["multiplier_degree"] == 1
    q = [Q(2) ** e for e in new["q_exponents"]]
    z = [q[(j + 1) % 4] ** 2 / q[(j + 2) % 4] for j in range(4)] + [Q(1)]
    Z = [512 * v for v in z]
    assert Z == [2 ** 33, 1, 2 ** 14, 2 ** 23, 512]
    c = [Q(1, 6)] * 4 + [Q(1, 3)]
    alpha = sum(a * b / d for a, b, d in zip(c, z, q))
    p = [a * b / (alpha * d) for a, b, d in zip(c, z, q)]
    y, Y = (list(map(int, item["integer_separator"])) for item in (old, new))
    yp = sum(a * b for a, b in zip(y, p))
    Yp = sum(a * b for a, b in zip(Y, p))
    eps, scale = Q(new["epsilon"]), Q(new["strictification_scalar"])
    assert yp == Q(old["target_dot"]) < 0 and sum(p) == 1
    assert eps == -yp / 2 and scale == 4433379329
    assert all(Q(b) == scale * (a + eps) for a, b in zip(y, Y))
    assert reduce(gcd, map(abs, Y)) == 1
    assert Yp == Q(new["target_dot"]) == scale * yp / 2 < 0

    denominator, old_poly, new_poly = (defaultdict(Q) for _ in range(3))
    choices = 0
    for cols in product(range(5), repeat=4):
        choices += 1
        monomial, factor = [0] * 5, Q(1)
        for row, col in enumerate(cols):
            monomial[(col - row) % 4 if col < 4 else 4] += 1
            factor *= Z[col]
        old_weight, new_weight = sum(y[col] for col in cols), sum(Y[col] for col in cols)
        for variable in range(5):
            power = monomial.copy()
            power[variable] += 1
            m = tuple(power)
            denominator[m] += factor
            old_poly[m] += factor * old_weight
            new_poly[m] += factor * new_weight
    assert choices == 625 and len(denominator) == 126
    assert min(denominator.values()) > 0
    assert all(new_poly[m] == scale * (old_poly[m] + 4 * eps * value)
               for m, value in denominator.items())
    boundary = {m: v for m, v in new_poly.items() if 0 in m}
    interior = {m: v for m, v in new_poly.items() if 0 not in m}
    assert len(boundary) == 125 and min(boundary.values()) > 0
    assert all(old_poly[m] >= 0 for m in boundary)
    assert set(interior) == {(1, 1, 1, 1, 1)} and min(interior.values()) < 0
    S = sum(z[:4])
    old_slope = Q(y[4]) - sum(y[j] * z[j] for j in range(4)) / S
    new_slope = Q(Y[4]) - sum(Y[j] * z[j] for j in range(4)) / S
    assert new_slope == scale * old_slope < 0
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "multiplier_degree": 1,
        "solver": "none; independent direct625-term expansion", "solver_variables": 0,
        "solver_assertions": 0, "arithmetic": "unbounded integer/Fraction",
        "python": platform.python_version(), "interval_precision": "not used",
        "positive_boundary_coefficients": len(boundary),
        "minimum_boundary_coefficient": str(min(boundary.values())),
        "negative_interior_coefficient": str(interior[(1, 1, 1, 1, 1)]),
        "target_dot": str(Yp), "epsilon": str(eps),
        "original_witness_sha256": sha(old_path), "strict_witness_sha256": sha(new_path),
        "production_strict_checker_sha256": sha(ROOT / "code/5columns/partial_rotation_boundary_reduction/check_strict.py"),
        "auditor_sha256": sha(Path(__file__)),
        "scope": "Exact finite strict boundary packet; universal exclusion and qualitative openness use separately audited analytic proofs; specialized Lean pending",
    }
    if args.out:
        args.out.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
