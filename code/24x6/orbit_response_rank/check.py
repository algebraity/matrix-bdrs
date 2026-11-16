#!/usr/bin/env python3
"""Exact finite-field minor check proving rational row independence."""
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[3]
CERT = ROOT / 'results/24x6/orbit_response_rank/certificate.json'


def main():
    cert = json.loads(CERT.read_text())
    source = ROOT / cert['source']
    assert sha256(source.read_bytes()).hexdigest() == cert['source_sha256']
    w = json.loads(source.read_text())
    prime = cert['modulus']
    assert prime == 103
    assert all(prime % d for d in range(2, 11))

    def mod(value):
        value = Q(value)
        return value.numerator * pow(value.denominator, -1, prime) % prime

    K = [[2**w['seed_exponents'][l][(j-i) % len(w['seed_exponents'][l])]
          for j in range(6)] for l, i in w['row_blocks']]
    z = tuple(map(Q, w['z']))
    rows = []
    for row in K:
        g = []
        for k in range(6):
            den = sum(row[j] * z[(j-k) % 6] for j in range(6))
            inv = pow(mod(den), -1, prime)
            g.extend(v * inv % prime for v in row)
        rows.append(g)
    selected = cert['minor_columns_zero_based']
    assert len(selected) == len(set(selected)) == len(rows) == 24
    a = [[row[j] for j in selected] for row in rows]
    determinant = 1
    for col in range(24):
        pivot = next((i for i in range(col, 24) if a[i][col]), None)
        assert pivot is not None
        if pivot != col:
            a[col], a[pivot] = a[pivot], a[col]
            determinant = -determinant
        value = a[col][col]
        determinant = determinant * value % prime
        inv = pow(value, -1, prime)
        for i in range(col+1, 24):
            multiplier = a[i][col] * inv % prime
            for j in range(col, 24):
                a[i][j] = (a[i][j] - multiplier*a[col][j]) % prime
    determinant %= prime
    assert determinant == cert['minor_determinant_modulo'] != 0
    print('EXACT PASS: 24x24 response minor determinant =', determinant, '(mod 103)')
    print('The 24 rational response rows are linearly independent.')
    print('This is not a minimum-row theorem over different row entries or orbit data.')


if __name__ == '__main__':
    main()
