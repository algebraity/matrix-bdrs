#!/usr/bin/env python3
"""Independent625-choice expansion of the frozen weighted-square witness."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import product
import hashlib,json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/5columns/square_profile_8_7_0_4'


def utc():return datetime.now(timezone.utc).isoformat()


def shift(m,k):
    return tuple(m[(j+k)%4] for j in range(4))+(m[4],)


def put(poly,m,v):
    poly[m]=poly.get(m,Q(0))+v


def main():
    started=utc();path=DEST/'witness.json';data=json.loads(path.read_text())
    q,c,Z,y=[list(map(Q,data[k])) for k in ['q','c','Z','separator']]
    assert q==[256,128,1,16,1] and c==[Q(1,6)]*4+[Q(1,3)]
    z=[q[(j+1)%4]**2/q[(j+2)%4] for j in range(4)]+[q[4]]
    assert z==[16384,Q(1,16),1,512,1] and Z==[16*a for a in z]
    P={}
    for choices in product(range(5),repeat=4):
        mono=[0]*5;den=Q(1);value=Q(0)
        for phase,col in enumerate(choices):
            mono[(col-phase)%4 if col<4 else 4]+=1
            den*=Z[col];value+=y[col]
        put(P,tuple(mono),den*value)
    rhs={}
    for term in data['monomial_orbits']:
        m=tuple(term['exponents']);w=Q(term['weight']);assert w>0
        for key in {shift(m,k) for k in range(4)}:put(rhs,key,w)
    for term in data['weighted_squares']:
        beta=list(term['beta']);i,j=term['pair'];w=Q(term['weight'])/Q(term['positive_divisor']);assert w>0
        for k in range(4):
            for h,l,factor in [(i,i,1),(j,j,1),(i,j,-2)]:
                m=beta[:];m[h]+=1;m[l]+=1;put(rhs,shift(tuple(m),k),factor*w)
    monos=[m for m in product(range(5),repeat=5) if sum(m)==4]
    assert len(monos)==70
    assert all(P.get(m,0)==rhs.get(m,0) for m in monos)
    assert all(P.get(m,0)==P.get(shift(m,1),0) for m in monos)
    S=sum(z[j]/q[j] for j in range(4));assert S==Q(198657,2048)
    p=[Q(131072,202753),Q(1,202753),Q(2048,202753),Q(65536,202753),Q(4096,202753)]
    assert p==list(map(Q,data['target'])) and sum(y[j]*p[j] for j in range(5))==-1
    Y=y[4];M=sum(y[j]*z[j]/q[j] for j in range(4));assert Y>0 and M+2*Y==-(S+2)
    threshold=Y/(4*Y-M)
    assert 0<threshold<Q(1,23)<Q(1,6) and Q(1,24)<threshold
    assert Q(1,23)*M+(1-Q(4,23))*Y<0
    assert M<0 and sum(y[j]*(z[j]/q[j])/S for j in range(4))==M/S<0
    # Restricting a proven nonnegative identity to f=0 retains three positive monomial orbits.
    pure=[term for term in data['monomial_orbits'] if term['exponents'][4]==0]
    assert len(pure)==3 and all(Q(term['weight'])>0 for term in pure)
    out={'status':'PASS: independent625-choice exact coefficient and target reconstruction',
         'started_utc':started,'stopped_utc':utc(),'arithmetic':'Unbounded Fraction; no production import, solver or interval',
         'coefficient_identities':70,'monomial_orbits':9,'weighted_squares':7,
         'negative_coefficients':sum(P.get(m,0)<0 for m in monos),
         'target_dot':'-1','fixed_separator_positive':True,
         'canonical_and_uniform5_marginal_strip':True,'fresh_uniform4_target_negative':True,
         'strict_marginal_threshold':str(threshold),'larger_strip_a_at_least_1_over_23':True,
         'pure_four_positive_orbits':3,
         'witness_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),
         'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Finite positive-polynomial certificate audit; actual phase-mixture theorem is analytic, specialized Lean pending'}
    (DEST/'AGENT2_INDEPENDENT_REPLAY.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out))


if __name__=='__main__':main()
