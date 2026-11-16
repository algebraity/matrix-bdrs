#!/usr/bin/env python3
"""Exact image-domain caution for the single endpoint Möbius reference."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json

ROOT=Path(__file__).resolve().parents[3]


def main():
    start=datetime.now(timezone.utc).isoformat(timespec='microseconds')
    k=[Q(1),Q(100),Q(10**8)]
    c=[1-Q(1,100)-Q(1,10**12),Q(1,100),Q(1,10**12)]
    assert min(k+c)>0 and sum(c)==1
    a=sum(cj*kj/(1+kj) for kj,cj in zip(k,c));rho=a/(1-a)
    r=[a,1-a]
    a0=rho/sum(cj*kj for kj,cj in zip(k,c))
    b=rho*sum(cj/kj for kj,cj in zip(k,c))
    assert 0<a0<1<b
    m=(b-1)/(1-a0)
    x,y=2*rho/k[-1],rho/2
    assert rho/max(k)<x<rho/min(k) and rho/max(k)<y<rho/min(k)
    aa=sum(cj/(1+kj*x)**2 for kj,cj in zip(k,c))
    bb=sum(cj*kj/(1+kj*x)**2 for kj,cj in zip(k,c))
    cc=sum(cj*kj**2/(1+kj*x)**2 for kj,cj in zip(k,c))
    z=rho*(aa+y*bb)/(bb+y*cc)
    poly=lambda q:q*q-(rho*m+b)*q+rho*a0*m
    assert poly(rho*m)==rho*m*(a0-b)<0
    assert poly(a0)==a0*(a0-b)<0
    assert poly(z)>0 and 0<z<rho*m
    assert z<a0
    # Exact original input and first row update, with the given probability marginals.
    ka=[[kj for kj in k],[Q(1)]*3]
    rowa,rowb=[x,Q(1)],[y,Q(1)]
    ca=[c[j]/(1+k[j]*x) for j in range(3)]
    cb=[c[j]/(1+k[j]*y) for j in range(3)]
    matrix=[[rowa[i]*ka[i][j]*ca[j] for j in range(3)] for i in range(2)]
    aux=[ca[j]/cb[j] for j in range(3)]
    assert min(aux)>0 and min(v for row in matrix for v in row)>0
    assert [sum(matrix[i][j] for i in range(2)) for j in range(3)]==c
    newrow=[r[i]/sum(matrix[i][j]*aux[j] for j in range(3)) for i in range(2)]
    assert newrow[0]*rowa[0]/(newrow[1]*rowa[1])==z
    proof=ROOT/'proofs/2xn/fixed_point_mobius_mixtures/REFERENCE_DOMAIN_CAUTION.md'
    rec={'agent':'Agent2','started':start,'stopped':datetime.now(timezone.utc).isoformat(timespec='microseconds'),
         'status':'PASS exact rational state-domain caution and valid original update',
         'shape':[2,3],'arithmetic':'Exact Fraction; no numerical roots/logarithms/solver',
         'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':sha256(proof.read_bytes()).hexdigest(),
         'k':list(map(str,k)),'c':list(map(str,c)),'rho':str(rho),'a0':str(a0),'B':str(b),'m':str(m),
         'current':str(x),'previous':str(y),'following':str(z),
         'P_at_following':str(poly(z)),'P_at_internal_point':str(poly(rho*m)),
         'positive_cleared_following_polynomial_numerator':str(poly(z).numerator),
         'positive_internal_minus_following_numerator':str((rho*m-z).numerator),
         'scope':'One actual state outside both specific reference-image domains; no nonconvergence or failure of eventual entry claimed.'}
    out=ROOT/'results/2xn/fixed_point_mobius_mixtures/REFERENCE_DOMAIN_CHECK.json'
    out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(rec,indent=2)+'\n')
    print(json.dumps({name:rec[name] for name in ['agent','started','stopped','status','shape','checker_sha256','proof_sha256','scope']},indent=2),flush=True)


if __name__=='__main__':main()
