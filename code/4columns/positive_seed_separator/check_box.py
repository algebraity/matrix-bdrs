#!/usr/bin/env python3
"""Exact signed coefficient/rational bound check for a whole q box."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, prod
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[3]
CERT = ROOT / 'results/4columns/positive_seed_separator/box_certificate.json'


def signed_expansion(z, y):
    n = len(z)
    positive, negative = defaultdict(Q), defaultdict(Q)
    for i in range(n):
        factors = [i] + [l for l in range(n) if l != i]
        for choices in product(range(n), repeat=n):
            power = tuple(choices.count(a) for a in range(n))
            value = y[(choices[0]+i) % n]
            value *= prod(z[(a+l) % n] for a, l in zip(choices, factors))
            (positive if value >= 0 else negative)[power] += abs(value)
    return dict(positive), dict(negative)


def main():
    data = json.loads(CERT.read_text())
    q = tuple(map(Q, data['q_center']))
    d, e = q[1:]+q[:1], q[2:]+q[:2]
    z = tuple(a*a/b for a, b in zip(d, e))
    Z = tuple(8*a for a in z)
    assert Z == tuple(map(Q, data['Z_center']))
    y = tuple(map(Q, data['separator']))
    positive, negative = signed_expansion(Z, y)
    stored = {tuple(item['exponents']):(Q(item['positive']),Q(item['negative']))
              for item in data['signed_coefficients']}
    assert len(positive) == len(negative) == len(stored) == comb(7,4) == 35
    assert all(positive[m] > 0 and negative[m] > 0 for m in stored)
    assert all(stored[m] == (positive[m], negative[m]) for m in stored)
    ratio, argmin = min((positive[m]/negative[m],m) for m in stored)
    assert ratio == Q(data['minimum_positive_negative_ratio'])
    assert argmin == tuple(data['ratio_minimizer'])
    eps = Q(data['relative_radius'])
    assert eps == Q(1,400)
    h = (1+eps)/(1-eps)
    assert h == Q(401,399)
    assert h**12 < ratio
    v = tuple(a/b for a,b in zip(z,q))
    pos_target = sum(a*b for a,b in zip(y,v) if a > 0)
    neg_target = -sum(a*b for a,b in zip(y,v) if a < 0)
    assert (pos_target,neg_target) == (76,80)
    assert h**4 < neg_target/pos_target == Q(20,19)
    lower = (1-eps)**2/(1+eps)
    upper = (1+eps)**2/(1-eps)
    assert (upper/lower)**4 == h**12
    assert all(lower**4*positive[m] - upper**4*negative[m] > 0 for m in stored)
    assert pos_target*h*h - neg_target/(h*h) < 0
    print('EXACT PASS: every quartic coefficient remains positive on the q box.')
    print('q_j / center_j is in [399/400,401/400]; y =', tuple(y))
    print('Minimum positive/negative coefficient ratio:', ratio)
    print('Target upper bound remains strictly negative.')
    print('Scope: rotating block constructions, not all four-column matrices.')


if __name__ == '__main__':
    main()
