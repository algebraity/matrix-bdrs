#!/usr/bin/env python3
"""Exact local jet identities and SAME physical Hankel determinant controls."""
import argparse,json,hashlib
from datetime import datetime,timezone
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sympy as S


def det3(m):
    a,b,c,d,e=m
    return a*c*e+2*b*c*d-a*d*d-b*b*e-c*c*c


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();start=datetime.now(timezone.utc).isoformat()
    a,b,c,A,B,C,t1,t2,t3=S.symbols('a b c A B C t1 t2 t3',nonzero=True)
    gi1=1/a;gi2=-b/a**3;gi3=(3*b*b-a*c)/a**5
    f1=-t1;f2=t2-2*t1*b/a;f3=S.Rational(3,2)*f2*f2/f1
    def jets(j1,j2,j3):
        z1=j1*gi1;z2=j2*gi1**2+j1*gi2;z3=j3*gi1**3+3*j2*gi1*gi2+j1*gi3
        return A*z1,B*z1*z1+A*z2,C*z1**3+3*B*z1*z2+A*z3
    jF=jets(f1,f2,f3);jT=jets(t1,t2,t3)
    ids={'first lag jet':jF[0]+jT[0],'second lag jet':jF[1]-jT[1],
        'third lag jet Schwarzian difference':jF[2]+jT[2]-(A*t1/a)*(t3/t1-S.Rational(3,2)*(t2/t1)**2)/a**2}
    m1,m2,m3,m4,rho=S.symbols('m1 m2 m3 m4 rho',nonzero=True);G=m2-m1*m1;H=det3([1,m1,m2,m3,m4])
    T1=rho*G/m1**2;T2=2*rho*(m2*m2-m1*m3)/m1**3;T3=6*rho*(m1*m1*m4-2*m1*m2*m3+m2**3)/m1**4
    ids['physical Schwarzian identity']=T3/T1-S.Rational(3,2)*(T2/T1)**2-6*H/G**2
    n0,n1,n2,n3,n4,x=S.symbols('n0 n1 n2 n3 n4 x');N=S.Matrix([[n0,n1,n2],[n1,n2,n3],[n2,n3,n4]]);M=S.Matrix([[1,2*x,x*x],[0,1,x],[0,0,1]])
    ids['unit determinant Gram congruence']=(M*N*M.T).det()-N.det()
    for name,v in ids.items():assert S.cancel(S.expand(v))==0,name
    fixtures=[([1],[7]),([F(1,4),7],[3,5]),([F(1,9),F(2,3),4],[2,7,5]),([F(1,256),1,256],[256,1,256]),([1,5,25],[1,1,1]),([F(2)**e for e in (-28,-31,13,34,25)],[16,4194304,1,1024,32]),([F(2)**e for e in (27,22,18,53,-2)],[1,2**16,2**36,2**24,2**15])]
    counts={'physical_models':len(fixtures),'current_controls':0,'Gram_congruences':0,'Schwarzian_controls':0,'positive_three_class_controls':0,'two_class_zero_guards':0,'one_class_zero_guards':0}
    for kr,cr in fixtures:
        k=list(map(F,kr));c0=list(map(F,cr));tot=sum(c0);cc=[v/tot for v in c0]
        for x0 in [F(1,11),F(1),F(17,3)]:
            u=[v/(1+v*x0) for v in k];m=[sum(w*v**j for v,w in zip(u,cc)) for j in range(5)];g=m[2]-m[1]**2;h=det3(m)
            n=[sum(w*v**j/(1+v*x0)**4 for v,w in zip(k,cc)) for j in range(5)]
            assert h==det3(n);counts['Gram_congruences']+=1;counts['current_controls']+=1
            triple=sum(cc[i]*cc[j]*cc[l]*((u[j]-u[i])*(u[l]-u[i])*(u[l]-u[j]))**2 for i,j,l in combinations(range(len(k)),3));assert h==triple
            if len(set(k))==1:assert g==h==0;counts['one_class_zero_guards']+=1;continue
            assert g>0
            r=F(7,3);q=m[1];T1=r*g/q**2;T2=2*r*(m[2]**2-q*m[3])/q**3;T3=6*r*(q*q*m[4]-2*q*m[2]*m[3]+m[2]**3)/q**4
            st=T3/T1-F(3,2)*(T2/T1)**2;assert st==6*h/g**2;counts['Schwarzian_controls']+=1
            if len(set(k))==2:assert h==st==0;counts['two_class_zero_guards']+=1
            else:assert h>0 and st>0;counts['positive_three_class_controls']+=1
    root=Path(__file__).resolve().parents[3];proof=root/'proofs/2xn/arc_hankel_input_defect/PROOF.md';paths=[Path(__file__).resolve(),proof]
    r={'status':'PASS exact local-jet and SAME-Hankel identities','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'universal_symbolic_identities':list(ids),'counts':counts,'source_hashes':{str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},'sympy_version':S.__version__,'arithmetic':'Exact abstract polynomial/rational algebra and unbounded Fraction finite Gram controls','solver_calls':0,'quadrature_calls':0,'scope':'Supports the complete local cubic input-damping proof. No global arc contraction, uniform radius, potential convexity, finite-step work budget or convergence inferred.'}
    assert not args.output.exists();args.output.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))


if __name__=='__main__':main()
