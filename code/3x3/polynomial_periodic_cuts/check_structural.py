#!/usr/bin/env python3
"""Standalone exact calibration of positive-image and repeated-ray clauses."""
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def now():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def proportional(a, b):
    return all(a[i] * b[j] == a[j] * b[i] for i in range(3) for j in range(3))


def main():
    started = now()
    kernels = [
        [[Q(1)]*3 for _ in range(3)],
        [[Q(1), Q(1), Q(1)], [Q(1), Q(2), Q(3)], [Q(1), Q(3), Q(5)]],
        [[Q(1), Q(1), Q(1)], [Q(1), Q(2), Q(2)], [Q(1), Q(3), Q(3)]],
        [[Q(2), Q(3), Q(5)], [Q(7), Q(11), Q(13)], [Q(17), Q(19), Q(23)]],
        [[Q(2), Q(3), Q(5)], [Q(2), Q(3), Q(5)], [Q(7), Q(11), Q(13)]],
    ]
    marginals = [[Q(1, 3)]*3, [Q(1, 7), Q(2, 7), Q(4, 7)],
                 [Q(1, 1000), Q(11, 1000), Q(247, 250)]]
    inputs = [[Q(1)]*3, [Q(1, 17), Q(7), Q(11, 3)], [Q(10**8), Q(1, 10**9), Q(1)]]
    counts = {"kernel_classifications": 0, "image_pairs": 0,
              "strict_nonproportional_pairs": 0, "proportional_equality_pairs": 0}
    for rawk in kernels:
        k = [[rawk[0][0]*rawk[i][j]/(rawk[i][0]*rawk[0][j])
              for j in range(3)] for i in range(3)]
        a, b, c0, d = k[1][1], k[1][2], k[2][1], k[2][2]
        col_clauses = [a != 1 or c0 != 1, b != 1 or d != 1, a != b or c0 != d]
        row_clauses = [a != 1 or b != 1, c0 != 1 or d != 1, a != c0 or b != d]
        pairs = [(0, 1), (0, 2), (1, 2)]
        for slot, (j, h) in enumerate(pairs):
            assert col_clauses[slot] == (not proportional([row[j] for row in rawk], [row[h] for row in rawk]))
            assert row_clauses[slot] == (not proportional(rawk[j], rawk[h]))
        counts["kernel_classifications"] += 1
        for r in marginals:
            for c in marginals:
                for z in inputs:
                    aa = [r[i] / sum(k[i][j]*z[j] for j in range(3)) for i in range(3)]
                    den = [sum(aa[i]*k[i][j] for i in range(3)) for j in range(3)]
                    image = [c[j]/den[j] for j in range(3)]
                    q = [v/image[2] for v in image]
                    for j, h in pairs:
                        ratio = c[h]*q[j]/(c[j]*q[h])
                        weights = [aa[i]*k[i][j]/den[j] for i in range(3)]
                        entries = [k[i][h]/k[i][j] for i in range(3)]
                        assert sum(weights) == 1 and min(weights) > 0
                        assert ratio == sum(weights[i]*entries[i] for i in range(3))
                        assert min(entries) <= ratio <= max(entries)
                        left = [c[h]*q[j]*k[i][j] for i in range(3)]
                        right = [c[j]*q[h]*k[i][h] for i in range(3)]
                        assert any(left[i] <= right[i] for i in range(3))
                        assert any(left[i] >= right[i] for i in range(3))
                        if min(entries) != max(entries):
                            assert min(entries) < ratio < max(entries)
                            assert any(left[i] < right[i] for i in range(3))
                            assert any(left[i] > right[i] for i in range(3))
                            counts["strict_nonproportional_pairs"] += 1
                        else:
                            assert ratio == entries[0] and left == right
                            counts["proportional_equality_pairs"] += 1
                        counts["image_pairs"] += 1
                    assert min(1,b,d) <= c[2]*q[0]/c[0] <= max(1,b,d)
                    assert min(1,b/a,d/c0) <= c[2]*q[1]/c[1] <= max(1,b/a,d/c0)
                    assert min(1,a,c0) <= c[1]*q[0]/(c[0]*q[1]) <= max(1,a,c0)
    # Ordinary rank two is compatible with all row and column direction clauses.
    k = kernels[1]
    det = (k[0][0]*(k[1][1]*k[2][2]-k[1][2]*k[2][1])
           -k[0][1]*(k[1][0]*k[2][2]-k[1][2]*k[2][0])
           +k[0][2]*(k[1][0]*k[2][1]-k[1][1]*k[2][0]))
    assert det == 0
    assert all(not proportional(k[i],k[j]) for i,j in [(0,1),(0,2),(1,2)])
    assert all(not proportional([row[i] for row in k],[row[j] for row in k])
               for i,j in [(0,1),(0,2),(1,2)])
    proof = ROOT/'proofs/3x3/polynomial_periodic_cuts/STRUCTURAL_BOUNDS.md'
    record = {"agent":"Agent2", "started":started, "stopped":now(),
              "status":"PASS exact finite calibration", "shape":[3,3],
              "arithmetic":"exact Fraction rational", "solver":None,
              "counts":counts, "rank_two_three_direction_example":k,
              "proof_sha256":sha256(proof.read_bytes()).hexdigest(),
              "checker_sha256":sha256(Path(__file__).read_bytes()).hexdigest(),
              "scope":"Universal clauses use the full analytic proof and cited formal components; no new solver result or full literal-client formal claim."}
    path = ROOT/'results/3x3/polynomial_periodic_cuts/structural_exact_check.json'
    path.write_text(json.dumps(record,indent=2,default=str)+'\n')
    print(json.dumps(record,indent=2,default=str),flush=True)


if __name__ == '__main__':
    main()
