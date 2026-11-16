#!/usr/bin/env python3
"""Exact separating example and raw-derivative checks for the hybrid proof.

No production evaluator or other project code is imported. Universal
inequalities are established in PROOF.md, not inferred from these samples.
"""
from __future__ import annotations
from dataclasses import dataclass
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
from itertools import permutations
from pathlib import Path
import argparse
import json
import sys


@dataclass(frozen=True)
class Dual:
    v: F
    g: tuple[F, ...]

    def cast(self, x):
        return x if isinstance(x, Dual) else Dual(F(x), (F(0),) * len(self.g))

    def __add__(self, other):
        y = self.cast(other)
        return Dual(self.v + y.v, tuple(a + b for a, b in zip(self.g, y.g, strict=True)))

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.v, tuple(-a for a in self.g))

    def __mul__(self, other):
        y = self.cast(other)
        return Dual(self.v * y.v, tuple(a*y.v + self.v*b
                    for a, b in zip(self.g, y.g, strict=True)))

    __rmul__ = __mul__

    def inv(self):
        return Dual(1/self.v, tuple(-a/self.v**2 for a in self.g))

    def __truediv__(self, other):
        return self * self.cast(other).inv()

    def __rtruediv__(self, other):
        return self.cast(other) * self.inv()


def spread(mat):
    return max(mat[i][j]*mat[h][l]/(mat[i][l]*mat[h][j])
               for i in range(len(mat)) for h in range(len(mat))
               for j in range(len(mat[0])) for l in range(len(mat[0])))


def tv_coefficient(mat):
    return max(sum(abs(a-b) for a, b in zip(x, y, strict=True))/2
               for x in mat for y in mat)


def matmul(a, b):
    return [[sum(a[i][h]*b[h][j] for h in range(len(b)))
             for j in range(len(b[0]))] for i in range(len(a))]


def det(mat):
    n = len(mat)
    ans = F(0)
    for sigma in permutations(range(n)):
        sign = (-1)**sum(sigma[i] > sigma[j] for i in range(n) for j in range(i+1, n))
        term = F(sign)
        for i in range(n):
            term *= mat[i][sigma[i]]
        ans += term
    return ans


def audit():
    K = [[F(x) for x in row] for row in [[1, 1, 1], [5, 1, 1], [1, 5, 1]]]
    r, c = [F(1, 3)]*3, [F(1, 62), F(1, 62), F(60, 62)]
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    row_spreads = [[max(K[l][j]*K[i][h]/(K[i][j]*K[l][h])
                        for j in range(3) for h in range(3))
                    for i in range(3)] for l in range(3)]
    col_spreads = [[max(K[i][h]*K[l][j]/(K[i][j]*K[l][h])
                        for i in range(3) for l in range(3))
                    for j in range(3)] for h in range(3)]
    theta = [r[i]/sum(r[l]*row_spreads[l][i] for l in range(3)) for i in range(3)]
    tau = [c[j]/sum(c[h]*col_spreads[h][j]**2 for h in range(3)) for j in range(3)]
    tr, tc = sum(theta), sum(tau)
    assert det(K) == 16 and spread(K) == 25
    chi = F(2, 3)  # sqrt Gamma=5, checked by 5^2=Gamma.
    assert F(5)**2 == spread(K) and chi == F(5-1, 5+1)
    assert tr == F(53, 341) and tc == F(6389, 11693)
    assert 1-tr > chi and 1-tc < chi
    hybrid = min(chi, 1-tr)*min(chi, 1-tc)
    combined = (1-tr)*(1-tc)
    assert hybrid == F(3536, 11693) < F(1, 3)
    assert combined == F(1527552, 3987313) > F(1, 3)
    assert chi**2 == F(4, 9) > F(1, 3)
    assert 1-tr > F(1, 3) and 1-tc > F(1, 3)

    def A(z):
        return [r[i]/sum(K[i][j]*z[j] for j in range(3)) for i in range(3)]

    samples = [(A(list(map(F, z))), A(list(map(F, w))), True)
               for z, w in [([1, 1, 1], [1, 2, 3]),
                            ([2, 7, 5], [11, 3, 2]),
                            ([1, 100, 1], [99, 1, 17])]]
    samples.append((list(map(F, [2, 3, 5])), list(map(F, [7, 11, 13])), False))
    checked = 0
    for a, b, canonical in samples:
        ac = [Dual(a[i], tuple(a[i] if h == i else F(0) for h in range(6))) for i in range(3)]
        bc = [Dual(b[i], tuple(b[i] if h == i+3 else F(0) for h in range(6))) for i in range(3)]
        ca = [sum(K[i][j]*ac[i] for i in range(3)) for j in range(3)]
        cb = [sum(K[i][j]*bc[i] for i in range(3)) for j in range(3)]
        # Raw H, before using either claimed stochastic factorization.
        den = [sum(c[j]*K[i][j]*cb[j]/(ca[j]*ca[j]) for j in range(3))
               for i in range(3)]
        raw_h = [r[i]/den[i] for i in range(3)]
        la, lb = [x.v for x in ca], [x.v for x in cb]
        outer = [[c[j]*K[i][j]*lb[j]/la[j]**2/den[i].v for j in range(3)]
                 for i in range(3)]
        pa = [[K[l][j]*a[l]/la[j] for l in range(3)] for j in range(3)]
        pb = [[K[l][j]*b[l]/lb[j] for l in range(3)] for j in range(3)]
        for matrix in (outer, pa, pb):
            assert all(min(row) > 0 and sum(row) == 1 for row in matrix)
            assert spread(matrix) == 25
            assert tv_coefficient(matrix) <= chi
        assert all(outer[i][j] >= tau[j] for i in range(3) for j in range(3))
        current, lag = matmul(outer, pa), matmul(outer, pb)
        for i in range(3):
            for l in range(3):
                assert raw_h[i].g[l]/raw_h[i].v == 2*current[i][l]
                assert raw_h[i].g[l+3]/raw_h[i].v == -lag[i][l]
                checked += 2
        if canonical:
            for matrix in (pa, pb):
                assert all(matrix[j][i] >= theta[i] for j in range(3) for i in range(3))
            assert tv_coefficient(current) <= hybrid
            assert tv_coefficient(lag) <= hybrid
    return dict(rank=3, determinant='16', gamma='25', chi=str(chi),
                theta_r=str(tr), theta_c=str(tc), hybrid=str(hybrid),
                old_combined=str(combined), old_uniform=str(chi**2),
                raw_dual_derivative_entries_checked=checked,
                canonical_pairs_checked=3, arbitrary_positive_pairs_checked=1,
                row_spreads=[[str(x) for x in row] for row in row_spreads],
                column_spreads=[[str(x) for x in row] for row in col_spreads])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True, type=Path)
    args = parser.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    finite = audit()
    proof = Path('proofs/general/hybrid_overlap_convergence/PROOF.md')
    result = dict(status='PASS', started_utc=start,
                  stopped_utc=datetime.now(timezone.utc).isoformat(),
                  checker_sha256=sha256(Path(__file__).read_bytes()).hexdigest(),
                  proof_sha256=sha256(proof.read_bytes()).hexdigest(),
                  python_version=sys.version.split()[0], arithmetic='exact Fraction/dual arithmetic',
                  scope='Exact separating example and raw derivative identities; universal bounds use the full proof',
                  **finite)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
