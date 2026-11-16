#!/usr/bin/env python3
"""Exact pair-cubic identities and elementary one-root controls; no search."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import argparse,hashlib,json

def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out
def value(a,k):return sum(v*k**i for i,v in enumerate(a))
def coeff(x,y,z,u,v,w,rho):
    return [z-w+rho*(2*(x-u)-(y-v)),
        z*(2*u+y)-w*(2*x+v)+rho*(x*x-u*u-2*u*y+2*x*v),
        z*u*(u+2*y)-w*x*(x+2*v)+rho*(v*x*x-y*u*u),
        y*z*u*u-v*w*x*x]

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();started=datetime.now(timezone.utc).isoformat();checks=0
    fixtures=[tuple(map(F,vs)) for vs in [(1,2,4,8,16,32),(1,1,3,2,2,4),(1,3,2,1,4,2),(2,3,4,2,3,4),(2,3,4,2,3,5),(4,1,16,8,32,2)]]
    for vals in fixtures:
        x,y,z,u,v,w=vals
        for rho in [F(1,7),F(1),F(8)]:
            N0=[-rho,z-rho*y,y*z];N1=[-rho,w-rho*v,v*w]
            a=mul(N0,[F(1),2*u,u*u]);b=mul(N1,[F(1),2*x,x*x]);p=[q-r for q,r in zip(a,b)]
            cubic=coeff(*vals,rho);assert p==[F(0)]+cubic
            assert all(v==0 for v in p)==((x,y,z)==(u,v,w))
            for k in [F(1,64),F(1),F(64)]:
                response0=(1+k*y)*(k*z-rho)/(1+k*x)**2
                response1=(1+k*v)*(k*w-rho)/(1+k*u)**2
                assert response0-response1==k*value(cubic,k)/((1+k*x)**2*(1+k*u)**2)
                checks+=1
    # Nonnegative cubics can have a positive zero; the proof must not assume strictness.
    for alpha in [F(1,3),F(1),F(7)]:
        cubic=mul([alpha*alpha,-2*alpha,F(1)],[F(2),F(1)])
        assert value(cubic,alpha)==0
        for k in [alpha/2,alpha*2,F(9)]:assert value(cubic,k)==(k-alpha)**2*(k+2)>=0
    proof=Path('proofs/2xn/pair_response_crossing/PROOF.md')
    rec=dict(status='PASS',started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fraction coefficient convolution and rational response identities',response_checks=checks,
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Finite algebra calibration of complete all-period pair-crossing proof; no periodic search, universal exclusion or convergence claim.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
if __name__=='__main__':main()
