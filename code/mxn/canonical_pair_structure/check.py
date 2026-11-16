#!/usr/bin/env python3
"""Exact finite obstruction for the canonical-pair structure proof.

This is a rational derivative check, not a numerical orbit search or a
substitute for the universal geometric proof. No project code is imported.
"""
from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path


@dataclass(frozen=True)
class Dual:
    value: Q
    da: Q = Q(0)
    db: Q = Q(0)

    @staticmethod
    def cast(x):
        return x if isinstance(x, Dual) else Dual(Q(x))

    def __add__(self, other):
        y = self.cast(other)
        return Dual(self.value + y.value, self.da + y.da, self.db + y.db)

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.value, -self.da, -self.db)

    def __sub__(self, other):
        return self + -self.cast(other)

    def __mul__(self, other):
        y = self.cast(other)
        return Dual(self.value * y.value,
                    self.da * y.value + self.value * y.da,
                    self.db * y.value + self.value * y.db)

    __rmul__ = __mul__

    def inverse(self):
        return Dual(1 / self.value, -self.da / self.value**2,
                    -self.db / self.value**2)

    def __truediv__(self, other):
        return self * self.cast(other).inverse()

    def __rtruediv__(self, other):
        return self.cast(other) * self.inverse()


def det2(a):
    return a[0][0] * a[1][1] - a[0][1] * a[1][0]


def normalized_affine_derivative_check():
    kernel = [[Q(1, 100), Q(1, 100), Q(10)], [Q(1)] * 3]
    row_mass = [Q(1, 51), Q(50, 51)]
    col_mass = [Q(1, 3)] * 3
    assert sum(row_mass) == sum(col_mass) == 1
    a, b = [Q(1), Q(1)], [Q(1, 100), Q(1)]
    za = [Q(50, 51) * x / 999 for x in (499, 499, 1)]
    zb = [Q(50, 51) * x / 999 for x in (400, 400, 199)]
    for z, expected in ((za, a), (zb, b)):
        assert all(t > 0 for t in z)
        result = [row_mass[i] / sum(kernel[i][j] * z[j]
                                    for j in range(3)) for i in range(2)]
        assert result == expected

    # Direct differentiation of the raw H formula, with no use of the
    # claimed Markov factorization or its derivative scalars.
    ac = [Dual(a[0], Q(1)), Dual(a[1])]
    bc = [Dual(b[0], Q(0), Q(1)), Dual(b[1])]
    cols = [sum(kernel[i][j] * ac[i] for i in range(2))
            for j in range(3)]
    gram = [[sum(col_mass[j] * kernel[i][j] * kernel[h][j] /
                 (cols[j] * cols[j]) for j in range(3))
             for h in range(2)] for i in range(2)]
    h = [row_mass[i] / sum(gram[i][h] * bc[h] for h in range(2))
         for i in range(2)]
    ratio = h[0] / h[1]
    log_current = a[0] * ratio.da / ratio.value
    log_previous = b[0] * ratio.db / ratio.value
    mu = Q(112009089789, 152288428409)
    nu = Q(11311786890, 152288428409)
    assert log_current == 2 * mu
    assert log_previous == -nu

    # Independently construct the two stochastic weighted Gram matrices.
    raw_cols = [sum(kernel[i][j] * a[i] for i in range(2))
                for j in range(3)]
    raw_prev_cols = [sum(kernel[i][j] * b[i] for i in range(2))
                     for j in range(3)]
    raw_gram = [[gram[i][h].value for h in range(2)] for i in range(2)]
    bb = [sum(raw_gram[i][h] * b[h] for h in range(2))
          for i in range(2)]
    lag = [[raw_gram[i][h] * b[h] / bb[i] for h in range(2)]
           for i in range(2)]
    current = [[sum(col_mass[j] * kernel[i][j] * kernel[h][j] *
                    raw_prev_cols[j] / raw_cols[j]**3
                    for j in range(3)) * a[h] / bb[i]
                for h in range(2)] for i in range(2)]
    for mat in (lag, current):
        assert all(x > 0 for row in mat for x in row)
        assert all(sum(row) == 1 for row in mat)
    assert det2(raw_gram) > 0
    assert det2(lag) == nu and det2(current) == mu
    gap = 2 * mu - 1 - nu
    assert gap == Q(60417964279, 152288428409) > 0
    assert 0 < mu < 1 and 0 < nu < 1
    # Characteristic polynomial u^2 - 2mu*u + nu is negative at u=1.
    assert 1 - 2 * mu + nu < 0
    # Exactly two old column directions: columns 0 and 1 agree, while 2
    # is not proportional to them. The known two-class theorem applies.
    assert kernel[0][0] == kernel[0][1]
    assert kernel[1][0] == kernel[1][1]
    assert kernel[0][0] * kernel[1][2] != kernel[0][2] * kernel[1][0]
    return dict(mu=str(mu), nu=str(nu), sector_gap=str(gap),
                canonical_previous=[str(x) for x in b],
                current_stochastic=[[str(x) for x in row] for row in current],
                lag_stochastic=[[str(x) for x in row] for row in lag],
                gram_determinant=str(det2(raw_gram)))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    finite = normalized_affine_derivative_check()
    proof = Path('proofs/mxn/canonical_pair_structure/PROOF.md')
    result = dict(status='PASS', started_utc=started,
                  stopped_utc=datetime.now(timezone.utc).isoformat(),
                  source_sha256=sha256(Path(__file__).read_bytes()).hexdigest(),
                  proof_sha256=sha256(proof.read_bytes()).hexdigest(),
                  arithmetic='exact Fraction / first-order dual arithmetic',
                  scope='finite scalar-sector obstruction only; no orbit search',
                  **finite)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: result[k] for k in ('status', 'started_utc', 'stopped_utc',
                                           'mu', 'nu', 'sector_gap')}, indent=2))


if __name__ == '__main__':
    main()
