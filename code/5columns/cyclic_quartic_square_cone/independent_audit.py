#!/usr/bin/env python3
"""Agent 4: independent integer reconstruction of the cyclic square cone.

Enumerates degree-two/four multisets and rotates variable indices rather
than importing the production coefficient/orbit implementation.  No query.
"""
from collections import Counter
from datetime import datetime, timezone
from functools import reduce
import hashlib
from itertools import combinations, combinations_with_replacement
import json
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/cyclic_quartic_square_cone"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def exponents(indices):
    return tuple(indices.count(i) for i in range(5))


def rotate(exponent, k):
    result = [0] * 5
    for j, power in enumerate(exponent):
        result[(j + k) % 4 if j < 4 else 4] += power
    return tuple(result)


def orbit(e):
    return {rotate(e, k) for k in range(4)}


def weighted_square(beta, i, j):
    result = Counter()
    for k in range(4):
        for a, b, coefficient in ((i, i, 1), (j, j, 1), (i, j, -2)):
            e = list(beta)
            e[a] += 1
            e[b] += 1
            result[rotate(e, k)] += coefficient
    result = {e: c for e, c in result.items() if c}
    divisor = reduce(gcd, map(abs, result.values()))
    return {e: c // divisor for e, c in result.items()}, divisor


def main():
    started = datetime.now(timezone.utc).isoformat()
    packet = DEST / "catalogue.json"
    data = json.loads(packet.read_text())
    monomials = {exponents(list(v)) for v in combinations_with_replacement(range(5), 4)}
    reps = sorted({min(orbit(v)) for v in monomials})
    assert len(monomials) == 70 and len(reps) == 20
    assert reps == list(map(tuple, data["orbit_representatives"]))
    assert [len(orbit(v)) for v in reps] == data["orbit_sizes"]

    def coordinates(polynomial):
        v = tuple(polynomial.get(e, 0) for e in reps)
        rebuilt = {e: c for rep, c in zip(reps, v) if c for e in orbit(rep)}
        assert rebuilt == polynomial
        return v

    generated, raw = set(), 0
    for indices in combinations_with_replacement(range(5), 2):
        beta = exponents(list(indices))
        for i, j in combinations(range(5), 2):
            polynomial, _ = weighted_square(beta, i, j)
            generated.add(coordinates(polynomial))
            raw += 1
    assert raw == data["raw_square_generators"] == 150
    assert len(generated) == data["primitive_square_generators"] == 39
    assert generated == {tuple(row["basis_coefficients"]) for row in data["primitive_weighted_square_columns"]}
    for row in data["primitive_weighted_square_columns"]:
        witness = row["raw_representative"]
        polynomial, divisor = weighted_square(tuple(witness["beta"]), *witness["pair"])
        assert divisor == witness["positive_divisor"] > 0
        assert coordinates(polynomial) == tuple(row["basis_coefficients"])
    central = (1, 1, 1, 1, 0)
    expected_deficits = {}
    for rep in reps:
        if rep[4] == 0 and rep != central:
            polynomial = {e: 1 for e in orbit(rep)}
            polynomial[central] = -len(orbit(rep))
            expected_deficits[rep] = coordinates(polynomial)
            assert tuple(sum(rotate(rep, k)[h] for k in range(4)) for h in range(5)) == (4, 4, 4, 4, 0)
    assert len(expected_deficits) == 9
    for row in data["optional_cyclic_center_deficit_columns"]:
        rep = tuple(row["orbit_representative"])
        assert row["orbit_size"] == len(orbit(rep))
        assert tuple(row["basis_coefficients"]) == expected_deficits.pop(rep)
    assert not expected_deficits
    # A direct fourth-power coefficient expansion of the displayed SOS.
    def add(p, q, scale=1):
        result = p.copy()
        for e, c in q.items():
            result[e] = result.get(e, 0) + scale * c
        return {e: c for e, c in result.items() if c}

    def mul(p, q):
        result = Counter()
        for e, c in p.items():
            for f, d in q.items():
                result[tuple(a + b for a, b in zip(e, f))] += c * d
        return {e: c for e, c in result.items() if c}

    def power(p, n):
        result = {(0, 0, 0, 0, 0): 1}
        for _ in range(n):
            result = mul(result, p)
        return result

    x = [{exponents([j]): 1} for j in range(4)]
    u, v = add(x[0], x[2]), add(x[1], x[3])
    S = add(u, v)
    left = add(power(S, 4), {central: 1}, -256)
    right = mul(power(add(u, v, -1), 2), add(power(S, 2), mul(u, v), 4))
    right = add(right, mul(power(v, 2), power(add(x[0], x[2], -1), 2)), 16)
    right = add(right, mul(mul(x[0], x[2]), power(add(x[1], x[3], -1), 2)), 64)
    assert left == right
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "arithmetic": "Unbounded integer multiset/index-permutation reconstruction",
              "monomials": 70, "invariant_basis": 20, "raw_squares": 150,
              "primitive_squares": 39, "optional_center_deficits": 9,
              "all_saved_raw_representatives_and_positive_divisors_match": True,
              "four_term_SOS_coefficient_identity": True,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (packet, ROOT / "code/5columns/cyclic_quartic_square_cone/check.py",
                          ROOT / "proofs/5columns/cyclic_quartic_square_cone/PROOF.md", Path(__file__))},
              "scope": "Catalogue and analytic sufficient-cone audit only. No feasibility query, new excluded profile, or complete specialized Lean theorem."}
    (DEST / "AGENT4_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
