#!/usr/bin/env python3
"""Exact ground-state covariance/sign/rank fixtures; no dynamical search."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def rank(matrix):
    a = [list(row) for row in matrix]
    r = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(r, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        for i in range(r + 1, len(a)):
            scale = a[i][j] / a[r][j]
            a[i] = [x - scale * y for x, y in zip(a[i], a[r])]
        r += 1
        if r == len(a):
            break
    return r


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    cases = [[F(3)], [F(1, 4), F(7)], [F(1, 4), F(1, 4), F(7)],
             [F(1, 32), F(2), F(64)], [F(1, 8), F(1), F(4), F(16)]]
    bilinear, cross, correlation, ranks = 0, 0, 0, 0
    records = []
    for s in cases:
        total = F(7, 5)
        c = [total * F(j + 1, sum(range(1, len(s) + 1))) for j in range(len(s))]
        mu = [a * b for a, b in zip(c, s)]
        d = len(set(s))
        for target in [F(1), F(1, 3)]:
            H = sum(a / (b + target) for a, b in zip(mu, s))
            Q = sum(a / (b + target) for a, b in zip(c, s))
            rho = target * Q / H
            alpha = (1 + rho) / total
            star = [1 / (a + target) for a in s]
            nu = [alpha * a * b for a, b in zip(mu, star)]
            assert sum(nu) == 1 and all(a > 0 for a in nu)

            def form(u, v):
                return sum(m * (pole + target) * a * b for m, pole, a, b in zip(mu, s, u, v)) - alpha * sum(a*b for a,b in zip(mu,u)) * sum(a*b for a,b in zip(mu,v))

            def covariance(u, v):
                return sum(m * a * b for m, a, b in zip(nu, u, v)) - sum(m*a for m,a in zip(nu,u)) * sum(m*b for m,b in zip(nu,v))

            for u in [[F(j - 1) for j in range(len(s))], [F(2*j+1) for j in range(len(s))]]:
                for v in [[F((-1)**j, j+1) for j in range(len(s))], star]:
                    assert form(u,v) == covariance([a/b for a,b in zip(u,star)], [a/b for a,b in zip(v,star)]) / alpha
                    bilinear += 1

            def vector(x):
                return [1 / (a + x) for a in s]

            def K(x, y):
                return form(vector(x), vector(y))

            shifts = [F(1,128), F(1,2), F(1), F(3), F(64), target]
            for x in shifts:
                for y in shifts:
                    cov = covariance(vector(x), vector(y))
                    pairs = sum(nu[i]*nu[j]*(s[i]-s[j])**2 / ((s[i]+x)*(s[j]+x)*(s[i]+y)*(s[j]+y)) for i in range(len(s)) for j in range(i+1,len(s)))
                    assert cov == pairs and cov >= 0
                    assert K(x,y) == (x-target)*(y-target)*cov/alpha
                    assert (cov > 0) == (d >= 2)
                    cross += 1
                    gap = K(x,x)*K(y,y) - K(x,y)**2
                    assert gap >= 0
                    assert (gap > 0) == (d >= 3 and x != y and x != target and y != target)
                    correlation += 1
            for m in range(1,5):
                xs = list(map(F,[2,7,31,127]))[:m]
                matrix = [[K(x,y) for y in xs] for x in xs]
                assert rank(matrix) == min(m,d-1)
                ranks += 1
            records.append(dict(distinct_poles=d, support_entries=len(s), target=str(target), total_mass=str(total), rho=str(rho), all_identities_exact=True))
    proof = Path('proofs/2xn/secular_operator_form/GROUND_STATE_COVARIANCE.md')
    result = dict(status='PASS exact ground-state covariance geometry', started_utc=start,
                  stopped_utc=datetime.now(timezone.utc).isoformat(), fixtures=len(records),
                  arbitrary_signed_bilinear_identities=bilinear, cross_sign_and_pair_expansions=cross,
                  strict_correlation_controls=correlation, exact_Gram_rank_controls=ranks, records=records,
                  checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
                  arithmetic='Exact unbounded Fraction bilinear forms, pair expansions and Gaussian ranks',
                  solver=None, solver_variables=0, solver_assertions=0,
                  scope='Static covariance/cross-state geometry only; no energy decrease, orbit, period exclusion or convergence theorem.')
    assert not args.out.exists()
    args.out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({key:value for key,value in result.items() if key!='records'}))


if __name__ == '__main__':
    main()
