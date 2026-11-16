#!/usr/bin/env python3
"""Exact finite controls for the reciprocal lower harmonic envelope; no model/solver imports."""
from fractions import Fraction as Q
from pathlib import Path
from datetime import datetime,timezone
import json,hashlib

def main():
    start=datetime.now(timezone.utc).isoformat();a=Q(1,3)
    poles=(Q(1,4),Q(2),Q(9));weights=(Q(1,5),Q(3,10),Q(1,2))
    assert sum(weights)==1 and all(w>0 for w in weights)
    def M(j,x):return a+(1-a)*(1+poles[j])*x/(x+poles[j])
    def Md(j,x):return (1-a)*(1+poles[j])*poles[j]/(x+poles[j])**2
    def Tt(x):return sum(weights[j]*M(j,x) for j in range(3))
    def Ttd(x):return sum(weights[j]*Md(j,x) for j in range(3))
    def T(x):return 1/Tt(1/x)
    def Td(x):return Ttd(1/x)/(x*x*Tt(1/x)**2)
    def N(j,x):return 1/M(j,1/x)
    def Nd(j,x):return Md(j,1/x)/(x*x*M(j,1/x)**2)
    def step(U,Up,rho,x,y):
        d=U(x)-x*Up(x)+y*(Up(x)+rho)
        n=U(x)**2+rho*x*x*Up(x)+rho*y*(U(x)-x*Up(x))
        assert d>0 and n>0
        return n/d,d
    cases=[]
    for rho in (Q(1,4),Q(1),Q(3)):
        for x,y in ((Q(1,3),Q(2)),(Q(2),Q(1,3)),(Q(1),Q(5)),(Q(4),Q(4))):
            u,v=1/x,1/y;actual,_=step(T,Td,rho,x,y);dual,d=step(Tt,Ttd,1/rho,u,v)
            assert actual*dual==1
            theta=[];nf=[]
            for j in range(3):
                fm,dj=step(lambda z:M(j,z),lambda z:Md(j,z),1/rho,u,v)
                fn,_=step(lambda z:N(j,z),lambda z:Nd(j,z),rho,x,y)
                assert fm*fn==1
                theta.append(weights[j]*dj/d);nf.append(fn)
                t=poles[j]
                assert N(j,x)==(1+t*x)/(1+(1-a)*t+a*t*x)
                assert N(j,Q(1))==1
            assert sum(theta)==1 and min(theta)>0
            variance=sum(weights[j]*M(j,u)**2 for j in range(3))-Tt(u)**2
            reciprocal_mean=sum(theta[j]/nf[j] for j in range(3))
            assert 1/actual==reciprocal_mean-variance/d
            harmonic=1/reciprocal_mean
            assert actual>=harmonic>=min(nf)>0
            if x==1:assert variance==0 and actual==harmonic
            else:assert variance>0 and actual>harmonic
            cases.append({'rho':str(rho),'x':str(x),'y':str(y),'actual':str(actual),'harmonic':str(harmonic),'minimum_component':str(min(nf)),'variance':str(variance)})
    proof=Path('proofs/2xn/fixed_point_mobius_mixtures/RECIPROCAL_LOWER_ENVELOPE.md')
    out=Path('results/2xn/fixed_point_mobius_mixtures/RECIPROCAL_CHECK.json');assert not out.exists()
    rec={'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'arithmetic':'Exact unbounded Fraction controls; no project arithmetic or solver imports','cases':cases,'solver':None,'scope':'Finite algebra calibration of the complete reciprocal lower-envelope derivation; no convergence or original failure claim.'}
    out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps({k:rec[k] for k in ('status','started_utc','stopped_utc','checker_sha256','proof_sha256','scope')},indent=2))
if __name__=='__main__':main()
