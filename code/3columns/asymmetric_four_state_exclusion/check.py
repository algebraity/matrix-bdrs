#!/usr/bin/env python3
"""Minimal exact two-feature no-orbit certificate, with necessary-data audit."""
from fractions import Fraction as Q
from itertools import permutations
from pathlib import Path
from math import prod
import json

ROOT=Path(__file__).resolve().parents[3]
CERT=ROOT/'results/3columns/asymmetric_four_state_exclusion/certificate.json'


def main():
    cert=json.loads(CERT.read_text())
    q=[list(map(Q,row)) for row in cert['q']]
    c=list(map(Q,cert['c']))
    assert len(q)==4 and all(len(row)==3 and all(x>0 for x in row) for row in q)
    assert sum(c)==1 and all(x>0 for x in c)
    z=[[q[k][j]**2/q[k-1][j] for j in range(3)] for k in range(4)]
    Z0=[64*x for x in z[0]];Z1=[4096*x for x in z[1]]
    assert [Z0,Z1]==[[1,128,64],[1,4,4096]]
    h=[]
    for k in range(4):
        v=[c[j]*z[k][j]/q[(k+1)%4][j] for j in range(3)]
        h.append([x/sum(v) for x in v])
    targets=[h[0][0],h[1][0]]
    assert targets==list(map(Q,cert['feature_targets']))==[Q(1,4129),Q(1,268437505)]
    y=list(map(Q,cert['separator']))
    assert y==[-1,64]
    # Numerator s0*(64L0-L1); exact coefficient comparison, no samples.
    linear=[64*a-b for a,b in zip(Z0,Z1)]
    assert linear==[63,8188,0]
    assert all(x>=0 for x in linear) and linear[0]>0
    target=sum(a*b for a,b in zip(y,targets))
    assert target==Q(cert['target_dot'])<0
    # Redundantly verify why passing all20 multiplicative constraints was insufficient.
    lam=[sum(c[j]*z[k][j]/q[(k+1)%4][j] for j in range(3)) for k in range(4)]
    d=[[c[j]/(lam[k]*q[(k+1)%4][j]) for j in range(3)] for k in range(4)]
    C=[[sum(d[k][j]*z[l][j] for j in range(3)) for l in range(4)] for k in range(4)]
    count=0
    for length in range(2,5):
        for cycle in permutations(range(4),length):
            if cycle[0]!=min(cycle):continue
            value=prod(C[k][l] for k,l in zip(cycle,cycle[1:]+cycle[:1]))
            assert value>=1
            count+=1
    assert count==20
    print('EXACT PASS: quadratic row separator; negative target:',target)
    print('All20 multiplicative necessary inequalities pass, confirming their insufficiency here.')
    print('No positive matrix with any row count can realize these direction/marginal data.')


if __name__=='__main__':main()
