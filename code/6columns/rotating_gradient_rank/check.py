#!/usr/bin/env python3
"""Finite rational examples for the rotating-gradient rank theorem; no solver."""
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/6columns/rotating_gradient_rank'

def utc():return datetime.now(timezone.utc).isoformat()
def rotate(v,k=1):return v[-k:]+v[:-k] if k else v[:]
def rank(A):
    a=[list(map(Q,row)) for row in A];pivot=0
    for col in range(len(a[0])):
        i=next((i for i in range(pivot,len(a)) if a[i][col]),None)
        if i is None:continue
        a[i],a[pivot]=a[pivot],a[i];v=a[pivot][col];a[pivot]=[x/v for x in a[pivot]]
        for j in range(len(a)):
            if j!=pivot:
                scale=a[j][col];a[j]=[x-scale*y for x,y in zip(a[j],a[pivot])]
        pivot+=1
    return pivot

def circ(h):return [[rotate(h,k)[j] for k in range(6)] for j in range(6)]
def main():
    start=utc();u=list(map(Q,[2,1,-1,-2,-1,1]));v=list(map(Q,[0,1,1,0,-1,-1]))
    assert rotate(u)==[a/2+3*b/2 for a,b in zip(u,v)]
    assert rotate(v)==[-a/2+b/2 for a,b in zip(u,v)]
    assert sum(u)==sum(v)==0 and rank([u,v])==2
    h=list(map(Q,[5,4,2,1,2,4]));assert h==[3+a for a in u] and min(h)>0
    assert all(rotate(h,k)!=h for k in range(1,6)) and rank(circ(h))==3
    q=[1/a for a in h];assert all(rotate(q,k)!=q for k in range(1,6))
    full=list(map(Q,[2,1,1,1,1,1]));assert rank(circ(full))==6
    assert circ(full)==[[Q(i==j)+1 for j in range(6)] for i in range(6)]
    period2=list(map(Q,[1,2,1,2,1,2]));assert rank(circ(period2))==2
    assert rank(circ([Q(1)]*6))==1
    data={'status':'PASS: exact rotation/rank examples','started_utc':start,'stopped_utc':utc(),
          'columns':6,'period':6,'arithmetic':'Exact Fraction Gaussian elimination, no numerical tolerance',
          'rank_three_h':list(map(str,h)),'rank_three_q':list(map(str,q)),
          'rank_three_example_rank':3,'full_rank_h':list(map(str,full)),'full_rank_example_rank':6,
          'period_two_example_rank':2,'constant_example_rank':1,
          'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
          'scope':'Finite examples for analytic necessary rank theorem; no positive periodic kernel existence claim'}
    (DEST/'exact_check.json').write_text(json.dumps(data,indent=2)+'\n');print(json.dumps(data))

if __name__=='__main__':main()
