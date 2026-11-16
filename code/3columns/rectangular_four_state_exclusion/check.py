#!/usr/bin/env python3
"""Exact orbit-direction obstruction; no solver or numerical logarithms."""
from fractions import Fraction as Q
from pathlib import Path
from math import prod
import json

ROOT = Path(__file__).resolve().parents[3]
CERT = ROOT / 'results/3columns/rectangular_four_state_exclusion/certificate.json'


def pmul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out


def main():
    data=json.loads(CERT.read_text())
    q=[list(map(Q,row)) for row in data['q']]
    c=list(map(Q,data['c']));R=sum(c)
    assert R==1 and len(q)==4 and all(len(v)==3 and all(x>0 for x in v) for v in q)
    z=[[q[k][j]**2/q[k-1][j] for j in range(3)] for k in range(4)]
    lam=[sum(c[j]*z[k][j]/q[(k+1)%4][j] for j in range(3))/R for k in range(4)]
    d=[[c[j]/(lam[k]*q[(k+1)%4][j]) for j in range(3)] for k in range(4)]
    assert z==[list(map(Q,row)) for row in data['z']]
    assert lam==list(map(Q,data['lambda']))
    assert d==[list(map(Q,row)) for row in data['gradient']]
    assert all(sum(d[k][j]*z[k][j] for j in range(3))==R for k in range(4))
    cycle=data['state_cycle']
    factors=[sum(d[k][j]*z[l][j] for j in range(3)) for k,l in zip(cycle,cycle[1:])]
    assert factors==list(map(Q,data['cycle_factors']))
    assert prod(factors)==Q(data['product'])==Q(48,49)<R**3
    # Polynomial coefficient audit of the entire t>0, t!=1 family.
    denominator=pmul([1,1,1],[1,1,1])
    numerator=pmul(pmul([0,1],[2,1]),[2,0,1])
    assert [a-b for a,b in zip(denominator,numerator)]==[1,-2,1,0,0]
    print('EXACT PASS: inferred-gradient triangle product =48/49<1.')
    print('Polynomial identity for every t>0,t!=1 also passes.')
    print('All positive three-column matrices/row counts excluded for this direction family.')
    print('This is not a general period-four exclusion or universal convergence proof.')


if __name__=='__main__':main()
