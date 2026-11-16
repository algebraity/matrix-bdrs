#!/usr/bin/env python3
"""Exact arithmetic audit; not an orbit/SAT certificate for a matrix."""
from fractions import Fraction as Q
from itertools import permutations


def main():
    a = tuple(map(Q, (1, Q(1, 8), 2, 4)))
    q = tuple(tuple(a[(k + j) % 4] for j in range(4)) for k in range(4))
    z = tuple(tuple(q[k][j] ** 2 / q[k - 1][j] for j in range(4))
              for k in range(4))
    d = tuple(tuple(1 / q[(k + 1) % 4][j] for j in range(4))
              for k in range(4))
    baseline = Q(2305, 128)
    expected_gaps = (Q(0), Q(47, 128), Q(30985, 128), Q(19999, 256))
    gaps = tuple(tuple(sum(d[k][j] * (z[l][j] - z[k][j])
                           for j in range(4)) for l in range(4))
                 for k in range(4))
    assert all(sum(d[k][j] * z[k][j] for j in range(4)) == baseline
               for k in range(4))
    assert all(gaps[k][l] == expected_gaps[(l-k) % 4]
               for k in range(4) for l in range(4))
    assert all(gaps[k][l] > 0 for k in range(4) for l in range(4) if k != l)
    verdicts = [(p, sum(gaps[k][p[k]] for k in range(4)))
                for p in permutations(range(4))]
    assert all(v >= 0 for _, v in verdicts)
    assert all(v > 0 for p, v in verdicts if p != tuple(range(4)))
    defect = sum(a[k]**2/(a[k-1]*a[(k+1) % 4]) - a[(k+1) % 4]/a[k]
                 for k in range(4))
    assert defect == Q(-47, 128)
    assert len(set(q)) == 4
    assert all(q[k] != q[l] for k in range(4) for l in range(4) if k != l)
    # Product of coordinates is one, so different states cannot be proportional.
    assert all(__import__('functools').reduce(lambda x, y: x*y, state, Q(1)) == 1
               for state in q)
    print("EXACT PASS: all 24 permutation inequalities, all 12 strict tangent gaps")
    print("Euler product:", baseline)
    print("Cyclic gaps:", ", ".join(map(str, expected_gaps)))
    print("One-step defect:", defect)
    print("This is an abstract concavity obstruction, not a matrix-BDRS witness.")


if __name__ == '__main__':
    main()
