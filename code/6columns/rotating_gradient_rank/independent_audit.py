#!/usr/bin/env python3
"""Independent determinant/minor examples and fixed12-profile rank checks.

Uses exact Leibniz determinants, independent of the production Gaussian
rank implementation. No root seed entries are approximated or inspected.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import combinations, permutations
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/6columns/rotating_gradient_rank"


def determinant(A):
    answer = Q(0)
    for permutation in permutations(range(len(A))):
        inversions = sum(permutation[i] > permutation[j] for i in range(len(A)) for j in range(i + 1, len(A)))
        term = Q((-1)**inversions)
        for i, j in enumerate(permutation):
            term *= A[i][j]
        answer += term
    return answer


def circulant(h):
    return [[h[(j - k) % 6] for k in range(6)] for j in range(6)]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = datetime.now(timezone.utc).isoformat()
    u, v = list(map(Q, [2, 1, -1, -2, -1, 1])), list(map(Q, [0, 1, 1, 0, -1, -1]))
    rotated = lambda w: [w[(j - 1) % 6] for j in range(6)]
    assert rotated(u) == [(a + 3 * b) / 2 for a, b in zip(u, v)]
    assert rotated(v) == [(-a + b) / 2 for a, b in zip(u, v)]
    h = list(map(Q, [5, 4, 2, 1, 2, 4]))
    C = circulant(h)
    checked4 = 0
    for rows in combinations(range(6), 4):
        for columns in combinations(range(6), 4):
            assert determinant([[C[i][j] for j in columns] for i in rows]) == 0
            checked4 += 1
    assert checked4 == 225
    example3 = determinant([[C[i][j] for j in range(3)] for i in range(3)])
    assert example3 != 0
    assert all([h[(j - k) % 6] for j in range(6)] != h for k in range(1, 6))
    full = circulant([Q(2), Q(1), Q(1), Q(1), Q(1), Q(1)])
    assert full == [[Q(int(i == j) + 1) for j in range(6)] for i in range(6)]
    assert determinant(full) == 7
    primitive_h = list(map(Q, [7, 2, 4, 5, 4, 2]))
    primitive_C = circulant(primitive_h)
    assert [primitive_h[0] - primitive_h[3], primitive_h[4] - primitive_h[1],
            primitive_h[2] - primitive_h[5]] == [2, 2, 2]
    assert all(determinant([[primitive_C[i][j] for j in columns] for i in rows]) == 0
               for rows in combinations(range(6), 5) for columns in combinations(range(6), 5))
    primitive_minor4 = determinant([[primitive_C[i][j] for j in range(4)] for i in range(4)])
    assert primitive_minor4 != 0
    primitive_z = [primitive_h[(j + 2) % 6] / primitive_h[(j + 1) % 6]**2 for j in range(6)]
    positive_pairing = sum((primitive_h[j] - primitive_h[(j + 3) % 6]) *
                           (primitive_z[j] - primitive_z[(j + 3) % 6]) for j in range(6))
    assert positive_pairing > 0
    for j in range(6):
        epsilon = Q((-1)**j * 2)
        vv, ww = primitive_h[(j + 4) % 6], primitive_h[(j + 5) % 6]
        first = primitive_h[(j + 1) % 6]
        assert primitive_z[j] - primitive_z[(j + 3) % 6] == epsilon * (vv**2 + ww * (vv + first)) / (vv**2 * first**2)
    concrete = {}
    for filename in ("interval_certificate.json", "rational_newton_certificate.json"):
        path = ROOT / "results/12x6/seed_parameter_six_cycle" / filename
        q = list(map(Q, json.loads(path.read_text())["q"]))
        determinant_value = determinant(circulant([1 / value for value in q]))
        assert determinant_value != 0
        concrete[filename] = {"source_sha256": sha(path), "rank": 6,
                              "exact_nonzero_determinant": str(determinant_value)}
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "columns": 6, "period": 6, "arithmetic": "Unbounded exact Fraction Leibniz determinants",
              "rank_three_all_four_minors_zero": checked4, "rank_three_nonzero_three_minor": str(example3),
              "I_plus_J_determinant": 7, "fixed_twelve_row_profiles": concrete,
              "primitive_component_example": {"rank": 4, "all_five_minors_zero": 36,
                                              "nonzero_four_minor": str(primitive_minor4),
                                              "deltas": [2, 2, 2], "strict_gradient_pairing": str(positive_pairing),
                                              "all_six_input_difference_identities_exact": True},
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(path.relative_to(ROOT)): sha(path) for path in
                         (ROOT / "proofs/6columns/rotating_gradient_rank/PROOF.md",
                          ROOT / "code/6columns/rotating_gradient_rank/check.py", Path(__file__))},
              "scope": "Exact profile-rank examples and full rank of each fixed12 reciprocal circulant. Actual-kernel rank implication is the separate analytic theorem; no new cycle or fully formal rank theorem."}
    (DEST / "AGENT4_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "fixed_twelve_row_profiles"}))


if __name__ == "__main__":
    main()
