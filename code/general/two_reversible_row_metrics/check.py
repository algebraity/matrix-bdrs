#!/usr/bin/env python3
"""Finite exact calibration of the two-metric identities, not a search.

The derivative branch differentiates H=A(C(a)^2/C(b)) through raw
positive quotient sums, without calling any production code or using
the asserted M,N derivative formulas. No logarithm or floating arithmetic.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
from itertools import combinations
import json
from pathlib import Path


class Jet:
    def __init__(self, value, gradient):
        self.v, self.g = F(value), tuple(map(F, gradient))
    def coerce(self, other):
        return other if isinstance(other, Jet) else Jet(other, [0]*len(self.g))
    def __add__(self, other):
        other = self.coerce(other)
        return Jet(self.v+other.v, [a+b for a,b in zip(self.g, other.g)])
    __radd__ = __add__
    def __neg__(self):
        return Jet(-self.v, [-a for a in self.g])
    def __sub__(self, other):
        return self+-self.coerce(other)
    def __rsub__(self, other):
        return self.coerce(other)+-self
    def __mul__(self, other):
        other = self.coerce(other)
        return Jet(self.v*other.v, [a*other.v+self.v*b for a,b in zip(self.g,other.g)])
    __rmul__ = __mul__
    def inv(self):
        return Jet(1/self.v, [-a/self.v**2 for a in self.g])
    def __truediv__(self, other):
        return self*self.coerce(other).inv()
    def __rtruediv__(self, other):
        return self.coerce(other)*self.inv()


def rank(matrix):
    a = [list(map(F,row)) for row in matrix]
    count = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(count,len(a)) if a[i][col]), None)
        if pivot is None:
            continue
        a[count],a[pivot] = a[pivot],a[count]
        scale = a[count][col]
        a[count] = [x/scale for x in a[count]]
        for i in range(len(a)):
            if i != count:
                scale = a[i][col]
                a[i] = [x-scale*y for x,y in zip(a[i],a[count])]
        count += 1
        if count == len(a):
            break
    return count


def determinant(matrix):
    a = [row[:] for row in matrix]
    det = F(1)
    for col in range(len(a)):
        p = next((i for i in range(col,len(a)) if a[i][col]),None)
        if p is None:
            return F(0)
        if p != col:
            a[col],a[p] = a[p],a[col]
            det = -det
        q = a[col][col]
        det *= q
        for i in range(col+1,len(a)):
            v = a[i][col]/q
            for j in range(col+1,len(a)):
                a[i][j] -= v*a[col][j]
    return det


def matrices(K,c,a,b):
    m,n = len(a),len(c)
    la = [sum(K[i][j]*a[i] for i in range(m)) for j in range(n)]
    lb = [sum(K[i][j]*b[i] for i in range(m)) for j in range(n)]
    B = [[sum(c[j]*K[i][j]*K[l][j]/la[j]**2 for j in range(n))
          for l in range(m)] for i in range(m)]
    D = [[sum(c[j]*lb[j]*K[i][j]*K[l][j]/la[j]**3 for j in range(n))
          for l in range(m)] for i in range(m)]
    d = [sum(B[i][l]*b[l] for l in range(m)) for i in range(m)]
    assert d == [sum(D[i][l]*a[l] for l in range(m)) for i in range(m)]
    M = [[D[i][l]*a[l]/d[i] for l in range(m)] for i in range(m)]
    N = [[B[i][l]*b[l]/d[i] for l in range(m)] for i in range(m)]
    pm,pn = [a[i]*d[i] for i in range(m)],[b[i]*d[i] for i in range(m)]
    return B,D,d,M,N,pm,pn


def raw_jet(K,c,r,a,b):
    m,n = len(a),len(c)
    aj = [Jet(a[i],[a[i]*int(h==i) for h in range(2*m)]) for i in range(m)]
    bj = [Jet(b[i],[b[i]*int(h==m+i) for h in range(2*m)]) for i in range(m)]
    ca = [c[j]/sum(K[i][j]*aj[i] for i in range(m)) for j in range(n)]
    cb = [c[j]/sum(K[i][j]*bj[i] for i in range(m)) for j in range(n)]
    z = [ca[j]*ca[j]/cb[j] for j in range(n)]
    return [r[i]/sum(K[i][j]*z[j] for j in range(n)) for i in range(m)]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    models = [
        [[1,1,1],[5,1,1],[1,5,1]],
        [[1,1,1,2,3],[5,1,1,6,7],[1,5,1,6,9]],
        [[1,1,1],[5,1,1],[1,5,1],[6,2,2],[2,6,2]],
        [[1,1,1],[2,3,4],[3,4,5]],
        [[2,4,6],[3,6,9],[5,10,15]],
        [[F(1,100),F(1,100),10],[1,1,1]],
    ]
    counts = dict(fixtures=0,raw_derivative_entries=0,reversibility_entries=0,
                  loewner_principal_minors=0,entry_metric_comparisons=0,
                  rank_checks=0,gauge_checks=0)
    for model in models:
        K = [list(map(F,row)) for row in model]
        m,n = len(K),len(K[0])
        c = [F(j+1,sum(range(1,n+1))) for j in range(n)]
        r = [F(1,m)]*m
        pairs = [([F(1)]*m,[F(1)]*m),
                 ([F(i+1,i+2) for i in range(m)],[F(2*i+3,i+1) for i in range(m)]),
                 ([F(3)]*m,[F(7)]*m)]
        if m == 2:
            c = [F(1,3)]*3
            r = [F(1,51),F(50,51)]
            pairs += [([F(1),F(1)],[F(1,100),F(1)])]
        for a,b in pairs:
            B,D,d,M,N,pm,pn = matrices(K,c,a,b)
            alpha,beta = min(v/u for u,v in zip(a,b)),max(v/u for u,v in zip(a,b))
            factor = beta/alpha
            nuM,nuN = [x/sum(pm) for x in pm],[x/sum(pn) for x in pn]
            for i in range(m):
                assert sum(M[i]) == sum(N[i]) == 1
                assert 1/factor <= nuM[i]/nuN[i] <= factor
                assert sum(abs(x-y) for x,y in zip(M[i],N[i])) <= factor-1
                for l in range(m):
                    assert pm[i]*M[i][l] == pm[l]*M[l][i] == a[i]*a[l]*D[i][l]
                    assert pn[i]*N[i][l] == pn[l]*N[l][i] == b[i]*b[l]*B[i][l]
                    assert 1/factor <= M[i][l]/N[i][l] <= factor
                    counts['reversibility_entries'] += 2
                    counts['entry_metric_comparisons'] += 1
            for size in range(1,m+1):
                for ids in combinations(range(m),size):
                    for block in [B,D,
                        [[D[i][l]-alpha*B[i][l] for l in range(m)] for i in range(m)],
                        [[beta*B[i][l]-D[i][l] for l in range(m)] for i in range(m)]]:
                        assert determinant([[block[i][l] for l in ids] for i in ids]) >= 0
                        counts['loewner_principal_minors'] += 1
            assert rank(B) == rank(D) == rank(K)
            counts['rank_checks'] += 2
            jets = raw_jet(K,c,r,a,b)
            for i in range(m):
                assert jets[i].v == r[i]/d[i]
                assert [v/jets[i].v for v in jets[i].g] == [2*x for x in M[i]]+[-x for x in N[i]]
                counts['raw_derivative_entries'] += 2*m
            alt = matrices(K,c,[F(3,5)*x for x in a],[F(7,2)*x for x in b])
            assert alt[3] == M and alt[4] == N
            assert [x/sum(alt[5]) for x in alt[5]] == nuM
            assert [x/sum(alt[6]) for x in alt[6]] == nuN
            counts['gauge_checks'] += 1
            if alpha == beta:
                assert M == N and nuM == nuN
            if m == 2 and b == [F(1,100),F(1)]:
                mu,nu = M[0][0]-M[1][0],N[0][0]-N[1][0]
                assert mu == F(112009089789,152288428409)
                assert nu == F(11311786890,152288428409)
                assert 0 < mu < 1 and 0 < nu < 1 and 1-2*mu+nu < 0
            counts['fixtures'] += 1
    root = Path(__file__).resolve().parents[3]
    paths = ['proofs/general/two_reversible_row_metrics/PROOF.md',
             'code/general/two_reversible_row_metrics/check.py']
    record = dict(status='PASS',author='agent4',started_utc=started,
        finished_utc=datetime.now(timezone.utc).isoformat(),counts=counts,
        source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in paths},
        arithmetic='Fractions only; independent quotient-sum first-order jets',
        scope='Finite implementation calibration of identities; no global convergence, physical cycle, solver, search, spectral numerical test or formal certification.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record))


if __name__ == '__main__':
    main()
