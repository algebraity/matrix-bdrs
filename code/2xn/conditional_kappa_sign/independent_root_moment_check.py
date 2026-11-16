#!/usr/bin/env python3
"""Independent exact controls for the full finite Hankel derivative proof.

The universal inequalities are in the analytic proof. Symbolic identities
and raw finite conditionals are checked without logarithms or eigenvalues.
"""
from datetime import datetime, timezone
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import argparse, hashlib, json
import sympy as S


def det3(v):
    a,b,c,d,e=v
    return a*c*e+2*b*c*d-a*d*d-b*b*e-c*c*c


def grouped(k,c):
    out={}
    for t,a in zip(k,c):out[t]=out.get(t,F(0))+a
    return sorted(out),[out[t] for t in sorted(out)]


def moment(k,w,j):
    return sum((a*t**j for t,a in zip(k,w)),F(0))


def minors(m):
    return m[0]*m[2]-m[1]**2,m[1]*m[3]-m[2]**2


def minor_derivatives(m,d):
    return d[0]*m[2]+m[0]*d[2]-2*m[1]*d[1],d[1]*m[3]+m[1]*d[3]-2*m[2]*d[2]


def raw_kappas(k,c,x,y):
    def rows(z):
        a=[v/(1+t*z) for t,v in zip(k,c)]
        b=[v*t for v,t in zip(a,k)]
        return [v/sum(a) for v in a],[v/sum(b) for v in b]
    current,lag=rows(x),rows(y)
    return [sum(a*a/b for a,b in zip(p,q)) for p,q in zip(current,lag)]


def run():
    root=Path(__file__).resolve().parents[3]
    proofs=[root/'proofs/2xn/conditional_kappa_sign'/p for p in ('PROOF.md','ALL_CLASS_MONOTONICITY.md','DETERMINANT_DERIVATIVE.md')]
    sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
    pins={str(p.relative_to(root)):sha(p) for p in [Path(__file__).resolve(),*proofs]}
    started=datetime.now(timezone.utc).isoformat()
    n=S.symbols('n0:5');t,p=S.symbols('t p');a,b,c,d,e=n
    h0=a*c-b*b;h1=b*d-c*c;h2=c*e-d*d;g0=a*d-b*c;g1=b*e-c*d;H=det3(n)
    identities={
        'first minor identity':g1*h0-g0*h1-b*H,
        'second minor identity':h0*h2-h1*h1-c*H,
        'third minor identity':h2*g0-h1*g1-d*H,
    }
    m=[n[j]+t*n[j+1] for j in range(4)];dm=[-p*n[j+1] for j in range(4)]
    D0,D1=minors(m);Dp0,Dp1=minor_derivatives(m,dm)
    identities.update({
        'D0 moment substitution':D0-h0-t*g0-t*t*h1,
        'D1 moment substitution':D1-h1-t*g1-t*t*h2,
        'D0 actual product derivative':Dp0+p*(g0+2*t*h1),
        'D1 actual product derivative':Dp1+p*(g1+2*t*h2),
        'universal quotient numerator':Dp1*D0-D1*Dp0+p*H*(b+2*t*c+t*t*d),
    })
    for name,expr in identities.items():assert S.expand(expr)==0,name
    # An independent all-four-support determinant expansion control.
    ks=S.symbols('k0:4');ws=S.symbols('w0:4')
    moments=[sum(w*k**j for k,w in zip(ks,ws)) for j in range(5)]
    triple=sum(ws[i]*ws[j]*ws[l]*((ks[j]-ks[i])*(ks[l]-ks[i])*(ks[l]-ks[j]))**2 for i,j,l in combinations(range(4),3))
    assert S.expand(det3(moments)-triple)==0
    identities['four-support Gram triple expansion']=0
    fixtures=[([1],[7]),([F(1,3),F(1,3)],[2,9]),([F(1,4),7],[3,5]),([F(1,9),F(2,3),4],[2,7,5]),([1,5,25],[1,1,1]),([F(1,17),F(2,7),3,91],[2,5,7,11]),([F(1,50),F(1,5),2,19,137],[1,3,2,7,5]),([F(1,50),F(1,5),2,19,137,137],[1,3,2,7,2,3])]
    counts={'general_weight_derivatives':0,'zero_minors_guard':0,'gram_triple_expansions':0,'raw_physical_defect_identities':0,'physical_lag_derivatives':0,'physical_current_derivatives':0,'physical_R_derivatives':0,'endpoint_order_controls':0}
    for kr,cr in fixtures:
        k,c=grouped(list(map(F,kr)),list(map(F,cr)))
        for t0 in [F(1,11),F(1),F(17,3)]:
            for power in [1,2,5]:
                w=[v/(1+u*t0)**power for u,v in zip(k,c)]
                nn=[moment(k,[v/(1+u*t0)**(power+1) for u,v in zip(k,c)],j) for j in range(5)]
                mm=[moment(k,w,j) for j in range(4)];dd=[-power*nn[j+1] for j in range(4)]
                d0,d1=minors(mm);d0p,d1p=minor_derivatives(mm,dd);h=det3(nn)
                triple=sum((c[i]/(1+k[i]*t0)**(power+1))*(c[j]/(1+k[j]*t0)**(power+1))*(c[l]/(1+k[l]*t0)**(power+1))*((k[j]-k[i])*(k[l]-k[i])*(k[l]-k[j]))**2 for i,j,l in combinations(range(len(k)),3))
                assert h==triple;counts['gram_triple_expansions']+=1
                factor=sum(v*u/(1+u*t0)**(power-1) for u,v in zip(k,c))
                assert d1p*d0-d1*d0p==-power*factor*h
                if len(k)==1:
                    assert d0==d1==h==0;counts['zero_minors_guard']+=1;continue
                assert d0>0 and d1>0
                if len(k)==2:assert h==0 and d1/d0==k[0]*k[1]
                else:assert h>0 and (d1p*d0-d1*d0p)/(d0*d0)<0
                counts['general_weight_derivatives']+=1
        for x,y in [(F(1,9),F(7,2)),(F(1),F(1)),(F(13,3),F(2,5)),(F(37),F(17))]:
            A=[1+u*x for u in k];B=[1+u*y for u in k]
            v=[a/aa**2 for a,aa in zip(c,A)]
            W1=sum(a/aa for a,aa in zip(c,A));W0=sum(a*u/aa for a,u,aa in zip(c,k,A));R=W0/W1
            w=[a/(aa*aa*bb) for a,aa,bb in zip(c,A,B)];mm=[moment(k,w,j) for j in range(4)];d0,d1=minors(mm)
            kap1,kap0=raw_kappas(k,c,x,y)
            assert kap1-kap0==(x-y)**2*(d0/W1**2-d1/W0**2);counts['raw_physical_defect_identities']+=1
            if len(k)==1:assert kap1==kap0==1;continue
            hy=det3([moment(k,[a/(aa*aa*bb*bb) for a,aa,bb in zip(c,A,B)],j) for j in range(5)])
            hx=det3([moment(k,[a/(aa**3*bb) for a,aa,bb in zip(c,A,B)],j) for j in range(5)])
            my=[moment(k,[-a*u/bb for a,u,bb in zip(w,k,B)],j) for j in range(4)]
            mx=[moment(k,[-2*a*u/aa for a,u,aa in zip(w,k,A)],j) for j in range(4)]
            yd0,yd1=minor_derivatives(mm,my);xd0,xd1=minor_derivatives(mm,mx)
            assert yd1*d0-d1*yd0==-sum(a*u for a,u in zip(v,k))*hy
            assert xd1*d0-d1*xd0==-2*sum(a*u/(aa*bb) for a,u,aa,bb in zip(c,k,A,B))*hx
            counts['physical_lag_derivatives']+=1;counts['physical_current_derivatives']+=1
            W1p=-sum(a*u/(aa*aa) for a,u,aa in zip(c,k,A));W0p=-sum(a*u*u/(aa*aa) for a,u,aa in zip(c,k,A))
            Delta=moment(k,v,0)*moment(k,v,2)-moment(k,v,1)**2
            assert W0p*W1-W0*W1p==-Delta;counts['physical_R_derivatives']+=1
            M=[moment(k,v,j) for j in range(-1,4)]
            L0=(M[2]*M[4]-M[3]**2)/(M[1]*M[3]-M[2]**2)
            Li=(M[1]*M[3]-M[2]**2)/(M[0]*M[2]-M[1]**2)
            if len(k)>=3:assert Li<d1/d0<L0
            else:assert Li==d1/d0==L0
            counts['endpoint_order_controls']+=1
    for path,h in pins.items():assert sha(root/path)==h
    return {'status':'PASS independent universal Hankel derivative identities and raw physical controls','author':'root','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'universal_symbolic_identities':list(identities),'counts':counts,'source_hashes':pins,'sympy_version':S.__version__,'arithmetic':'Exact abstract symbolic polynomial expansion and unbounded Fraction finite probabilities; no logs, roots, eigenvalue approximations or floating point','solver_calls':0,'compiler_calls':0,'scope':'Universal identities support the full analytic proof; finite controls do not establish universal inequalities alone. Fixed-current lag-sign ordering only; no sign of current derivative, inter-current work, higher-period exclusion or global convergence.'}


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path);args=ap.parse_args();result=run();raw=json.dumps(result,indent=2)+'\n'
    if args.output:args.output.write_text(raw)
    print(raw,end='')
