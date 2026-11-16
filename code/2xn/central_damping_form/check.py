"""Exact rational controls for the two-row central damping reformulation."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    assert not args.output.exists()
    start=now()
    fixtures=[
        ([F(3)]*3,[F(1),F(2),F(3)]),
        ([F(1,19),F(19)],[F(1,2)]*2),
        ([F(9,11),F(11,9)],[F(1,2)]*2),
        ([F(1,4),F(1),F(4)],[F(2,7),F(3,7),F(2,7)]),
        ([F(2)**a for a in [-28,-31,13,34,25]],[F(i,4195377) for i in [16,4194304,1,1024,32]]),
        ([F(2)**a for a in [27,22,18,53,-2]],[F(i,68736352257) for i in [1,2**16,2**36,2**24,2**15]]),
    ]
    states=[F(2)**-20,F(1,7),F(1),F(5),F(2)**20]
    moments=transitions=couplings=0
    for k,c in fixtures:
        m,M=min(k),max(k)
        for x in states:
            w=[cc/(1+kk*x)**2 for kk,cc in zip(k,c)]
            A,B,C=[sum(ww*kk**p for ww,kk in zip(w,k)) for p in range(3)]
            At,Bt,Ct=[-2*x*sum(cc*kk**(p+1)/(1+kk*x)**3 for kk,cc in zip(k,c)) for p in range(3)]
            assert A+2*x*B+x*x*C==sum(c)
            assert At+x*Bt==-2*x*B and Bt+x*Ct==-2*x*C
            gamma2=B*B/(A*C)
            assert 0<4*m*M/(m+M)**2<=gamma2<=1
            assert (gamma2==1)==(m==M)
            p=[kk*x/(1+kk*x) for kk in k]
            rp=sum(ww*kk*kk*pp for ww,kk,pp in zip(w,k,p))/C-sum(ww*pp for ww,pp in zip(w,p))/A
            assert rp==(At/A-Ct/C)/2 and 0<=rp<1
            pairs=sum(w[i]*w[j]*(k[j]**2-k[i]**2)*(p[j]-p[i]) for i in range(len(k)) for j in range(i+1,len(k)))
            assert rp==pairs/(A*C)
            assert (rp>0)==(m<M)
            fp=1-rp
            glog=Bt/B-At/(2*A)-Ct/(2*C)
            assert (2*x*A*C+B*(A+x*x*C))*fp-B*(x*x*C-A)*glog==B*(A+x*x*C+2*x*B)
            # Differentiation of W*sinh(f)=(x^2 C-A)/2 gives x B.
            assert (2*x*x*C+x*x*Ct-At)/2==x*B
            couplings+=1
            moments+=1
            for rho in [F(1,512),F(1),F(8)]:
                for y in [F(2)**-26,F(1),F(9)]:
                    z=rho*(A+y*B)/(B+y*C)
                    assert z>0
                    assert C*y*z+B*z-rho*B*y-rho*A==0
                    # Rational form of e^(2M)+2 gamma e^M sinh(V)-1=0.
                    assert (C*y*z+B*(z-rho*y))/(rho*A)==1
                    b=y*(A*C-B*B)/((A+y*B)*(B+y*C))
                    assert 0<=b<1
                    # b <= (1-gamma)/(1+gamma), cleared without square roots.
                    assert (1-b)**2>=gamma2*(1+b)**2
                    transitions+=1
    # d'(v)^2 lies between gamma^2 and one; use rational sinh(v)^2 controls.
    derivative_controls=0
    for gamma in [F(1,1000),F(1,19),F(1,2),F(1)]:
        for sh in [F(0),F(1,10),F(1),F(7),F(1000)]:
            derivative2=gamma**2*(1+sh**2)/(1+gamma**2*sh**2)
            assert gamma**2<=derivative2<=1
            derivative_controls+=1
    # The kinetic identity is polynomial and independent of the force formula.
    kinetic_controls=0
    for t,u,s in [(F(2),F(3),F(5)),(F(-1,3),F(7,5),F(-2)),(F(0),F(0),F(0))]:
        for force in [F(-3),F(0),F(7,3)]:
            w=(s-u)/2
            damping=-(s-2*t+u)/2-force
            assert ((s-t)**2-(t-u)**2)/2==-force*(s-u)-2*damping*w
            kinetic_controls+=1
    root=Path(__file__).resolve().parents[3]
    files=['proofs/2xn/central_damping_form/PROOF.md','code/2xn/central_damping_form/check.py']
    out={'status':'PASS exact central damping finite controls','started_utc':start,'stopped_utc':now(),
         'arithmetic':'Exact unbounded Fraction moment/covariance/polynomial arithmetic; no transcendental quadrature',
         'moment_and_force_controls':moments,'physical_coupling_controls':couplings,
         'actual_transition_quadratic_controls':transitions,'squared_damping_derivative_controls':derivative_controls,
         'kinetic_polynomial_controls':kinetic_controls,
         'source_hashes':{p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Exact reformulation, restoring sign, damping work and cyclic identity only. No Lyapunov inequality, orbit, all-period exclusion or global convergence result.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':
    main()
