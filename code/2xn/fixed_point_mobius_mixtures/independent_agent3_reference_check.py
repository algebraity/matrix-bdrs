#!/usr/bin/env python3
"""Independent exact original-step/domain calibration, without production imports or root solving."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import json,hashlib

def main():
    start=datetime.now(timezone.utc).isoformat();k=(F(1),F(100),F(10**8))
    c=(1-F(1,100)-F(1,10**12),F(1,100),F(1,10**12));assert min(c)>0 and sum(c)==1
    target=sum(cj*kj/(1+kj) for cj,kj in zip(c,k));rho=target/(1-target)
    low=rho/sum(cj*kj for cj,kj in zip(c,k));high=rho*sum(cj/kj for cj,kj in zip(c,k))
    pole=(high-1)/(1-low);assert 0<low<1<high and pole>0
    x,y=2*rho/(10**8),rho/2
    assert rho/(10**8)<x<rho and rho/(10**8)<y<rho
    cx=tuple(cj/(1+kj*x) for cj,kj in zip(c,k));cy=tuple(cj/(1+kj*y) for cj,kj in zip(c,k))
    X=(tuple(x*kj*q for kj,q in zip(k,cx)),cx);v=tuple(q/qprev for q,qprev in zip(cx,cy))
    r=(target,1-target);u=tuple(r[i]/sum(X[i][j]*v[j] for j in range(3)) for i in range(2))
    z=x*u[0]/u[1]
    assert min(v)>0 and min(t for row in X for t in row)>0 and all(X[0][j]+X[1][j]==c[j] for j in range(3))
    def P(q):return q*q-(rho*pole+high)*q+rho*low*pole
    assert 0<z<rho*pole and P(z)>0>P(rho*pole)
    assert P(low)==low*(low-high)<0 and z<low
    proof=Path('proofs/2xn/fixed_point_mobius_mixtures/REFERENCE_DOMAIN_CAUTION.md')
    out=Path('results/2xn/fixed_point_mobius_mixtures/AGENT3_DOMAIN_REPLAY.json');assert not out.exists()
    rec={'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'arithmetic':'Exact Fraction original row update and quadratic signs; no numerical roots','checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'P_next_numerator':str(P(z).numerator),'P_inner_numerator':str(P(rho*pole).numerator),'rho_m_minus_next_numerator':str((rho*pole-z).numerator),'scope':'Fixed admissible original update lies outside these particular reference domains; no failure of eventual entry/global convergence.','solver':None}
    out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps({q:rec[q] for q in ('status','started_utc','stopped_utc','checker_sha256','proof_sha256','scope')},indent=2))
if __name__=='__main__':main()
