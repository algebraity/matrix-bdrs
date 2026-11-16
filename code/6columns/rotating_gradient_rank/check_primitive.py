#!/usr/bin/env python3
"""Exact primitive-component obstruction identities; no solver or search."""
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/6columns/rotating_gradient_rank'

def utc():return datetime.now(timezone.utc).isoformat()
def rank(rows):
    a=[list(map(Q,row)) for row in rows];p=0
    for c in range(len(a[0])):
        i=next((i for i in range(p,len(a)) if a[i][c]),None)
        if i is None:continue
        a[i],a[p]=a[p],a[i];v=a[p][c];a[p]=[x/v for x in a[p]]
        for j in range(len(a)):
            if j!=p:
                b=a[j][c];a[j]=[x-b*y for x,y in zip(a[j],a[p])]
        p+=1
    return p

def main():
    start=utc();h=list(map(Q,[7,2,4,5,4,2]));q=[1/v for v in h]
    assert all(h!=h[-k:]+h[:-k] for k in range(1,6))
    assert h[0]-h[3]==h[4]-h[1]==h[2]-h[5]==2
    E=2*h[0]+h[1]-h[2]-2*h[3]-h[4]+h[5]
    F=h[1]+h[2]-h[4]-h[5];assert E==F==0
    z=[h[(j+2)%6]/h[(j+1)%6]**2 for j in range(6)]
    pairing=Q(0)
    for j in range(6):
        eps=(-1)**j*Q(2);v=h[(j+4)%6];w=h[(j+5)%6];a=h[(j+1)%6]
        assert a==v-eps and min(v,w,a)>0
        assert z[j]-z[(j+3)%6]==eps*(v*v+w*(v+a))/(v*v*a*a)
        value=(h[j]-h[(j+3)%6])*(z[j]-z[(j+3)%6])
        assert value==eps*eps*(v*v+w*(v+a))/(v*v*a*a)>0
        pairing+=value
    C=[[h[(j-k)%6] for k in range(6)] for j in range(6)];assert rank(C)==4
    out={'status':'PASS: exact primitive-component obstruction example',
         'started_utc':start,'stopped_utc':utc(),'columns':6,'period':6,
         'arithmetic':'Unbounded exact Fraction and rational elimination',
         'h':list(map(str,h)),'q':list(map(str,q)),'reciprocal_circulant_rank':4,
         'equal_opposite_parity_contrasts':'2','primitive_linear_components':['0','0'],
         'strict_antimonotone_pairing_contradiction':str(pairing),
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Analytic necessary-profile exclusion at uniform c; no actual periodic positive kernel or general period6 exclusion'}
    (DEST/'PRIMITIVE_EXACT_CHECK.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out))
if __name__=='__main__':main()
