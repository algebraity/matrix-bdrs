#!/usr/bin/env python3
"""Exact positive-pencil interpolation fixtures; not a periodic search."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def solve(A,b):
    n=len(b);M=[list(row)+[v] for row,v in zip(A,b)]
    for j in range(n):
        pivot=next(i for i in range(j,n) if M[i][j])
        M[j],M[pivot]=M[pivot],M[j]
        z=M[j][j];M[j]=[v/z for v in M[j]]
        for i in range(n):
            if i!=j:
                z=M[i][j];M[i]=[a-z*b for a,b in zip(M[i],M[j])]
    return [row[-1] for row in M]


def spd(A):
    M=[list(row) for row in A];n=len(M);pivots=[]
    assert all(M[i][j]==M[j][i] for i in range(n) for j in range(n))
    for j in range(n):
        p=M[j][j];assert p>0;pivots.append(p)
        for i in range(j+1,n):
            for l in range(j+1,n):M[i][l]-=M[i][j]*M[j][l]/p
    return pivots


def matvec(A,v):return [sum(a*b for a,b in zip(row,v)) for row in A]
def dot(a,b):return sum(x*y for x,y in zip(a,b))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc()
    poles=list(map(Q,[1,3,8,32,128,512]))
    raw=list(map(Q,[1,2,3,5,7,11]));mass=[v/sum(raw) for v in raw];R=Q(1)
    records=[];hermite_checks=0
    for m in [1,2,3,4]:
        knots=[Q(1,2),Q(2),Q(7),Q(19)][:m]
        q=[sum(c/(x+s) for c,s in zip(mass,poles)) for x in knots]
        d=[sum(c/(x+s)**2 for c,s in zip(mass,poles)) for x in knots]
        G0=[[d[i] if i==j else (q[i]-q[j])/(knots[j]-knots[i]) for j in range(m)] for i in range(m)]
        G1=[[q[i]-knots[i]*d[i] if i==j else (knots[i]*q[i]-knots[j]*q[j])/(knots[i]-knots[j]) for j in range(m)] for i in range(m)]
        B=[[R]+q]+[[q[i]]+G0[i] for i in range(m)]
        r=[R-x*z for x,z in zip(knots,q)];gr=solve(G1,r);M1=dot(r,gr)+1
        A=[[M1]+r]+[[r[i]]+G1[i] for i in range(m)]
        bp,ap=spd(B),spd(A);spd(G1)
        v=[R]+q;e0=[Q(1)]+[Q(0)]*m
        assert solve(B,v)==e0 and dot(v,solve(B,v))==R
        for i,x in enumerate(knots):
            pencil=[[a+x*b for a,b in zip(ar,br)] for ar,br in zip(A,B)]
            ei=[Q(j==i+1) for j in range(m+1)]
            assert matvec(pencil,ei)==v and solve(pencil,v)==ei
            assert dot(v,ei)==q[i] and dot(ei,matvec(B,ei))==d[i]
            for rho in [Q(1,5),Q(1),Q(7)]:
                for prev in [Q(1,3),Q(3),Q(21)]:
                    k=[1/s for s in poles]
                    w=[c*(1+a*prev)/(1+a*x)**2 for c,a in zip(mass,k)]
                    nex=rho*sum(w)/sum(a*z for a,z in zip(k,w))
                    alpha=nex-rho*prev+2*rho*x
                    beta=(prev-x)*(nex+rho*x)
                    assert alpha*q[i]+beta*d[i]==rho*R
                    hermite_checks+=1
        records.append({'knots':list(map(str,knots)),'pencil_size':m+1,
                        'B_positive_pivots':list(map(str,bp)),
                        'A_positive_pivots':list(map(str,ap)),
                        'M1':str(M1),'all_pencil_jets_and_mass_exact':True})
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/strict_hermite_stieltjes_realization/PROOF.md'
    out={'status':'PASS exact positive-pencil interpolation fixtures',
         'started_utc':start,'stopped_utc':utc(),'arithmetic':'Exact unbounded Fraction Gaussian/Schur elimination and matrix identities',
         'fixtures':len(records),'single_step_Hermite_checks':hermite_checks,'records':records,
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Finite algebra checks of strict Hermite-Stieltjes converse; no periodic witness, feasibility search or convergence claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'}))


if __name__=='__main__':main()
