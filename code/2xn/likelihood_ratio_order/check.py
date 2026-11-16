#!/usr/bin/env python3
"""Exact finite calibration of the two-row likelihood-order proof; no search."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def coefficients(x,y,u,v):
    dx,dy=x-u,y-v
    return (dy-2*dx,dy*(x+u)-2*dx*(y+v),dy*x*u-2*dx*y*v)


def weight(k,x,y):
    return (1+k*y)/(1+k*x)**2


def case(k,c,rho,values):
    x,y,u,v=values
    a0,a1,a2=coefficients(x,y,u,v)
    guard=a0<=0 and a2<=0 and (a1<=0 or a1*a1<=4*a0*a2)
    zero=a0==a1==a2==0
    WA=[weight(a,x,y) for a in k]
    WB=[weight(a,u,v) for a in k]
    NA=sum(w*z for w,z in zip(c,WA));DA=sum(w*a*z for w,a,z in zip(c,k,WA))
    NB=sum(w*z for w,z in zip(c,WB));DB=sum(w*a*z for w,a,z in zip(c,k,WB))
    covariance=sum(c[i]*c[j]*(k[j]-k[i])*(WA[i]*WB[j]-WA[j]*WB[i])
                   for i in range(len(k)) for j in range(i+1,len(k)))
    assert NA*DB-NB*DA==covariance
    FA,FB=rho*NA/DA,rho*NB/DB
    for z in [Q(1,8),Q(1),Q(8)]+k:
        polynomial=a0+a1*z+a2*z*z
        log_derivative=(y-v)/((1+z*y)*(1+z*v))-2*(x-u)/((1+z*x)*(1+z*u))
        denominator=(1+z*y)*(1+z*v)*(1+z*x)*(1+z*u)
        assert log_derivative==polynomial/denominator
        if guard:assert polynomial<=0
    if guard:
        assert FA>=FB
        if not zero and len(set(k))>1:assert FA>FB
    if zero:assert WA==WB and FA==FB
    if FA<FB:assert not guard
    for scale in [Q(1,7),Q(9)]:
        scaled=coefficients(*(scale*z for z in values))
        assert scaled==tuple(scale**(j+1)*a for j,a in enumerate((a0,a1,a2)))
    return {'columns':len(k),'coefficients':list(map(str,(a0,a1,a2))),
            'guard':guard,'zero_quadratic':zero,'constant_support':len(set(k))==1,
            'positive_middle_coefficient':a1>0,'actual_A':str(FA),'actual_B':str(FB)}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();started=utc()
    supports=[[Q(3)]*3,[Q(1,4),Q(4)],[Q(1,64),Q(1),Q(64)],
              [Q(2)**-20,Q(1,2),Q(3),Q(32),Q(2)**20]]
    pairs=[(Q(1),Q(1,4),Q(4),Q(49,4)),
           (Q(4),Q(49,4),Q(1),Q(1,4)),
           (Q(4),Q(1),Q(1),Q(4)),
           (Q(2),Q(3),Q(2),Q(3)),
           (Q(2),Q(1),Q(2),Q(4)),
           (Q(1,16),Q(64),Q(3),Q(1,32))]
    assert coefficients(*pairs[0])==(Q(-6),Q(15),Q(-237,8))
    assert 15**2<4*Q(-6)*Q(-237,8)
    records=[]
    for k in supports:
        raw=[Q(j+1) for j in range(len(k))];c=[r/sum(raw) for r in raw]
        for rho in [Q(1,5),Q(1),Q(7)]:
            for values in pairs:records.append(case(k,c,rho,values))
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/likelihood_ratio_order/PROOF.md'
    out={'status':'PASS','started_utc':started,'stopped_utc':utc(),
         'cases':len(records),'arithmetic':'Exact unbounded Fraction identities/inequalities; no solver or floating point',
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'records':records,'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Finite calibration of a necessary phase-order comparison only; no all-period exclusion or global convergence.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'}))


if __name__=='__main__':main()
