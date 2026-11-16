#!/usr/bin/env python3
"""Exact singular/strict Gram-pair fixtures; not a periodic feasibility search."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import combinations
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def det(A):
    M=[list(row) for row in A];out=Q(1);n=len(M)
    for j in range(n):
        p=next((i for i in range(j,n) if M[i][j]),None)
        if p is None:return Q(0)
        if p!=j:M[p],M[j]=M[j],M[p];out=-out
        z=M[j][j];out*=z
        for i in range(j+1,n):
            z2=M[i][j]/z
            for l in range(j+1,n):M[i][l]-=z2*M[j][l]
    return out


def rank(A):
    M=[list(row) for row in A];r=0
    for j in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][j]),None)
        if p is None:continue
        M[p],M[r]=M[r],M[p];z=M[r][j]
        for i in range(r+1,len(M)):
            z2=M[i][j]/z
            for l in range(j,len(M[0])):M[i][l]-=z2*M[r][l]
        r+=1
        if r==len(M):break
    return r


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc();records=[];minor_checks=0
    supports=[[Q(3)],[Q(1,3),Q(7)],[Q(1,3),Q(1,3),Q(7)],
              [Q(1,4),Q(2),Q(16)],[Q(1,8),Q(1),Q(4),Q(32),Q(128)]]
    for poles in supports:
        raw=[Q(j+1) for j in range(len(poles))];c=[v/sum(raw) for v in raw];R=Q(1)
        eta,upper=min(poles),max(poles)
        for m in [1,2,3,4]:
            x=[Q(1,2),Q(2),Q(5),Q(17)][:m]
            q=[sum(w/(s+t) for s,w in zip(poles,c)) for t in x]
            d=[sum(w/(s+t)**2 for s,w in zip(poles,c)) for t in x]
            G0=[[d[i] if i==j else (q[i]-q[j])/(x[j]-x[i]) for j in range(m)] for i in range(m)]
            G1=[[q[i]-x[i]*d[i] if i==j else (x[i]*q[i]-x[j]*q[j])/(x[i]-x[j]) for j in range(m)] for i in range(m)]
            r=[R-t*z for t,z in zip(x,q)];h=sum(w*s for w,s in zip(c,poles))
            B=[[R]+q]+[[q[i]]+G0[i] for i in range(m)]
            A=[[h]+r]+[[r[i]]+G1[i] for i in range(m)]
            features=[[Q(1)]+[1/(s+t) for t in x] for s in poles]
            assert all(B[i][j]==sum(w*f[i]*f[j] for w,f in zip(c,features)) for i in range(m+1) for j in range(m+1))
            assert all(A[i][j]==sum(w*s*f[i]*f[j] for w,s,f in zip(c,poles,features)) for i in range(m+1) for j in range(m+1))
            lo=[[a-eta*b for a,b in zip(ar,br)] for ar,br in zip(A,B)]
            hi=[[upper*b-a for a,b in zip(ar,br)] for ar,br in zip(A,B)]
            for C in [B,lo,hi]:
                for size in range(1,m+2):
                    for inds in combinations(range(m+1),size):
                        assert det([[C[i][j] for j in inds] for i in inds])>=0
                        minor_checks+=1
            assert rank(A)==rank(B)==min(m+1,len(set(poles)))
            v=[R]+q
            for i,t in enumerate(x):
                assert [A[j][i+1]+t*B[j][i+1] for j in range(m+1)]==v
            records.append({'distinct_poles':len(set(poles)),'knots':m,
                            'B_rank':rank(B),'B_dimension':m+1,
                            'eta':str(eta),'upper':str(upper),'singular':rank(B)<m+1,
                            'exact_Gram_comparisons_and_Hermite_columns':True})
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/semidefinite_hermite_stieltjes_realization/PROOF.md'
    out={'status':'PASS exact strict/singular Gram-pair fixtures',
         'started_utc':start,'stopped_utc':utc(),'fixtures':len(records),
         'principal_minor_checks':minor_checks,'records':records,
         'arithmetic':'Exact unbounded Fraction Gram identities/ranks/principal minors; no solver or floating point',
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Finite calibration of complete bounded-pole Hermite realization equivalence; noncyclic fixtures, no actual periodic witness or global convergence claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'}))


if __name__=='__main__':main()
