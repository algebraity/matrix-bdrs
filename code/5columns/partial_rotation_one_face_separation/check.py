#!/usr/bin/env python3
"""Exact monomial counts and rational endpoint/slope identity checks."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def compositions(n, k):
    if k==1:
        yield (n,)
    else:
        for a in range(n+1):
            for b in compositions(n-a,k-1):
                yield (a,)+b


def rotate(exponents):
    return exponents[3:4]+exponents[:3]+exponents[4:]


def orbit(exponents):
    values=[]
    for _ in range(4):
        values.append(exponents)
        exponents=rotate(exponents)
    return frozenset(values)


def response(a,f,z):
    L=[f+sum(z[j]*a[(j-i)%4] for j in range(4)) for i in range(4)]
    assert min(L)>0
    B=[sum(z[j]*a[(j-i)%4]/L[i] for i in range(4))/4 for j in range(4)]
    B.append(sum(f/v for v in L)/4)
    assert sum(B)==1
    return B,L


def main():
    started=datetime.now(timezone.utc).isoformat()
    counts=[]
    for n,expected in zip(range(4,8),((10,19),(14,32),(22,51),(30,76))):
        all_orbits={orbit(e) for e in compositions(n,5)}
        fixed_zero={o for o in all_orbits if any(e[4]==0 for e in o)}
        moving_zero={o for o in all_orbits if any(e[0]==0 for e in o)}
        assert (len(fixed_zero),len(moving_zero))==expected
        counts.append({'degree':n,'fixed_zero_orbits':len(fixed_zero),'moving_zero_orbits':len(moving_zero)})
    z=list(map(Q,(2,3,5,7)))
    S=sum(z)
    cases=0
    for a,f in (([1,2,3,4],Q(5)),([2,2,3,5],Q(1,2)),([3,3,3,3],Q(2))):
        a=list(map(Q,a))
        B,L=response(a,f,z)
        b=[v+f/S for v in a]
        tmax=S*min(b)
        endpoint=[v-tmax/S for v in b]
        assert tmax>f>0 and min(endpoint)==0
        B0,L0=response(b,Q(0),z)
        B1,L1=response(endpoint,tmax,z)
        assert L0==L==L1
        assert [B[j]+B[4]*z[j]/S for j in range(4)]==B0[:4]
        theta=f/tmax
        assert B==[(1-theta)*x+theta*y for x,y in zip(B0,B1)]
        R=sum(1/v for v in L)/4
        for y in ([0,0,0,0,1],[0,0,0,0,-1],[2,-1,4,-3,7]):
            C=Q(y[4])-sum(y[j]*z[j] for j in range(4))/S
            dot=lambda x:sum(v*w for v,w in zip(y,x))
            assert dot(B)==dot(B0)+f*R*C
            assert dot(B)-dot(B1)==(f-tmax)*R*C
            p=[Q(1,5)]*5
            yprime=list(map(Q,y))
            yprime[4]=sum(y[j]*z[j] for j in range(4))/S
            assert sum(yprime[j]*p[j] for j in range(5))==sum(y[j]*p[j] for j in range(5))-p[4]*C
            if C>0:
                assert dot(B)>dot(B0)
            if C<0:
                assert dot(B)>dot(B1)
            cases+=1
    print(json.dumps({'status':'PASS','started_utc':started,
        'stopped_utc':datetime.now(timezone.utc).isoformat(),'columns':5,'period':4,
        'monomial_orbit_counts':counts,'exact_rational_slope_cases':cases,
        'solver':'none; finite exact enumeration','solver_variables':0,'solver_assertions':0,
        'arithmetic':'unbounded exact Fraction/integer','interval_precision':'not used',
        'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'scope':'Finite count/identity checks; general two-case proof and full Lean separate'}),flush=True)


if __name__=='__main__':
    main()
