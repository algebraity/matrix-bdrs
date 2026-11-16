#!/usr/bin/env python3
"""Exact finite fixtures for the two-row Bernoulli momentum reformulation."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def check_case(k, c, rho, x, y):
    assert k and len(k) == len(c) and min(k+c+[rho,x,y]) > 0 and sum(c) == 1
    A = sum(cj/(1+kj*x)**2 for kj,cj in zip(k,c))
    B = sum(cj*kj/(1+kj*x)**2 for kj,cj in zip(k,c))
    C = sum(cj*kj**2/(1+kj*x)**2 for kj,cj in zip(k,c))
    z = rho*(A+y*B)/(B+y*C)
    probabilities = [kj*x/(1+kj*x) for kj in k]
    p = sum(cj*pj for cj,pj in zip(c,probabilities))
    variance = sum(cj*(pj-p)**2 for cj,pj in zip(c,probabilities))
    assert variance == x*x*(C-(B+x*C)**2)
    assert A+2*x*B+x*x*C == 1
    complement = sum(cj*pj*(1-pj) for cj,pj in zip(c,probabilities))
    assert 0 < p < 1 and complement > 0
    assert complement+variance == p*(1-p)
    mu = variance/(p*(1-p))
    assert 0 <= mu < 1
    q = p*y/(x*(1-p)+p*y)
    mixture = (1-mu)*p+mu*q
    assert 0 < q < 1 and mixture == rho*x/(z+rho*x)
    if len(set(k)) == 1:
        assert mu == 0 and mixture == p
    else:
        assert mu > 0
        if x == y:
            assert q == mixture == p
        else:
            assert min(p,q) < mixture < max(p,q)
    return {'columns':len(k),'equal_states':x==y,'one_ratio':len(set(k))==1,
            'strict_probability_mixing':bool(mu>0 and x!=y)}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    started=utc()
    supports=[[Q(1)],[Q(7)]*3,[Q(1),Q(16)],
              [Q(1,32),Q(3),Q(64)],
              [Q(2)**e for e in [-31,-28,13,25,34]]]
    records=[]
    for k in supports:
        raw=[Q(j+1) for j in range(len(k))]
        c=[v/sum(raw) for v in raw]
        for rho in [Q(1,17),Q(1),Q(8)]:
            for x,y in [(Q(1),Q(1)),(Q(1,1024),Q(1024)),
                        (Q(1024),Q(1,1024)),(Q(2)**-30,Q(2)**30),
                        (Q(3,7),Q(5,13))]:
                records.append(check_case(k,c,rho,x,y))
    result={'status':'PASS','started_utc':started,'stopped_utc':utc(),
            'method':'Exact Python Fraction arithmetic; no solver or floating point',
            'cases':len(records),'records':records,
            'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'scope':'Finite rational implementation fixtures only; no global two-row convergence claim'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='records'}))


if __name__=='__main__':
    main()
