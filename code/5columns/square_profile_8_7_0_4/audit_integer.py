#!/usr/bin/env python3
"""No-import raw625-term replay of the separate all-integer certificate."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import product
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/5columns/square_profile_8_7_0_4'

def utc():return datetime.now(timezone.utc).isoformat()
def add(p,m,c):p[m]=p.get(m,0)+c
def rot(m,k):return tuple(m[(j+k)%4] for j in range(4))+(m[4],)

def main():
    start=utc();p=DEST/'integer_witness.json';d=json.loads(p.read_text())
    Z=d['Z'];Z=list(map(int,Z));Y=d['separator']
    assert Z==[262144,1,16,8192,16] and Y==[7,184767,5,-19,6]
    assert d['q']==['256','128','1','16','1']
    assert list(map(Q,d['c']))==[Q(1,6)]*4+[Q(1,3)]
    P={}
    for choice in product(range(5),repeat=4):
        m=[0]*5;value=1;weighted=0
        for k,j in enumerate(choice):
            m[(j-k)%4 if j<4 else 4]+=1;value*=Z[j];weighted+=Y[j]
        add(P,tuple(m),value*weighted)
    remainder={};orbits=set()
    for term in d['monomial_orbits']:
        m=tuple(term['exponents']);w=term['weight']
        assert type(w) is int and w>0
        orb={rot(m,k) for k in range(4)}
        assert not (orb&orbits);orbits|=orb
        for e in orb:add(remainder,e,w)
    assert len(d['monomial_orbits'])==20 and len(remainder)==70
    assert min(remainder.values())==92996
    square={}
    for term in d['squares']:
        b=term['beta'];i,j=term['pair'];w=term['weight']
        assert type(w) is int and w>0 and sum(b)==2 and min(b)>=0 and 0<=i<j<5
        for k in range(4):
            for h,l,factor in [(i,i,1),(j,j,1),(i,j,-2)]:
                m=b[:];m[h]+=1;m[l]+=1;add(square,rot(tuple(m),k),w*factor)
    assert len(d['squares'])==7
    assert all(P.get(m,0)==remainder[m]+square.get(m,0) for m in orbits)
    assert set(P)<=orbits and set(square)<=orbits
    target=[Q(x,202753) for x in [131072,1,2048,65536,4096]]
    assert sum(Y[j]*target[j] for j in range(5))==Q(-108097,202753)==Q(d['target_dot'])
    moving=Q(-132673,2048);assert moving==Y[0]*64+Q(Y[1],2048)+Y[2]-Y[3]*(-32)
    threshold=Q(6)/(24-moving)
    assert threshold==Q(12288,181825) and Q(1,15)<threshold<Q(1,14)
    assert moving/Q(198657,2048)==Q(-132673,198657)<0
    out={'status':'PASS: independent raw625 all-integer polynomial reconstruction',
         'started_utc':start,'stopped_utc':utc(),'arithmetic':'Unbounded integer polynomial arithmetic and exact Fraction targets',
         'coefficient_identities':70,'strict_positive_monomial_orbits':20,'strict_positive_raw_squares':7,
         'minimum_raw_residual_coefficient':92996,'target_dot':'-108097/202753',
         'closed_marginal_threshold':'12288/181825','fresh_uniform4_target':'-132673/198657',
         'witness_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),
         'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Separate all-integer finite identity; analytic actual-profile bridge applies, literal Lean pending'}
    (DEST/'AGENT2_INTEGER_REPLAY.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out))

if __name__=='__main__':main()
