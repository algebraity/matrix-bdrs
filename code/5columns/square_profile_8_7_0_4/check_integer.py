#!/usr/bin/env python3
"""Exact all-integer SOS identity for the simpler alternate separator."""
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/5columns/square_profile_8_7_0_4'
spec=importlib.util.spec_from_file_location('literal_polynomials',Path(__file__).with_name('check.py'))
poly=importlib.util.module_from_spec(spec)
spec.loader.exec_module(poly)


def main():
    started=datetime.now(timezone.utc).isoformat();path=DEST/'integer_witness.json';raw=path.read_bytes();d=json.loads(raw)
    q=list(map(Q,d['q']));c=list(map(Q,d['c']));Z=d['Z'];Z=list(map(Q,Z));Y=d['separator']
    assert q==[256,128,1,16,1] and c==[Q(1,6)]*4+[Q(1,3)]
    assert Y==[7,184767,5,-19,6] and all(type(x) is int for x in Y)
    prev=[q[1],q[2],q[3],q[0],q[4]];prev2=[q[2],q[3],q[0],q[1],q[4]]
    z=[a*a/b for a,b in zip(prev,prev2)];assert Z==[16*x for x in z]
    unit=[tuple(int(i==j) for i in range(5)) for j in range(5)]
    L=[{unit[(j-k)%4 if j<4 else 4]:Z[j] for j in range(5)} for k in range(4)]
    P={}
    for k in range(4):
        product={(0,)*5:Q(1)}
        for h in range(4):
            if h!=k:product=poly.mul(product,L[h])
        P=poly.add(P,poly.mul(product,{unit[(j-k)%4 if j<4 else 4]:Y[j]*Z[j] for j in range(5)}))
    reconstructed={};monomial_part={}
    for term in d['monomial_orbits']:
        m=tuple(term['exponents']);weight=term['weight'];assert type(weight) is int and weight>0
        assert len(m)==5 and min(m)>=0 and sum(m)==4
        monomial_part=poly.add(monomial_part,{a:weight for a in poly.orbit(m)})
    assert len(d['monomial_orbits'])==20 and len(monomial_part)==70 and min(monomial_part.values())==92996
    reconstructed=monomial_part
    for term in d['squares']:
        beta=term['beta'];i,j=term['pair'];weight=term['weight']
        assert len(beta)==5 and min(beta)>=0 and sum(beta)==2 and 0<=i<j<5 and type(weight) is int and weight>0
        base={}
        for a,b,coefficient in ((i,i,1),(j,j,1),(i,j,-2)):
            m=list(beta);m[a]+=1;m[b]+=1;key=tuple(m);base[key]=base.get(key,0)+coefficient
        for _ in range(4):
            reconstructed=poly.add(reconstructed,base,weight);base={poly.rotated(m):v for m,v in base.items()}
    assert len(d['squares'])==7 and P==reconstructed
    target=[cj*zj/qj for cj,zj,qj in zip(c,z,q)];target=[x/sum(target) for x in target]
    dot=sum(y*p for y,p in zip(Y,target));assert dot==Q(d['target_dot'])==Q(-108097,202753)
    moving=sum(Y[j]*z[j]/q[j] for j in range(4));threshold=Q(Y[4])/(4*Y[4]-moving)
    assert threshold==Q(12288,181825) and Q(1,15)<threshold<Q(1,14)
    assert moving<0 and Y[4]>0
    out={'status':'PASS','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),
         'columns':5,'period':4,'arithmetic':'Unbounded exact integer/Fraction polynomial convolution; no solver or numerical imports',
         'separator':Y,'all70_coefficient_identity':True,'positive_monomial_orbits':20,'minimum_raw_residual_coefficient':92996,
         'positive_raw_square_terms':7,'target_dot':str(dot),'closed_marginal_threshold':str(threshold),
         'witness_sha256':hashlib.sha256(raw).hexdigest(),'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Separate simpler integer SOS certificate; positive actual-phase bridge analytic and specialized Lean pending'}
    print(json.dumps(out),flush=True)


if __name__=='__main__':main()
