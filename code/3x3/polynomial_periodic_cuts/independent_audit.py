#!/usr/bin/env python3
"""Independent exact algebra checks accompanying Agent4's full proof audit.

Imports no project model, solver, production checker or Lean generator.
Finite checks are a reproducible sanity check, not a universal proof.
"""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from functools import reduce
from datetime import datetime, timezone
import argparse
import hashlib
import json


def sinkhorn(K, r, c, z):
    row = [sum(K[i][j] * z[j] for j in range(3)) for i in range(3)]
    return [c[j] / sum(r[i] * K[i][j] / row[i] for i in range(3))
            for j in range(3)]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    checks = 0
    r = [F(1, 7), F(2, 7), F(4, 7)]
    c = [F(1, 6), F(1, 3), F(1, 2)]
    for vals in [(2, 3, 5, 7), (F(1, 5), F(1, 5), 5, 1),
                 (1, 4, F(2, 3), 9)]:
        A, B, C, D = map(F, vals)
        K = [[F(1)] * 3, [F(1), A, B], [F(1), C, D]]
        row = [[max(K[l][j] * K[i][h] / (K[i][j] * K[l][h])
                    for j, h in product(range(3), repeat=2))
                for i in range(3)] for l in range(3)]
        col = [[max(K[i][h] * K[l][j] / (K[i][j] * K[l][h])
                    for i, l in product(range(3), repeat=2))
                for j in range(3)] for h in range(3)]
        row_lists = [max(A, 1/A, B, 1/B, A/B, B/A),
                     max(C, 1/C, D, 1/D, C/D, D/C),
                     max(C/A, A/C, D/B, B/D, B*C/(A*D), A*D/(B*C))]
        col_lists = [max(A, 1/A, C, 1/C, A/C, C/A),
                     max(B, 1/B, D, 1/D, B/D, D/B),
                     max(B/A, A/B, D/C, C/D, B*C/(A*D), A*D/(B*C))]
        assert row_lists == [row[0][1], row[0][2], row[1][2]]
        assert col_lists == [col[0][1], col[0][2], col[1][2]]
        assert max(row_lists) == max(col_lists)
        checks += 7
        alpha, beta = list(map(F, [2, 3, 5])), list(map(F, [7, 11, 13]))
        Kg = [[alpha[i] * K[i][j] * beta[j] for j in range(3)]
              for i in range(3)]
        inp = list(map(F, [17, 19, 23]))
        expected = sinkhorn(K, r, c, [beta[j] * inp[j] for j in range(3)])
        assert sinkhorn(Kg, r, c, inp) == [expected[j] / beta[j] for j in range(3)]
        checks += 1
        for prev, cur, nxt in [([2, 3, 1], [5, 7, 1], [11, 13, 1]),
                               ([F(1, 3), F(2, 5), 1], [F(3, 7), 5, 1],
                                [F(7, 2), 2, 1])]:
            prev, cur, nxt = map(lambda x: list(map(F, x)), (prev, cur, nxt))
            scalar = reduce(lambda a, b: a*b, prev, F(1))
            z = [cur[j]**2 / prev[j] for j in range(3)]
            zt = [cur[j]**2 * reduce(lambda a, b: a*b,
                   (prev[h] for h in range(3) if h != j), F(1)) for j in range(3)]
            assert zt == [scalar * v for v in z]
            L = [sum(K[i][j] * zt[j] for j in range(3)) for i in range(3)]
            E = [sum(r[i] * K[i][j] * L[(i+1) % 3] * L[(i+2) % 3]
                     for i in range(3)) for j in range(3)]
            den = [sum(r[i] * K[i][j] / L[i] for i in range(3)) for j in range(3)]
            scale = reduce(lambda a, b: a*b, L, F(1))
            assert E == [scale * v for v in den]
            assert min(L + E) > 0
            for j in range(2):
                assert ((c[2]*nxt[j]*E[j] - c[j]*E[2]) / scale
                        == c[2]*nxt[j]*den[j] - c[j]*den[2])
            checks += 4
    for g, u, v in product(map(F, [1, 2, 4, 9]),
                           [F(0), F(1, 3), F(2, 3), F(1)],
                           [F(0), F(1, 3), F(2, 3), F(1)]):
        chi = (g-1)/(g+1)
        lhs = min(chi, u) * min(chi, v)
        assert lhs == min(chi**2, chi*u, chi*v, u*v)
        cuts = (3*(g-1)**2 >= (g+1)**2 and 3*(g-1)*u >= g+1
                and 3*(g-1)*v >= g+1 and 3*u*v >= 1)
        assert (lhs >= F(1, 3)) == cuts
        checks += 2
    proof = Path('proofs/3x3/polynomial_periodic_cuts/PROOF.md')
    result = dict(status='PASS', started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fractions', finite_checks=checks,
        scope='Finite exact algebra sanity checks supplement the full analytic audit. '
              'No solver, new cycle, universal sampled inference or formal client is asserted.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
