#!/usr/bin/env python3
"""Direct rational linear solves calibrate the rank-one shifted inverse identity."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def solve(matrix, rhs):
    a = [list(row) + [value] for row, value in zip(matrix, rhs)]
    n = len(rhs)
    for j in range(n):
        p = next(i for i in range(j, n) if a[i][j])
        a[j], a[p] = a[p], a[j]
        pivot = a[j][j]
        a[j] = [value / pivot for value in a[j]]
        for i in range(n):
            if i != j:
                factor = a[i][j]
                a[i] = [left - factor * right for left, right in zip(a[i], a[j])]
    return [row[-1] for row in a]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    s, c = [F(1, 5), F(2), F(31)], [F(1, 5), F(3, 10), F(1, 2)]
    target = F(1)
    H = lambda x: sum(mass * pole / (pole + x) for pole, mass in zip(s, c))
    Q = lambda x: sum(mass / (pole + x) for pole, mass in zip(s, c))
    rho = Q(target) / H(target)
    alpha, mu = (1 + rho) / sum(c), [mass * pole for pole, mass in zip(s, c)]
    operator = [[(s[i] if i == j else F(0)) - alpha * mu[j] for j in range(3)] for i in range(3)]
    records = []
    for x in [F(1, 7), F(3), F(20)]:
        matrix = [[value + (x if i == j else 0) for j, value in enumerate(row)]
                  for i, row in enumerate(operator)]
        actual = solve(matrix, [F(1)] * 3)
        g = 1 - alpha * H(x)
        assert actual == [1 / ((pole + x) * g) for pole in s]
        records.append(dict(shift=str(x), secular_sign=1 if g > 0 else -1,
                            all_shifted_inverse_coordinates_exact=True))
    proof = Path('proofs/2xn/secular_operator_form/PROOF.md')
    result = dict(status='PASS', started_utc=start, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  poles=list(map(str, s)), masses=list(map(str, c)), target=str(target), rho=str(rho),
                  records=records, proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
                  auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  arithmetic='Exact Fraction direct full-space Gaussian solves; no production imports or eigensolver',
                  solver_checks_run=0, scope='Noncyclic shifted-inverse calibration, no global dynamics claim.')
    assert not args.out.exists()
    args.out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
