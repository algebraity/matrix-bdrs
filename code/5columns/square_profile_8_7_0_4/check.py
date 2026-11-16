#!/usr/bin/env python3
"""Independent exact convolution/SOS replay of the new literal profile.

No search, catalogue, solver or numerical package is imported.
"""
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/5columns/square_profile_8_7_0_4'


def add(a,b,scale=1):
    out=a.copy()
    for m,c in b.items():out[m]=out.get(m,Q(0))+scale*c
    return {m:c for m,c in out.items() if c}


def mul(a,b):
    out={}
    for m,c in a.items():
        for n,d in b.items():
            key=tuple(x+y for x,y in zip(m,n));out[key]=out.get(key,Q(0))+c*d
    return {m:c for m,c in out.items() if c}


def rotated(m):return m[1:4]+m[:1]+m[4:]


def orbit(m):
    out={m};current=rotated(m)
    while current!=m:out.add(current);current=rotated(current)
    return out


def main():
    started=datetime.now(timezone.utc).isoformat();p=DEST/'witness.json';raw=p.read_bytes();d=json.loads(raw)
    q,c,Z,y=[list(map(Q,d[k])) for k in ('q','c','Z','separator')]
    assert q==[256,128,1,16,1] and c==[Q(1,6)]*4+[Q(1,3)] and min(Z)>0
    previous=[q[1],q[2],q[3],q[0],q[4]];previous2=[q[2],q[3],q[0],q[1],q[4]]
    z=[a*a/b for a,b in zip(previous,previous2)];scale=Q(d['positive_input_scale']);assert scale>0
    assert Z==[scale*v for v in z]
    r=[cj*zj/qj for cj,zj,qj in zip(c,z,q)];target=[v/sum(r) for v in r]
    assert target==list(map(Q,d['target']))
    unit=[tuple(int(i==j) for i in range(5)) for j in range(5)]
    L=[{unit[(j-phase)%4 if j<4 else 4]:Z[j] for j in range(5)} for phase in range(4)]
    polynomial={}
    for phase in range(4):
        others={(0,)*5:Q(1)}
        for h in range(4):
            if h!=phase:others=mul(others,L[h])
        weighted={unit[(j-phase)%4 if j<4 else 4]:y[j]*Z[j] for j in range(5)}
        polynomial=add(polynomial,mul(weighted,others))
    rhs={};monomial_count=0
    for term in d['monomial_orbits']:
        m=tuple(term['exponents']);weight=Q(term['weight']);assert len(m)==5 and min(m)>=0 and sum(m)==4 and weight>0
        rhs=add(rhs,{key:Q(1) for key in orbit(m)},weight);monomial_count+=1
    for term in d['weighted_squares']:
        beta=term['beta'];i,j=term['pair'];divisor=Q(term['positive_divisor']);weight=Q(term['weight'])
        assert len(beta)==5 and min(beta)>=0 and sum(beta)==2 and 0<=i<j<5 and divisor>0 and weight>0
        base={}
        for a,b,coefficient in ((i,i,1),(j,j,1),(i,j,-2)):
            m=list(beta);m[a]+=1;m[b]+=1;key=tuple(m)
            base[key]=base.get(key,Q(0))+coefficient
        for _ in range(4):
            rhs=add(rhs,base,weight/divisor);base={rotated(m):v for m,v in base.items()}
    assert polynomial==rhs
    assert all(sum(m)==4 for m in polynomial)
    dot=sum(a*b for a,b in zip(y,target));assert dot==Q(d['target_dot'])==-1
    assert y[4]>0
    M=sum(y[j]*z[j]/q[j] for j in range(4));assert M+2*y[4]<0 and M-4*y[4]<0
    # Fresh uniform-four-column target, using only its positive four-column problem.
    raw4=[z[j]/q[j] for j in range(4)];target4=[v/sum(raw4) for v in raw4]
    assert sum(y[j]*target4[j] for j in range(4))<0
    out={'status':'PASS','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),
         'columns':5,'period':4,'q':list(map(str,q)),'arithmetic':'Exact unbounded Fraction sparse convolution and squared-difference expansion',
         'monomial_orbit_terms':monomial_count,'weighted_square_terms':len(d['weighted_squares']),
         'all70_coefficient_identity':True,'target_dot':str(dot),'positive_fixed_separator_coordinate':True,
         'marginal_strip_sufficient_signs':True,'fresh_four_column_target_negative':True,
         'witness_sha256':hashlib.sha256(raw).hexdigest(),'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Exact literal positive-polynomial certificate; actual phase bridge analytic, specialized Lean binding pending'}
    print(json.dumps(out),flush=True)


if __name__=='__main__':main()
