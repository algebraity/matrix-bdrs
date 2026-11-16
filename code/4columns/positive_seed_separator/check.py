#!/usr/bin/env python3
"""Independent exact coefficient certificate; Python standard library only."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, prod
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[3]
CERT = ROOT / 'results/4columns/positive_seed_separator/certificate.json'


def expand(z, y):
    n = len(z)
    coeff = defaultdict(Q)
    # Select one seed variable from N_i and each L_l with l != i.
    # This direct ordered distribution is independent of the search
    # program's recursive multiplication and vector coefficient code.
    for i in range(n):
        factors = [i] + [l for l in range(n) if l != i]
        for choices in product(range(n), repeat=n):
            power = tuple(choices.count(a) for a in range(n))
            value = y[(choices[0] + i) % n]
            value *= prod(z[(a + l) % n] for a, l in zip(choices, factors))
            coeff[power] += value
    return dict(coeff)


def main():
    data = json.loads(CERT.read_text())
    n = data['columns']
    q = tuple(map(Q, data['q']))
    d = q[1:] + q[:1]
    e = d[1:] + d[:1]
    z = tuple(dj*dj/ej for dj, ej in zip(d, e))
    alpha = sum(zj/qj for zj, qj in zip(z, q))/n
    p = tuple(zj/(n*alpha*qj) for zj, qj in zip(z, q))
    assert z == tuple(map(Q, data['z']))
    assert alpha == Q(data['alpha'])
    assert p == tuple(map(Q, data['target']))
    assert sum(p) == 1 and all(v > 0 for v in p)
    scale = Q(data['z_scale'])
    Z = tuple(scale*v for v in z)
    y = tuple(map(Q, data['separator']))
    coeff = expand(Z, y)
    stored = {tuple(item['exponents']): Q(item['coefficient'])
              for item in data['coefficients']}
    assert coeff == stored
    assert len(coeff) == comb(2*n-1, n) == 35
    assert all(sum(power) == n and value > 0 for power, value in coeff.items())
    assert min(coeff.values()) == Q(data['minimum_coefficient']) == 423100416
    target = sum(a*b for a, b in zip(y, p))
    assert target == Q(data['separator_target']) == Q(-192, 2305)
    assert target < 0
    print('EXACT PASS: 35 positive integer coefficients; target =', target)
    print('Minimum coefficient:', min(coeff.values()))
    print('Excludes every positive circulant/divisor seed mixture at q=(8,32,16,1).')
    print('Does not exclude all four-column matrices or all period-four orbits.')


if __name__ == '__main__':
    main()
