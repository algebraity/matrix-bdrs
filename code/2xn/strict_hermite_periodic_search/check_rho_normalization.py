#!/usr/bin/env python3
"""Exact row-inverse/state-scaling and noncyclic strict-Gram controls."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def step(k,c,rho,x,y):
    w=[b*(1+a*y)/(1+a*x)**2 for a,b in zip(k,c)]
    return rho*sum(w)/sum(a*b for a,b in zip(k,w))


def spd(A):
    C=[list(row) for row in A];n=len(C)
    for j in range(n):
        p=C[j][j];assert p>0
        for i in range(j+1,n):
            for l in range(j+1,n):C[i][l]-=C[i][j]*C[j][l]/p


def gram(poles,mass,knots):
    q=[sum(c/(s+x) for c,s in zip(mass,poles)) for x in knots]
    d=[sum(c/(s+x)**2 for c,s in zip(mass,poles)) for x in knots]
    G0=[[sum(c/((s+x)*(s+y)) for c,s in zip(mass,poles)) for y in knots] for x in knots]
    G1=[[sum(c*s/((s+x)*(s+y)) for c,s in zip(mass,poles)) for y in knots] for x in knots]
    B=[[sum(mass)]+q]+[[q[i]]+G0[i] for i in range(len(knots))]
    spd(B);spd(G1)
    assert all(G0[i][i]==d[i] and G1[i][i]==q[i]-knots[i]*d[i] for i in range(len(knots)))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc();identities=0;gram_controls=0
    for k in [[Q(1),Q(4)],[Q(1,32),Q(3),Q(64)],
              [Q(2)**-20,Q(1),Q(2)**20]]:
        raw=[Q(j+1) for j in range(len(k))];c=[v/sum(raw) for v in raw]
        for rho in [Q(1,7),Q(1),Q(7)]:
            for x,y in [(Q(1),Q(1)),(Q(1,64),Q(64)),(Q(3,7),Q(5,13))]:
                z=step(k,c,rho,x,y)
                for scale in [Q(1),Q(18)]:
                    kk=[1/(scale*a) for a in k]
                    assert step(kk,c,1/rho,scale/x,scale/y)==scale/z
                    identities+=1
    for raw in [[1,3,10,18,6,2],[1,4,16,32,8,2]]:
        word=list(map(Q,raw));a,b,c,d,e,f=word
        assert a==1 and 1<f<b<e<c<d
        mirror=[d/word[(i+3)%6] for i in range(6)]
        aa,bb,cc,dd,ee,ff=mirror;assert aa==1 and 1<ff<bb<ee<cc<dd
        assert [dd/mirror[(i+3)%6] for i in range(6)]==word
        poles=list(map(Q,[1,2,3,5,8,13,21]));mass=[Q(j,28) for j in range(1,8)]
        gram(poles,mass,word)
        gram([d/s for s in poles],mass,mirror)
        gram_controls+=2
    root=Path(__file__).resolve().parents[3]
    sources=['proofs/2xn/strict_hermite_periodic_search/RHO_NORMALIZATION.md',
             'proofs/2xn/stieltjes_periodic_search/RHO_NORMALIZATION.md',
             'code/2xn/strict_hermite_periodic_search/check_rho_normalization.py',
             'code/2xn/strict_hermite_periodic_search/build.py']
    out={'status':'PASS exact row-ratio normalization controls','started_utc':start,'stopped_utc':utc(),
         'physical_identity_checks':identities,'strict_noncyclic_Gram_controls':gram_controls,
         'source_hashes':{p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in sources},
         'arithmetic':'Exact unbounded Fraction identities and positive LDL pivots; no solver or floating point',
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Coverage-preserving rho<=1 symmetry for free physical/Stieltjes words and strict Hermite words; no actual feasible cyclic point or convergence theorem.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':main()
