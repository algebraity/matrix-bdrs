#!/usr/bin/env python3
"""Exact reset-vector/Rayleigh/secular calibration, not an energy search."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()
def dot(mu,u,v):return sum(w*a*b for w,a,b in zip(mu,u,v))
def mv(A,v):return [sum(a*b for a,b in zip(row,v)) for row in A]


def actual(poles,c,rho,x,y):
    num=sum(w*s*(s+y)/(s+x)**2 for s,w in zip(poles,c))
    den=sum(w*(s+y)/(s+x)**2 for s,w in zip(poles,c))
    z=rho*num/den
    k=[1/s for s in poles]
    ww=[w*(1+a*y)/(1+a*x)**2 for a,w in zip(k,c)]
    assert z==rho*sum(ww)/sum(a*w for a,w in zip(k,ww))
    mu=[w*s for s,w in zip(poles,c)];e=[1/(s+x) for s in poles]
    Wx=[(1+y/s)*a for s,a in zip(poles,e)]
    residual=[(z-rho*s)*a for s,a in zip(poles,e)]
    assert dot(mu,Wx,residual)==0
    return z


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc();identities=0;nonmonotone=0
    supports=[[Q(3)],[Q(1,4),Q(7)],[Q(1,32),Q(2),Q(64)]]
    for poles in supports:
        raw=[Q(j+1) for j in range(len(poles))];c=[v/sum(raw) for v in raw];R=sum(c)
        mu=[w*s for s,w in zip(poles,c)];n=len(poles)
        for target in [Q(1,3),Q(1),Q(5)]:
            H0=sum(w*s/(s+target) for s,w in zip(poles,c))
            Q0=sum(w/(s+target) for s,w in zip(poles,c))
            rho=target*Q0/H0;alpha=(1+rho)/R
            assert alpha*H0==1
            C=[[(poles[i] if i==j else Q(0))-alpha*mu[j] for j in range(n)] for i in range(n)]
            assert all(mu[i]*C[i][j]==mu[j]*C[j][i] for i in range(n) for j in range(n))
            fixed=[1/(s+target) for s in poles]
            assert mv(C,fixed)==[-target*a for a in fixed]
            for x in [Q(1,64),Q(1),Q(64),target]:
                e=[1/(s+x) for s in poles];H=sum(w*s/(s+x) for s,w in zip(poles,c))
                J=dot(mu,e,e);g=1-alpha*H
                assert [a+x*b for a,b in zip(mv(C,e),e)]==[g]*n
                Le=[a+target*b for a,b in zip(mv(C,e),e)]
                error=dot(mu,e,Le)
                assert error==H*g+(target-x)*J and error>=0
                if len(set(poles))>1:assert (error==0)==(x==target)
                for y in [Q(1,7),Q(1),Q(9)]:actual(poles,c,rho,x,y);identities+=1
            if len(set(poles))>1:
                z=actual(poles,c,rho,target,2*target)
                assert z!=target
                e=[1/(s+z) for s in poles];Le=[a+target*b for a,b in zip(mv(C,e),e)]
                assert dot(mu,e,Le)>0;nonmonotone+=1
    # Existing certified obstruction inputs: no new trajectory or energy candidate.
    frozen=[([Q(2)**p for p in [20,-6,-24,-35,-17]],
             [Q(w,25609) for w in [8192,1,1024,16384,8]],Q(8),Q(16384),Q(2147483648)),
            ([Q(2)**p for p in [-28,-31,13,34,25]],
             [Q(w,4195377) for w in [16,4194304,1,1024,32]],Q(1,16),Q(9,1879048192),Q(96))]
    for k,c,rho,x,y in frozen:actual([1/a for a in k],c,rho,x,y);identities+=1
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/secular_operator_form/PROOF.md'
    out={'status':'PASS exact positive-operator/secular identities',
         'started_utc':start,'stopped_utc':utc(),'actual_quotient_checks':identities,
         'static_error_not_Lyapunov_controls':nonmonotone,
         'arithmetic':'Exact unbounded Fraction weighted matrix/resolvent identities; no eigensolver, logs or floating point',
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Exact structural generalized-Rayleigh/rank-one-secular framework only; no multistep energy, global trapping, periodic or convergence claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':main()
