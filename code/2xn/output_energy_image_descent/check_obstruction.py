#!/usr/bin/env python3
"""Exact rational control for the complete no-quadrature output-E obstruction.

All logarithm/integral inequalities are proved analytically before this
checker. This verifies their finite physical premises and two original steps.
"""
import argparse,hashlib,json
from datetime import datetime,timezone
from fractions import Fraction as Q
from pathlib import Path


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
    started=datetime.now(timezone.utc).isoformat()
    k=[Q(2)**n for n in (27,22,18,53,-2)]
    c=[Q(n,68736352257) for n in (1,2**16,2**36,2**24,2**15)]
    rho=Q(1,512);r=[Q(1,513),Q(512,513)];older=Q(2)**-26;y=Q(2)**-20
    assert min(k+c+r)>0 and sum(c)==sum(r)==1 and r[0]/r[1]==rho
    def F(a,b):
        w=[v*(1+t*b)/(1+t*a)**2 for t,v in zip(k,c)]
        return rho*sum(w)/sum(t*v for t,v in zip(k,w))
    def T(a):
        # Ordinary diagonal after cancelling one denominator factor.
        return rho*sum(v/(1+t*a) for t,v in zip(k,c))/sum(v*t/(1+t*a) for t,v in zip(k,c))
    x=F(y,older);z=F(x,y);Tx,Ty,Tz=[T(a) for a in (x,y,z)]
    lo=rho/max(k);hi=rho/min(k)
    premises={
        'exact_absorbing_endpoints':(lo,hi)==(Q(2)**-62,Q(2)**-7),
        'older_and_previous_inside_I':lo<older<hi and lo<y<hi,
        'all_four_states_inside_I':all(lo<a<hi for a in (older,y,x,z)),
        'exact_image_strip_compatibility':F(y,hi)<x<F(y,lo),
        'strict_state_order_z_x_y':z<x<y,
        'lower_root_bracket_z_less_Tz':z<Tz,
        'upper_root_bracket_Tx_less_x':Tx<x,
        'A_ratio_bounds':Q(9,4)<Tx/Tz<Q(5,2),
        'B_ratio_bounds':1<Ty/Tx<Q(9,8),
        'C_ratio_bounds':1<x/Tx<Q(8,7),
    }
    assert all(premises.values()),premises
    for a in (x,y,z):assert T(a)==F(a,a)
    K=[k,[Q(1)]*5];A=[y,Q(1)]
    curve=lambda a:[v/(1+t*a) for t,v in zip(k,c)]
    q,qold=curve(y),curve(older)
    X=[[A[i]*K[i][j]*q[j] for j in range(5)] for i in range(2)];aux=[a/b for a,b in zip(q,qold)]
    initial_matrix=[row[:] for row in X];initial_aux=aux[:]
    assert all(sum(X[i][j] for i in range(2))==c[j] for j in range(5))
    for expected in (x,z):
        u=[r[i]/sum(X[i][j]*aux[j] for j in range(5)) for i in range(2)]
        v=[c[j]/sum(X[i][j]*u[i] for i in range(2)) for j in range(5)]
        A=[a*b for a,b in zip(A,u)]
        X=[[u[i]*X[i][j]*v[j] for j in range(5)] for i in range(2)];aux=v
        assert min(A+u+v)>0 and all(a>0 for row in X for a in row)
        assert A[0]/A[1]==expected
        assert all(sum(X[i][j] for i in range(2))==c[j] for j in range(5))
    lower=Q(8,25)-Q(1,128)-Q(1,7);assert lower==Q(3793,22400)
    margin=lower-Q(1,6);assert margin==Q(179,67200)>0
    root=Path(__file__).resolve().parents[3]
    sources=[Path(__file__).resolve(),root/'proofs/2xn/output_energy_image_descent/OBSTRUCTION.md',root/'proofs/2xn/output_energy_image_descent/REDUCTION.md']
    result={'status':'PASS exact positive D1 premises for OUTPUT-E increase>1/6','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'shape':'2x5','k':list(map(str,k)),'c':list(map(str,c)),'r':list(map(str,r)),'rho':str(rho),'older':str(older),'previous':str(y),'current':str(x),'following':str(z),'premises':premises,'two_literal_original_updates_checked':True,'initial_matrix':[[str(a) for a in row] for row in initial_matrix],'initial_auxiliary':list(map(str,initial_aux)),'analytic_energy_lower':str(lower),'asserted_strict_threshold':'1/6','rational_margin':str(margin),'source_hashes':{str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources},'arithmetic':'Unbounded exact integers/Fractions; logarithm and integral inequalities from the complete analytic proof','precision':'Exact rational; no floating or interval computation','solver':None,'solver_variables':0,'solver_assertions':0,'quadrature_calls':0,'scope':'A candidate OUTPUT-energy obstruction on compact actual image D1 after two valid positive original updates. No periodicity/nonconvergence theorem or solver verdict; specialized Lean remains separate.'}
    assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ('initial_matrix','initial_auxiliary','current','following')},indent=2))


if __name__=='__main__':main()
