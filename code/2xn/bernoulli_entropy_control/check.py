#!/usr/bin/env python3
"""Exact finite fixtures for Bernoulli entropy/elasticity control; no search."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def data(k, c, rho, x):
    probabilities = [a*x/(1+a*x) for a in k]
    p = sum(a*b for a, b in zip(c, probabilities))
    m2 = sum(a*b*b for a, b in zip(c, probabilities))
    m3 = sum(a*b*b*b for a, b in zip(c, probabilities))
    variance = m2-p*p
    denominator = p*(1-p)
    mu = variance/denominator
    pprime = p-m2
    variance_prime = 2*(m2-m3-p*pprime)
    denominator_prime = pprime*(1-2*p)
    muprime = (variance_prime*denominator-variance*denominator_prime)/denominator**2
    q = sum(w*a/(1+a*x) for a, w in zip(k, c))
    second = sum(w*a*a/(1+a*x)**2 for a, w in zip(k, c))
    third = sum(w*a*a*a/(1+a*x)**3 for a, w in zip(k, c))
    T = rho/q-rho*x
    Tprime = rho*(second/q**2-1)
    Tsecond = 2*rho*(second**2-q*third)/q**3
    assert T > 0 and 0 < p < 1 and pprime > 0
    assert 0 <= mu < 1 and mu == x*Tprime/T
    assert muprime == mu*(1-mu)+x*x*Tsecond/T
    assert abs(muprime) <= mu*(1-mu)
    assert Tsecond <= 0
    if len(set(k)) == 1:
        assert mu == muprime == Tprime == Tsecond == 0
    else:
        assert 0 < mu < 1 and Tprime > 0 and Tsecond < 0
    return {'p':p, 'mu':mu, 'muprime':muprime, 'T':T}


def check(k, c, rho, x, y):
    dx = data(k, c, rho, x)
    dy = data(k, c, rho, y)
    swapped = data([1/a for a in k], c, 1/rho, 1/x)
    assert swapped['T'] == 1/dx['T']
    assert swapped['mu'] == dx['mu']
    assert swapped['muprime'] == -dx['muprime']
    if dx['mu']:
        odds_ratio = (dx['mu']/(1-dx['mu']))/(dy['mu']/(1-dy['mu']))
        assert min(x/y,y/x) <= odds_ratio <= max(x/y,y/x)
    A = sum(w/(1+a*x)**2 for a,w in zip(k,c))
    B = sum(w*a/(1+a*x)**2 for a,w in zip(k,c))
    C = sum(w*a*a/(1+a*x)**2 for a,w in zip(k,c))
    z = rho*(A+y*B)/(B+y*C)
    p,mu = dx['p'],dx['mu']
    q = p*y/(x*(1-p)+p*y)
    qbar = (1-mu)*p+mu*q
    assert qbar == rho*x/(z+rho*x)
    a = rho/(1+rho)
    assert 0 < a < 1 and a/qbar**2+(1-a)/(1-qbar)**2 > 0
    return {'columns':len(k), 'constant_ratio':len(set(k))==1,
            'equal_states':x==y, 'exact_elasticity_bound':True,
            'exact_reciprocal_identity':True,
            'exact_probability_mixing':True}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    start=utc()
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
                records.append(check(k,c,rho,x,y))
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/bernoulli_entropy_control/PROOF.md'
    result={'status':'PASS','started_utc':start,'stopped_utc':utc(),
            'method':'Exact Fraction finite identities and rational inequalities; no logs, solver or floating point',
            'cases':len(records),'records':records,
            'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
            'solver':None,'solver_variables':0,'solver_assertions':0,
            'scope':'Finite implementation checks of the complete analytic entropy/elasticity proof; no energy dissipation or convergence claim'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='records'}))


if __name__=='__main__':
    main()
