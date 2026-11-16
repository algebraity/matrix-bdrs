#!/usr/bin/env python3
"""Exact factored-root and actual-response controls for the cubic crossing test."""
import argparse
from collections import Counter
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import combinations_with_replacement
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def mul(a,b):
    p=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return p


def discriminant(d,c,b,a):return 18*a*b*c*d-4*b**3*d+b*b*c*c-4*a*c**3-27*a*a*d*d


def quadratic(A,B,C):
    if A>0:return C<0 or(B<0 and B*B-4*A*C>0)
    if A<0:return C>0 or(B>0 and B*B-4*A*C>0)
    return B*C<0


def crosses(poly):
    d,c,b,a=list(poly)+[Q(0)]*(4-len(poly))
    if not a:return quadratic(b,c,d)
    if not d:return quadratic(a,b,c)
    if a*d<0:return True
    return discriminant(d,c,b,a)>0 and(a*c<0 or a*b<0)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc();count=0;response_cases=0
    roots=list(map(Q,[-3,-1,0]))+[Q(1,2),Q(2)]
    for degree in [0,1,2,3]:
        for selected in combinations_with_replacement(roots,degree):
            p=[Q(1)]
            for root in selected:p=mul(p,[-root,Q(1)])
            expected=any(root>0 and multiplicity%2 for root,multiplicity in Counter(selected).items())
            for sign in [Q(-1),Q(1)]:
                assert crosses([sign*v for v in p])==bool(expected)
                count+=1
    assert not crosses([Q(0)])
    for irreducible in [[Q(1),Q(0),Q(1)],[Q(2),Q(1),Q(1)]]:
        assert irreducible[1]**2-4*irreducible[0]*irreducible[2]<0
        for root in roots:
            p=mul([-root,Q(1)],irreducible)
            padded=p+[Q(0)]*(4-len(p))
            q_at_root=sum(a*root**j for j,a in enumerate(irreducible))
            q_disc=irreducible[1]**2-4*irreducible[0]*irreducible[2]
            assert discriminant(*padded)==q_disc*q_at_root*q_at_root
            for sign in [Q(-1),Q(1)]:
                assert crosses([sign*v for v in p])==(root>0)
                count+=1
    for k in [[Q(1),Q(4)],[Q(1,64),Q(1),Q(64)]]:
        c=[Q(j+1) for j in range(len(k))];c=[a/sum(c) for a in c]
        def step(x,y,rho):
            w=[cj*(1+kj*y)/(1+kj*x)**2 for kj,cj in zip(k,c)]
            return rho*sum(w)/sum(a*b for a,b in zip(k,w))
        for rho in [Q(1,7),Q(1),Q(9)]:
            for x,y,u,v in [(Q(1),Q(2),Q(4),Q(3)),(Q(2),Q(1),Q(2),Q(1)),
                            (Q(1,64),Q(8),Q(16),Q(1,4))]:
                z,w=step(x,y,rho),step(u,v,rho)
                P=[z-w+rho*(2*(x-u)-(y-v)),
                   z*(2*u+y)-w*(2*x+v)+rho*(x*x-u*u-2*u*y+2*x*v),
                   z*u*(u+2*y)-w*x*(x+2*v)+rho*(v*x*x-y*u*u),
                   y*z*u*u-v*w*x*x]
                assert all(a==0 for a in P) or crosses(P)
                response_cases+=1
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/cubic_crossing_test/PROOF.md'
    out={'status':'PASS exact cubic crossing controls','started_utc':start,'stopped_utc':utc(),
         'factored_polynomial_controls':count,'actual_noncyclic_response_pairs':response_cases,
         'arithmetic':'Exact unbounded Fraction sign/discriminant/factor identities; no root approximation or solver',
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Complete positive-axis cubic sign-change test and necessary actual phase-pair application; no global convergence or all-period exclusion.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':main()
