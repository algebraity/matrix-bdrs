#!/usr/bin/env python3
"""Exact polynomial certificate and raw family-constant checks.

Universal convergence uses the written hybrid theorem and family proof;
these finite checks do not infer a universal theorem from sample matrices.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from math import comb
from pathlib import Path

def add(a,b):return [sum(v) for v in zip(a+[0]*max(0,len(b)-len(a)),b+[0]*max(0,len(a)-len(b)))]
def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out
def scale(k,a):return [k*x for x in a]
def shift(a,k):return [sum(a[i]*comb(i,j)*k**(i-j) for i in range(j,len(a))) for j in range(len(a))]

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();assert not args.out.exists()
    started=datetime.now(timezone.utc).isoformat()
    a=[1,1,0,0,-7,5]
    n=add(mul(a,[1,3,3]),scale(-12,mul([-1,1],mul([1,1],mul([1,1],[1,1])))))
    expected=[198813,366940,287210,123835,31821,4880,414,15]
    assert shift(n,4)==expected and min(expected)>0
    records=[]
    for L in map(Q,[4,5,8,16,100]):
        k=[[Q(1),Q(1),Q(1)],[L,Q(1),Q(1)],[Q(1),L,Q(1)]]
        rs=[[max(k[l][j]*k[i][h]/(k[i][j]*k[l][h]) for j in range(3) for h in range(3)) for i in range(3)] for l in range(3)]
        cs=[[max(k[i][h]*k[l][j]/(k[i][j]*k[l][h]) for i in range(3) for l in range(3)) for j in range(3)] for h in range(3)]
        assert rs==[[1,L,L],[L,1,L**2],[L,L**2,1]]
        assert cs==[[1,L**2,L],[L**2,1,L],[L,L,1]]
        r=[Q(1,3)]*3
        tr=sum(r[i]/sum(r[l]*rs[l][i] for l in range(3)) for i in range(3))
        assert tr==1/(2*L+1)+2/(L**2+L+1)
        D=(2*L+1)*(L**2+L+1)
        assert 1-tr==2*(L-1)*(L+1)**2/D
        chi=(L-1)/(L+1)
        t0=4*L**2*(L-2)/(L+1)
        for T in (t0,t0+1,2*t0):
            c=[1/(T+2),1/(T+2),T/(T+2)]
            tc=sum(c[j]/sum(c[h]*cs[h][j]**2 for h in range(3)) for j in range(3))
            assert tc==2/(1+L**4+T*L**2)+T/(T+2*L**2)
            bound=chi*(1-tc)
            assert bound<Q(1,3)
            if T==t0:
                A=(5*L-7)*L**4+L+1
                N=A*(3*L**2+3*L+1)-12*(L-1)*(L+1)**3
                assert (1-tr)*(1-tc)-Q(1,3)==N/(3*D*A)>0
                assert chi**2>Q(1,3)
                records.append({'L':str(L),'T_boundary':str(T),'theta_r':str(tr),'theta_c':str(tc),
                                'new_all_row_marginal_upper':str(bound),
                                'old_uniform':str(chi**2),'old_combined_uniform_rows':str((1-tr)*(1-tc))})
    proof=Path('proofs/3x3/hybrid_column_dominant_family/PROOF.md')
    result={'status':'PASS','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),
            'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
            'numerator_coefficients':n,'positive_coefficients_after_shift_by_four':expected,
            'sample_boundary_records':records,'raw_spread_cases':5,'marginal_cases':15,
            'arithmetic':'Exact unbounded integers and Fractions; complete polynomial identity',
            'solver':None,'solver_variables':0,'solver_assertions':0,
            'scope':'Polynomial positivity identity and finite raw spread/marginal examples; all-real family/global convergence is supplied by the complete written proof'}
    args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result),flush=True)

if __name__=='__main__':main()
