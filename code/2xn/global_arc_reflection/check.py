#!/usr/bin/env python3
"""Exact universal SOS algebra and fixed finite same-kernel reflection controls.

No inverse solve, quadrature or floating arithmetic. A rational R is chosen
and the matching lag is solved exactly; out-of-domain choices are skipped.
The universal theorem rests on the complete analytic proof.
"""
import argparse,hashlib,json
from datetime import datetime,timezone
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sympy as S


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();started=datetime.now(timezone.utc).isoformat()
    u,m,d,e,D=S.symbols('u m d e D');q=1+d*u-D*(1+e*u)**2
    lam=-(1+d*m)/(D*(d-e)**2)
    line=(-m+lam*D*(2*e-d))*u-lam*(1-D);g=u*(u-m)/(1+d*u)
    A,B,C,x,y,R,Gr,Hr=S.symbols('A B C x y R Gr Hr')
    DD=A+(R+y)*B+R*y*C
    l,delta,k,rho,ox,mm=S.symbols('l delta k rho ox mm')
    ids={
        'SOS affine remainder':g-line-lam*q/(1+d*u),
        'tilt residual numerator':((1+d*u)/(1+e*u)**2/D-1)-q/(D*(1+e*u)**2),
        'rational convex integrand derivative':S.diff(g,u,2)-2*(1+d*m)/(1+d*u)**3,
        'positive pair covariance numerator':C*DD-(B+y*C)*(B+R*C)-(A*C-B*B),
        'effective input derivative':((A*C-B*B)/(D*Hr)**2)/(-Gr/Hr**2)+(A*C-B*B)/(D**2*Gr),
        'same physical chart':1+(k-l)/delta*(delta*ox/(1+l*ox))-(1+k*ox)/(1+l*ox),
        'same physical row update':delta*(rho/(l+delta*mm))/(1+l*(rho/(l+delta*mm)))-delta*rho/(l*(1+rho)+delta*mm),
        'ordinary mean derivative':(-C*(A+R*B)+B*(B+R*C))/(A+R*B)**2+(A*C-B*B)/(A+R*B)**2,
    }
    for name,expr in ids.items():assert S.cancel(S.expand(expr))==0,name
    fixtures=[([0,1],[1,3]),([0,F(1,2),1],[1,1,1]),([0,F(1,7),F(2,3),1],[2,5,7,11]),([0,F(1,100),F(1,3),F(7,8),1],[1,3,2,7,5]),([0,0,F(1,2),1],[2,3,7,11]),([0,F(1,10),F(1,2),F(9,10),1],[F(1,2**30),2,3,F(1,2**20),1])]
    counts={'models':len(fixtures),'valid_matched_triples':0,'out_of_domain_choices':0,'mean_matches':0,'covariance_identities':0,'SOS_identities':0,'strict_three_class_arc_controls':0,'exact_two_class_arc_controls':0,'diagonal_arc_controls':0,'same_kernel_row_updates':0,'projective_column_outputs':0,'arc_endpoint_lower_bounds':0}
    for beta0,mass in fixtures:
        beta=list(map(F,beta0));cc=list(map(F,mass));tot=sum(cc);cc=[v/tot for v in cc];classes=len(set(beta));c0=sum(v for b,v in zip(beta,cc) if b==0);c1=sum(v for b,v in zip(beta,cc) if b==1)
        assert c0>0 and c1>0
        def L(t):return [1+b*t for b in beta]
        def moments(t):
            forms=L(t);uu=[b/a for b,a in zip(beta,forms)];H=sum(v/a for v,a in zip(cc,forms));Q=sum(v*b/a for v,b,a in zip(cc,beta,forms));G=sum(v*a*a for v,a in zip(cc,uu))-Q*Q
            assert H+t*Q==1 and G>=c0*c1/(1+t)**2>0
            return forms,uu,H,Q,G
        for x0 in map(F,[F(-9,10),F(-1,4),0,F(1,5),1,7,63]):
            lx,ux,hx,qx,gx=moments(x0)
            aa=sum(v/a**2 for v,a in zip(cc,lx));bb=sum(v*b/a**2 for v,b,a in zip(cc,beta,lx));zz=sum(v*b*b/a**2 for v,b,a in zip(cc,beta,lx))
            assert gx==aa*zz-bb*bb
            for eps in map(F,[F(-1,2),F(-1,5),0,F(1,5),F(1,2)]):
                R0=x0+eps*(1+x0);lr,ur,hr,qr,gr=moments(R0);mr=qr/hr
                den=zz-mr*bb
                if not den:counts['out_of_domain_choices']+=1;continue
                y0=(mr*aa-bb)/den
                if y0<=-1:counts['out_of_domain_choices']+=1;continue
                ly,uy,hy,qy,gy=moments(y0);counts['valid_matched_triples']+=1
                N=sum(v*a/b**2 for v,a,b in zip(cc,ly,lx));P=sum(v*t*a/b**2 for v,t,a,b in zip(cc,beta,ly,lx));assert P/N==mr
                ss=[a*b/c**2 for a,b,c in zip(lr,ly,lx)];DD=sum(v*a for v,a in zip(cc,ss));pp=[v*a/DD for v,a in zip(cc,ss)]
                assert DD==N/hr and sum(pp)==sum(cc)==1
                mc=sum(v*a for v,a in zip(cc,ur));mp=sum(v*a for v,a in zip(pp,ur));assert mc==mp==qr;counts['mean_matches']+=1
                covp=sum(v*a*b for v,a,b in zip(pp,ur,uy))-mp*sum(v*a for v,a in zip(pp,uy))
                covc=sum(v*a*b for v,a,b in zip(cc,ur,uy))-mc*sum(v*a for v,a in zip(cc,uy))
                assert covp==gx/DD**2>0;counts['covariance_identities']+=1
                ee=x0-R0;dd=y0-R0
                if y0!=x0:
                    assert ee!=0 and dd-ee!=0
                    qv=[1+dd*a-DD*(1+ee*a)**2 for a in ur]
                    gap=(1+dd*mc)/(DD**2*(dd-ee)**2)*sum(v*b*b/((1+ee*a)**2*(1+dd*a)) for v,a,b in zip(cc,ur,qv))
                    assert covc-covp==gap>=0;counts['SOS_identities']+=1
                    if classes>=3:assert gap>0
                    else:assert gap==0 and pp==cc
                k2=gx*gx/(DD**4*gr*gy);assert 0<k2<=1
                if y0==x0:assert R0==x0 and k2==1;counts['diagonal_arc_controls']+=1
                elif classes==2:assert k2==1;counts['exact_two_class_arc_controls']+=1
                else:assert k2<1;counts['strict_three_class_arc_controls']+=1
                rder=(gx/N**2)/(-gr/hr**2);assert rder==-gx/(DD**2*gr)
                # Direct positive original K and marginals, even for signed-row chart inputs.
                low=F(1,4);spread=F(7);rho0=F(2,3);origk=[low+spread*b for b in beta];rows=[rho0/(1+rho0),1/(1+rho0)]
                extrap=[v*a/b**2 for v,a,b in zip(cc,ly,lx)];arow=[rows[0]/sum(k*v for k,v in zip(origk,extrap)),rows[1]/sum(extrap)]
                ratio=arow[0]/arow[1];tout=spread*ratio/(1+low*ratio)
                phi=spread*rho0/(low*(1+rho0)+spread*(P/N))
                assert tout==phi and 0<tout<spread/low and min(arow)>0;counts['same_kernel_row_updates']+=1
                lout=L(tout);qout=[v/(a*k+b) for v,k in zip(cc,origk) for a,b in [arow]];pred=[v/a for v,a in zip(cc,lout)];scale=qout[0]/pred[0]
                assert all(a==scale*b for a,b in zip(qout,pred));counts['projective_column_outputs']+=1
                counts['arc_endpoint_lower_bounds']+=3
    root=Path(__file__).resolve().parents[3];proof=root/'proofs/2xn/global_arc_reflection/PROOF.md';paths=[Path(__file__).resolve(),proof]
    result={'status':'PASS exact global-reflection SOS algebra and same-kernel controls','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'universal_symbolic_identities':list(ids),'counts':counts,'source_hashes':{str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},'sympy_version':S.__version__,'arithmetic':'Exact abstract rational identities and unbounded Fraction physical column/row updates; no root solve, square-root approximation, quadrature or floating point','solver_calls':0,'compiler_calls':0,'scope':'Supports complete analytic global effective-input arc contraction. Finite controls alone do not prove the inequalities. No Darc contraction, common metric, finite return-energy decrease or convergence asserted.'}
    assert not args.output.exists();args.output.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))


if __name__=='__main__':main()
