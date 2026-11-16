#!/usr/bin/env python3
"""Independent positive-cell/dot-product calibration of the fixed velocity-gap cases."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import json,hashlib

def main():
    start=datetime.now(timezone.utc).isoformat()
    supports=[(F(1),),(F(3),)*3,(F(1),F(2),F(4)),
        tuple(F(2)**e for e in (-28,-31,13,34,25)),tuple(F(2)**e for e in (20,-6,-24,-35,-17))]
    states=[(F(1),F(1)),(F(1,2),F(3,4)),(F(2)**-30,F(2)**30),
        (F(16384),F(2147483648)),(F(9,1879048192),F(96))]
    cases=cells=0
    for k in supports:
        mass=F(len(k)*(len(k)+1),2);c=tuple(F(j+1)/mass for j in range(len(k)))
        for rho in (F(1,16),F(1),F(8)):
            for x,y in states:
                U=(x+y)**2/(4*x*y);alpha=(x-y)**2/(x*y)
                assert U==1+alpha/4>=1
                z=x*x/y
                act=tuple(cj*(1+kj*y)/(1+kj*x)**2 for kj,cj in zip(k,c))
                dual=tuple(cj/(1+kj*z) for kj,cj in zip(k,c))
                for kj,A,D in zip(k,act,dual):
                    P=kj*x/(1+kj*x)
                    assert A-D==D*alpha*P*(1-P)
                    assert F(0)<=P*(1-P)<=F(1,4) and D<=A<=U*D
                    cells+=1
                weights=(k,(F(1),)*len(k));actual=[];reference=[]
                for ri,row in zip((rho,F(1)),weights):
                    da=sum(q*w for q,w in zip(act,row));dd=sum(q*w for q,w in zip(dual,row))
                    assert dd<=da<=U*dd
                    actual.append(ri/da);reference.append(ri/dd)
                    assert reference[-1]/U<=actual[-1]<=reference[-1]
                actualratio=actual[0]/actual[1];ref=reference[0]/reference[1]
                assert ref/U<=actualratio<=U*ref
                cases+=1
    assert (cases,cells)==(75,255)
    proof=Path('proofs/2xn/transposition_comparison/VELOCITY_GAP.md');out=Path('results/2xn/transposition_comparison/AGENT3_GAP_REPLAY.json');assert not out.exists()
    rec={'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'cases':cases,'cells':cells,'arithmetic':'Independent exact Fraction cell-difference and positive row dot-products','checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'scope':'Finite rational calibration only; universal log/cosh and convergence discussion require the separately read complete proof.','solver':None}
    out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
if __name__=='__main__':main()
