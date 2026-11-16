#!/usr/bin/env python3
"""Exact scalar image/inverse and counterexample-history checks; no search."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import argparse,hashlib,json

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();started=datetime.now(timezone.utc).isoformat();cases=0
    for k in [[F(3)]*3,[F(1,64),F(64)],[F(1,32),F(3),F(64)]]:
        raw=list(map(F,range(1,len(k)+1)));c=[v/sum(raw) for v in raw]
        def moments(x):return [sum(cj*kj**q/(1+kj*x)**2 for cj,kj in zip(c,k)) for q in range(3)]
        for rho in [F(1,16),F(1),F(8)]:
            lo,hi=rho/max(k),rho/min(k)
            for x,y in [(F(1),F(1)),(F(1,1024),F(1024)),(F(3,7),F(5,13))]:
                A,B,C=moments(x);z=rho*(A+y*B)/(B+y*C)
                if len(set(k))==1:assert z==rho/k[0] and A*C==B*B;continue
                assert A*C>B*B and rho*B/C<z<rho*A/B and lo<z<hi
                recovered=(rho*A-z*B)/(z*C-rho*B);assert recovered==y>0
                P=[kj*x/(1+kj*x) for kj in k];p=sum(cj*v for cj,v in zip(c,P));var=sum(cj*(v-p)**2 for cj,v in zip(c,P));mu=var/(p*(1-p))
                qbar=rho*x/(z+rho*x);assert (1-mu)*p<qbar<(1-mu)*p+mu
                bottom=rho*(A+hi*B)/(B+hi*C);top=rho*(A+lo*B)/(B+lo*C)
                assert (bottom<z<top)==(lo<y<hi)
                cases+=1
    w=F(2)**-80;x=8/w
    A=w/(1+2*w*w)**2+(1-w)/9
    B=w**3/(1+2*w*w)**2+(1-w)/9
    assert A<(1+8*w)/9 and B>(1-w)/9
    assert A/B<(1+8*w)/(1-w)<2<x
    proof=Path('proofs/2xn/positive_pair_image/PROOF.md')
    rec=dict(status='PASS',started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fraction image/inverse/Bernoulli identities',nonconstant_image_cases=cases,
        corrected_counterexample_pair_outside_first_image=True,solver=None,solver_variables=0,solver_assertions=0,
        scope='Exact pair image and backward-positive-history distinction; no energy inequality, periodic exclusion or convergence theorem.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
if __name__=='__main__':main()
