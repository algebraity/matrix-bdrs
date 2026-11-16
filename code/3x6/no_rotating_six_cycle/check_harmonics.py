#!/usr/bin/env python3
"""Complete finite harmonic identities for the analytic three-row obstruction."""
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
OUT=ROOT/'results/3x6/no_rotating_six_cycle'
def utc():return datetime.now(timezone.utc).isoformat()
def add(p,q,k=1):
    r=p.copy()
    for e,c in q.items():r[e]=r.get(e,Q(0))+k*c
    return {e:c for e,c in r.items() if c}
def mul(p,q):
    r={}
    for e,c in p.items():
        for f,d in q.items():
            g=tuple(a+b for a,b in zip(e,f));r[g]=r.get(g,Q(0))+c*d
    return {e:c for e,c in r.items() if c}
def main():
    start=utc();one=[Q(1)]*6
    u=list(map(Q,[2,1,-1,-2,-1,1]));v=list(map(Q,[0,1,1,0,-1,-1]))
    u2=list(map(Q,[2,-1,-1,2,-1,-1]));v2=list(map(Q,[0,1,-1,0,1,-1]))
    basis=[one,u,v,u2,v2];norms=[6,12,4,12,4]
    assert [[sum(a*b for a,b in zip(x,y)) for y in basis] for x in basis]==[[Q(norms[i] if i==j else 0) for j in range(5)] for i in range(5)]
    assert [a*a for a in u]==[2+b for b in u2]
    assert [a*a for a in v]==[(2-b)/3 for b in u2]
    assert [a*b for a,b in zip(u,v)]==v2
    assert all(u[(j+2)%6]-u[(j+1)%6]+u[j]==0 and v[(j+2)%6]-v[(j+1)%6]+v[j]==0 for j in range(6))
    unit=[{tuple(int(k==j) for k in range(6)):Q(1)} for j in range(6)]
    f=[add(add(unit[0],unit[1],u[j]),unit[2],v[j]) for j in range(6)]
    g=[add(add(unit[3],unit[4],u[j]),unit[5],v[j]) for j in range(6)]
    mode2a={};mode2b={}
    for j in range(6):
        prod=mul(f[j],g[j]);mode2a=add(mode2a,prod,u2[j]/12);mode2b=add(mode2b,prod,v2[j]/4)
    bd,ce=mul(unit[1],unit[4]),mul(unit[2],unit[5])
    be,cd=mul(unit[1],unit[5]),mul(unit[2],unit[4])
    assert mode2a==add(bd,ce,Q(-1,3)) and mode2b==add(be,cd)
    x=add({},bd,3);x=add(x,ce,-1);y=add(be,cd)
    lhs=add(mul(x,x),mul(y,y),3)
    right1=add(mul(unit[1],unit[1]),mul(unit[2],unit[2]),Q(1,3))
    right2=add(mul(unit[4],unit[4]),mul(unit[5],unit[5]),Q(1,3))
    assert lhs=={e:9*c for e,c in mul(right1,right2).items()}
    d={'status':'PASS: full finite Gram/product/projection polynomial identities',
       'started_utc':start,'stopped_utc':utc(),'shape':[3,6],'period':6,
       'arithmetic':'Exact Fraction/integer polynomial dictionaries; no solver or numerical sampling',
       'orthogonal_basis_squared_norms':norms,'gram_entries_checked':25,
       'two_second_harmonic_coefficient_identities':True,'sum_of_squares_product_identity':True,
       'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
       'scope':'Finite algebra supporting full analytic three-row rotating obstruction; no actual periodic example or global rank-three assertion'}
    (OUT/'exact_check.json').write_text(json.dumps(d,indent=2)+'\n');print(json.dumps(d))
if __name__=='__main__':main()
