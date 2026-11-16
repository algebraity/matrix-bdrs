#!/usr/bin/env python3
"""Direct all-integer625 replay of the separate floored-square packet.

No production, catalogue, solver or numerical implementation is imported.
The new exact identity is checked afresh; flooring square weights is not
assumed to preserve a coefficient sign.
"""
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/square_profile_8_7_0_4"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def rotate(exponent, k):
    result = [0] * 5
    for j, power in enumerate(exponent):
        result[(j + k) % 4 if j < 4 else 4] += power
    return tuple(result)


def main():
    started = datetime.now(timezone.utc).isoformat()
    path, oldpath = DEST / "integer_witness.json", DEST / "witness.json"
    assert sha(path) == "19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d"
    d, old = [json.loads(p.read_text()) for p in (path, oldpath)]
    assert d["source_original"] == sha(oldpath)
    q, c = [list(map(Q, d[key])) for key in ("q", "c")]
    Z = list(map(int, d["Z"]))
    Y = d["separator"]
    assert q == [256, 128, 1, 16, 1] and c == [Q(1, 6)] * 4 + [Q(1, 3)]
    assert Y == [7, 184767, 5, -19, 6] and all(type(v) is int for v in Y)
    prev, prev2 = [q[1], q[2], q[3], q[0], q[4]], [q[2], q[3], q[0], q[1], q[4]]
    z = [a * a / b for a, b in zip(prev, prev2)]
    assert Z == [16 * v for v in z]
    lhs = Counter()
    for columns in product(range(5), repeat=4):
        exponent, coefficient = [0] * 5, 1
        for row, column in enumerate(columns):
            exponent[(column - row) % 4 if column < 4 else 4] += 1
            coefficient *= Z[column]
        lhs[tuple(exponent)] += coefficient * sum(Y[j] for j in columns)
    assert len(lhs) == 70 and all(type(v) is int for v in lhs.values())
    monomials = Counter()
    representatives = set()
    for row in d["monomial_orbits"]:
        e, weight = tuple(row["exponents"]), row["weight"]
        assert len(e) == 5 and min(e) >= 0 and sum(e) == 4
        assert type(weight) is int and weight > 0
        orbit = {rotate(e, k) for k in range(4)}
        assert min(orbit) not in representatives
        representatives.add(min(orbit))
        for exponent in orbit:
            monomials[exponent] += weight
    assert len(representatives) == 20 and len(monomials) == 70
    assert min(monomials.values()) == 92996
    squares = Counter()
    assert len(d["squares"]) == len(old["weighted_squares"]) == 7
    for term, oldterm in zip(d["squares"], old["weighted_squares"]):
        beta, pair, weight = term["beta"], term["pair"], term["weight"]
        assert beta == oldterm["beta"] and pair == oldterm["pair"]
        raw_weight = Q(oldterm["weight"]) / Q(oldterm["positive_divisor"])
        assert weight == raw_weight.numerator // raw_weight.denominator
        assert len(beta) == 5 and min(beta) >= 0 and sum(beta) == 2
        i, j = pair
        assert 0 <= i < j < 5 and type(weight) is int and weight > 0
        for k in range(4):
            for a, b, sign in ((i, i, 1), (j, j, 1), (i, j, -2)):
                exponent = list(beta)
                exponent[a] += 1
                exponent[b] += 1
                squares[rotate(exponent, k)] += sign * weight
    assert all(lhs[e] == monomials[e] + squares[e] for e in lhs.keys() | monomials.keys() | squares.keys())
    rawtarget = [c[j] * z[j] / q[j] for j in range(5)]
    target = [v / sum(rawtarget) for v in rawtarget]
    dot = sum(Y[j] * target[j] for j in range(5))
    assert dot == Q(d["target_dot"]) == Q(-108097, 202753)
    moving = sum(Y[j] * z[j] / q[j] for j in range(4))
    threshold = Q(Y[4]) / (4 * Y[4] - moving)
    assert moving < 0 and Y[4] > 0
    assert threshold == Q(12288, 181825) and Q(1, 15) < threshold < Q(1, 14)
    assert threshold * moving + (1 - 4 * threshold) * Y[4] == 0
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "columns": 5, "period": 4, "profile": list(map(str, q)),
              "arithmetic": "Unbounded integers: direct625 expansion and raw squared-difference sum; Fraction only for target",
              "coefficient_equalities": 70, "positive_raw_square_weights": 7,
              "positive_monomial_orbit_weights": 20, "minimum_residual_monomial_coefficient": 92996,
              "raw_square_weights_equal_exact_floors": True,
              "separator": Y, "target_dot": str(dot), "closed_marginal_threshold": str(threshold),
              "threshold_between": ["1/15", "1/14"],
              "fresh_uniform_four_target_negative": True,
              "fixed_pair_uniform_six_merge": "Analytic bridge audited separately",
              "local_profile_openness": "All20residualcoefficientsstrict and targetnegative; no numerical radius",
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (path, oldpath, ROOT / "code/5columns/square_profile_8_7_0_4/check_integer.py", Path(__file__))},
              "scope": "Separate exact integer polynomial packet, full literal identity independently checked. Actual phase implication analytic; concrete Lean binding pending."}
    (DEST / "AGENT4_INTEGER_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
