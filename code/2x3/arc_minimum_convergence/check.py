#!/usr/bin/env python3
"""Exact before-use controls for the complete arc-minimum convergence proof.

Universal identities and same-original finite prefix controls support the
analytic theorem. No quadrature, numerical inverse or orbit search is used.
"""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime,timezone
import argparse,hashlib,json
import sympy as S


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();started=datetime.now(timezone.utc).isoformat()
    A,C,P,X,s=S.symbols('A C P X s');B=1-A-C;q=1-s
    var=B*P**2+C-(B*P+C)**2
    aa=A*C+A*B*P**2+B*C*(1-P)**2
    pp=s*X/(q+s*X)
    M,eta,l,b,z,rho,delta,m,U=S.symbols('M eta l b z rho delta m U',nonzero=True)
    v,vn,theta,g,d,mu,kappa,rem=S.symbols('v vn theta g d mu kappa rem')
    H,Q,Cmom,t=S.symbols('H Q Cmom t');GG=Cmom-Q**2
    a0=l*(1+rho);uu=a0+delta*m
    ids={
        'three-value tangent variance':var-aa,
        'arc-speed completed square':aa-(B*(A+C)*(P-C/(A+C))**2+A*C/(A+C)),
        'arc-speed derivative sign':S.diff(aa.subs(P,pp),X)-2*B*s*q*(A*s*X-C*q)/(q+s*X)**3,
        'endpoint logistic width':b*z/(1+b*z)-l*z/(1+l*z)-(b-l)*z/((1+l*z)*(1+b*z)),
        'zero-safe mean slope identity':Q*((1-t*Q)-Q)-(1+t)*GG-(Q-(1+t)*Cmom),
        'rational diagonal positive gap':uu*(uu+rho*delta)-rho*delta**2*m*(1-m)-(a0*(a0+rho*delta)+2*a0*delta*m+(1+rho)*delta**2*m*m),
        'reciprocal class beta':(1-1/M)/(M-1/M)-1/(M+1),
        'reciprocal fixed endpoint coordinate':(1+M)/(1+1/M)-M,
        'reciprocal arc minimum':(1-1/(M+1))/(1/(M+1))-M,
        'reciprocal fixed Bernoulli mean':(1/(M+1)+eta/S.Integer(2)+M/(M+1))/(2+eta)-S.Rational(1,2),
        'reciprocal rational contraction factor':(1-a0*(a0+rho*delta)/((a0+delta)*(a0+(1+rho)*delta))).subs({l:1/M,delta:M-1/M,rho:1})-(1-1/M**2),
        'damped implicit energy square identity':theta*v*vn-vn**2/2-v**2/2-rem-(-(theta*v-vn)**2/2-(1-theta**2)*v**2/2-rem),
        'potential force upper bound square':g*d-mu*d*d/2-(g*g/(2*mu)-mu*(d-g/mu)**2/2),
        'geometric contraction factor':1/(1+(1/kappa-1))-kappa,
    }
    for name,expr in ids.items():assert S.cancel(S.expand(expr))==0,name
    fixtures=[]
    for mr in [F(11,10),F(2),F(26,5),F(10),F(256),F(2)**80]:
        for er in [F(1,100),F(1),F(7),F(2)**30]:fixtures.append(('reciprocal', [1/mr,F(1),mr],[1/(2+er),er/(2+er),1/(2+er)],F(1),F(1)))
    for kr,cr in [([F(1,4),F(19,6),F(9)],[F(1,10),F(7,10),F(1,5)]),([F(1),F(3),F(25)],[F(1,4),F(1,2),F(1,4)]),([F(1,2),F(7,2),F(19,2)],[F(1,8),F(5,8),F(1,4)])]:
        low,middle,high=kr;ss=(middle-low)/(high-low);x0=cr[2]*(1-ss)/(cr[0]*ss);assert 1<x0<high/low;star=(x0-1)/(high-low*x0)
        rr=star*sum(w*k/(1+k*star) for k,w in zip(kr,cr))/sum(w/(1+k*star) for k,w in zip(kr,cr));fixtures.append(('aligned_asymmetric',kr,cr,rr,star))
    counts={'models':len(fixtures),'reciprocal_models':24,'asymmetric_aligned_models':3,'global_endpoint_inputs':0,'same_arc_speed_contractions':0,'exact_arc_diagonal_slope_bounds':0,'literal_original_updates':0,'actual_scalar_prefix_checks':0}
    models=[]
    for label,kr,cr,rr,star in fixtures:
        kr=list(map(F,kr));cr=list(map(F,cr));low,middle,high=kr;spread=high-low;ss=(middle-low)/spread;bb=[F(0),ss,F(1)];X0=cr[2]*(1-ss)/(cr[0]*ss);target=rr/(1+rr)
        assert sum(cr)==1 and min(kr+cr+[rr,star])>0 and (1+high*star)/(1+low*star)==X0
        def ordinaryT(x):return rr*sum(w/(1+k*x) for k,w in zip(kr,cr))/sum(w*k/(1+k*x) for k,w in zip(kr,cr))
        def scalarF(x,y):
            ww=[w*(1+k*y)/(1+k*x)**2 for k,w in zip(kr,cr)];return rr*sum(ww)/sum(k*w for k,w in zip(kr,ww))
        assert ordinaryT(star)==scalarF(star,star)==star
        assert sum(w*k*star/(1+k*star) for k,w in zip(kr,cr))==target
        cap=1-low/high;assert 0<cap<1
        for XX in [F(1,100),F(1,2),F(1),F(2),X0,X0*X0,F(100)*X0*X0]:
            forms=[1-b+b*XX for b in bb];hh=sum(w/a for w,a in zip(cr,forms));qq=sum(w*b/a for w,b,a in zip(cr,bb,forms));cmom=sum(w*b*b/(a*a) for w,b,a in zip(cr,bb,forms));gg=cmom-qq*qq;mean=qq/hh
            assert gg>0 and 0<mean<1 and qq*(hh-qq)-XX*gg==qq-XX*cmom>=0
            out_t=spread*rr/(low*(1+rr)+spread*mean);out_X=1+out_t
            def speed2(zz):
                pt=ss*zz/(1-ss+ss*zz)
                return cr[0]*cr[2]+cr[0]*cr[1]*pt*pt+cr[1]*cr[2]*(1-pt)**2
            if XX<X0:assert XX<out_X<X0
            elif XX>X0:assert X0<out_X<XX
            else:assert out_X==X0
            ain,aout=speed2(XX),speed2(out_X);assert 0<aout<=ain;counts['same_arc_speed_contractions']+=1
            U0=low*(1+rr)+spread*mean;negmean_w=XX*gg/(hh*hh);slope=rr*spread*spread*negmean_w/(U0*(U0+rr*spread))
            assert 0<slope<=cap and aout*slope*slope<=ain*cap*cap;counts['exact_arc_diagonal_slope_bounds']+=1;counts['global_endpoint_inputs']+=1
        # Arbitrary positive original column gauges and a positive auxiliary start.
        gauge=[F(1,7),F(11),F(2)**10];matrix=[[kr[j]*gauge[j] for j in range(3)],gauge[:]];aux=[F(1,2),F(3),F(7)];row=[target,1-target];cum=[F(1),F(1)];ratios=[]
        for n in range(4):
            u=[row[i]/sum(matrix[i][j]*aux[j] for j in range(3)) for i in range(2)]
            vv=[cr[j]/sum(matrix[i][j]*u[i] for i in range(2)) for j in range(3)]
            cum=[a*b for a,b in zip(cum,u)];matrix=[[u[i]*matrix[i][j]*vv[j] for j in range(3)] for i in range(2)];aux=vv;ratios.append(cum[0]/cum[1]);counts['literal_original_updates']+=1
            assert min(u+vv+cum)>0 and all(a>0 for line in matrix for a in line)
            assert [sum(matrix[i][j] for i in range(2)) for j in range(3)]==cr
            if n>=2:assert ratios[n]==scalarF(ratios[n-1],ratios[n-2]);counts['actual_scalar_prefix_checks']+=1
        models.append({'family':label,'k':list(map(str,kr)),'c':list(map(str,cr)),'rho':str(rr),'balanced_scalar':str(star),'arc_minimum_X':str(X0),'energy_rate_bound':str(cap)})
    root=Path(__file__).resolve().parents[3];paths=[Path(__file__).resolve(),root/'proofs/2x3/arc_minimum_convergence/PROOF.md']
    result={'status':'PASS exact arc-minimum convergence identities and same-original controls','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'universal_symbolic_identities':list(ids),'counts':counts,'models':models,'source_hashes':{str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},'sympy_version':S.__version__,'arithmetic':'Exact universal polynomial/rational identities and unbounded Fraction physical controls; no logs/square roots approximated, quadrature, root solve or floating point','solver_calls':0,'compiler_calls':0,'scope':'Supports the complete all-positive-start convergence proof for aligned three-class data and the unbounded reciprocalM/eta family. Universal convergence comes from the analytic proof; specialized full Lean binding is separate. General2x3/2xn remains open.'}
    assert not args.output.exists();args.output.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items() if k!='models'},indent=2))


if __name__=='__main__':main()
