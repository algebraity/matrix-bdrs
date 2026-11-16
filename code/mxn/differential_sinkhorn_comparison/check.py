#!/usr/bin/env python3
"""Independent finite rational/dual-number checks of the differential comparison."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime, timezone
import argparse
import hashlib
import json


def add(x,y): return tuple(a+b for a,b in zip(x,y))
def scale(q,x): return tuple(q*a for a in x)
def inv(x):
    a,b,c=x
    return (1/a,-b/a**2,b*b/a**3-c/a**2)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();start=datetime.now(timezone.utc).isoformat()
    specs=[
        ([[1,2,4],[1,1,1]],[F(1,3),F(2,3)],[F(1,6),F(1,3),F(1,2)],
         [2,1],[1,3],[2,-1]),
        ([[1,2,3],[4,1,2],[2,5,1]],[F(1,6),F(1,3),F(1,2)],
         [F(1,5),F(1,5),F(3,5)],[2,3,1],[1,4,2],[-2,1,3]),
        ([[1,2],[3,6]],[F(2,5),F(3,5)],[F(1,5),F(4,5)],
         [1,2],[2,1],[1,-1]),
        ([[1,2,4],[1,1,1]],[F(1,3),F(2,3)],[F(1,6),F(1,3),F(1,2)],
         [2,1],[2,1],[2,-1]),
    ]
    records=[]
    for rawK,r,c,a,b,h in specs:
        K=[list(map(F,row)) for row in rawK];a,b,h=map(lambda x:list(map(F,x)),(a,b,h))
        m,n=len(K),len(K[0])
        def linear(v):return [sum(K[i][j]*v[i] for i in range(m)) for j in range(n)]
        def ordinary(v):
            L=linear(v)
            return [r[i]/sum(K[i][j]*c[j]/L[j] for j in range(n)) for i in range(m)]
        La,Lb,Lh=linear(a),linear(b),linear(h);Sa,Sb=ordinary(a),ordinary(b)
        input_bound=ordinary([a[i]*a[i]/b[i] for i in range(m)])
        for i in range(m):
            w=[K[i][j]*c[j] for j in range(n)]
            den=sum(w[j]/La[j] for j in range(n))
            tangent=sum(w[j]*Lb[j]/La[j]**2 for j in range(n))
            H=r[i]/tangent
            # Direct polynomial dual evaluation of the ordinary map.
            jet=(F(0),F(0),F(0))
            for j in range(n):jet=add(jet,scale(w[j],inv((La[j],Lb[j],F(0)))))
            derivative=scale(r[i],inv(jet))[1]
            assert H*derivative==Sa[i]**2
            gap=tangent*(r[i]/Sb[i])-den**2
            squares=sum(w[j]*w[k]*(Lb[j]*La[k]-Lb[k]*La[j])**2/
                (La[j]**2*La[k]**2*Lb[j]*Lb[k]) for j in range(n) for k in range(j+1,n))
            assert gap==squares>=0
            assert H<=Sa[i]**2/Sb[i] and H<=input_bound[i]
            jet=(F(0),F(0),F(0))
            for j in range(n):jet=add(jet,scale(w[j],inv((La[j],Lh[j],F(0)))))
            second=2*scale(r[i],inv(jet))[2]
            braces=den*sum(w[j]*Lh[j]**2/La[j]**3 for j in range(n))-sum(w[j]*Lh[j]/La[j]**2 for j in range(n))**2
            assert second==-2*r[i]*braces/den**3 and second<=0
        records.append(dict(shape=[m,n],row_components=m,
            image_ratios_constant=all(Lb[j]*La[0]==Lb[0]*La[j] for j in range(n))))
    proof=Path('proofs/mxn/differential_sinkhorn_comparison/PROOF.md')
    result=dict(status='PASS',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fractions and truncated polynomial dual numbers',
        fixtures=records,solver=None,solver_variables=0,solver_assertions=0,
        scope='Finite checks supplement the full analytic proof; no convergence, projective ordering or new trajectory.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))


if __name__=='__main__':main()
