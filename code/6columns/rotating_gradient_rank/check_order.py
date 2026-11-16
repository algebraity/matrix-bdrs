#!/usr/bin/env python3
"""Exact strict and equality-boundary controls for opposite-order obstruction."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import permutations
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
OUT=ROOT/'results/6columns/rotating_gradient_rank'
def utc():return datetime.now(timezone.utc).isoformat()
def determinant(C):
    result=0
    for p in permutations(range(6)):
        sign=(-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))
        term=sign
        for i in range(6):term*=C[i][p[i]]
        result+=term
    return result

def main():
    start=utc();controls=[]
    for hh in [[8,3,4,5,5,3],[2,1,1,1,1,1]]:
        h=list(map(Q,hh));q=[1/v for v in h]
        A,B,C=h[0]-h[3],h[4]-h[1],h[2]-h[5]
        assert min(A,B,C)>=0 and max(A,B,C)>0
        delta=[h[j]-h[(j+3)%6] for j in range(6)]
        assert all(delta[j]*delta[(j+2)%6]>=0 and delta[j]*delta[(j+1)%6]<=0 for j in range(6))
        Z=[h[(j+2)%6]/h[(j+1)%6]**2 for j in range(6)]
        terms=[]
        for j in range(6):
            v,u,w=h[(j+1)%6],h[(j+4)%6],h[(j+5)%6]
            diff=delta[(j+2)%6]/v**2-w*delta[(j+1)%6]*(v+u)/(v**2*u**2)
            assert diff==Z[j]-Z[(j+3)%6]
            assert delta[j]*diff>=0;terms.append(delta[j]*diff)
        c=list(map(Q,[1,2,3,1,2,3]));lam,mu=Q(2),Q(3)
        g=[c[j]*h[j]/lam for j in range(6)]
        g3=[c[j]*h[(j+3)%6]/mu for j in range(6)]
        dot=sum((g[j]-g3[j])*(Z[j]-Z[(j+3)%6]) for j in range(6))
        assert dot==sum(c[j]*(1/lam+1/mu)*terms[j] for j in range(3))>=0
        assert any(g[j]!=g3[j] for j in range(6))
        circ=[[hh[(j-k)%6] for k in range(6)] for j in range(6)]
        det=determinant(circ);assert det!=0
        assert all(h!=h[-k:]+h[:-k] for k in range(1,6))
        E,F,T=2*A-B-C,C-B,A+B+C
        controls.append({'h':hh,'contrasts':list(map(str,[A,B,C])),'circulant_determinant':det,
                         'primitive_nonzero':E*E+3*F*F>0,'weighted_pairing':str(dot),
                         'zero_pairing_boundary':dot==0,'gradients_distinct':True,
                         'quantitative_condition_detects':E*E+3*F*F<=T*T})
    assert controls[0]['circulant_determinant']==15624 and controls[1]['circulant_determinant']==7
    assert not controls[0]['zero_pairing_boundary'] and controls[1]['zero_pairing_boundary']
    d={'status':'PASS: exact opposite-order and zero-pairing boundary controls',
       'started_utc':start,'stopped_utc':utc(),'columns':6,'period':6,
       'arithmetic':'Exact Fraction identities; full720-term integer determinants, no solver',
       'controls':controls,'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
       'scope':'Analytic necessary rotating-profile condition, not a matrix counterexample or unrestricted-cycle constraint'}
    (OUT/'ORDER_EXACT_CHECK.json').write_text(json.dumps(d,indent=2)+'\n');print(json.dumps(d))
if __name__=='__main__':main()
