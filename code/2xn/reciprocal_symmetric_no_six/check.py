"""Exact universal identities and physical controls for reciprocal no-six.

No solver, periodic root search, floating point or production imports.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path

DIM=6


def const(v):
    return {(0,)*DIM:F(v)} if v else {}


def var(i):
    p=[0]*DIM
    p[i]=1
    return {tuple(p):F(1)}


def add(*ps):
    r={}
    for p in ps:
        for k,v in p.items():
            r[k]=r.get(k,F(0))+v
    return {k:v for k,v in r.items() if v}


def scale(p,s):
    return {k:v*s for k,v in p.items() if v*s}


def mul(*ps):
    r=const(1)
    for p in ps:
        q={}
        for a,x in r.items():
            for b,y in p.items():
                k=tuple(i+j for i,j in zip(a,b))
                q[k]=q.get(k,F(0))+x*y
        r={k:v for k,v in q.items() if v}
    return r


def power(p,n):
    return mul(*([p]*n))


def now():
    return datetime.now(timezone.utc).isoformat()


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    assert not args.output.exists()
    start=now();one=const(1)
    k,x=var(0),var(1)
    bracket=add(mul(add(one,mul(k,power(x,2))),power(add(k,x),2)),
                scale(mul(add(k,power(x,2)),power(add(one,mul(k,x)),2)),-1))
    assert bracket==mul(k,add(k,scale(one,-1)),power(add(one,scale(x,-1)),3),add(one,x))
    pair=mul(add(k,scale(one,-1)),bracket)
    assert pair==mul(k,power(add(k,scale(one,-1)),2),power(add(one,scale(x,-1)),3),add(one,x))
    A,B,C,x,v=[var(i) for i in range(5)]
    def H(w):
        return add(mul(power(x,2),B),mul(w,add(mul(power(x,2),C),scale(A,-1))),scale(mul(B,power(w,2)),-1))
    lhs=mul(power(x,2),H(v))
    rhs=add(mul(add(power(x,2),scale(v,-1)),H(const(0))),mul(v,H(power(x,2))),
            mul(B,power(x,2),v,add(power(x,2),scale(v,-1))))
    assert lhs==rhs
    a,b,c,d,e,f=[var(i) for i in range(6)]
    certificate=add(mul(c,e,add(mul(a,e),scale(mul(b,f),-1))),
                    mul(b,f,add(mul(c,e),scale(mul(b,d),-1))),
                    mul(add(power(b,2),scale(mul(a,c),-1)),d,f),
                    mul(a,c,add(mul(d,f),scale(power(e,2),-1))))
    assert certificate=={}
    fixtures=[([F(1)],[F(1)]),
              ([F(1,19),F(19)],[F(1,2),F(1,2)]),
              ([F(1,64),F(1,3),F(1),F(3),F(64)],[F(2),F(1),F(7),F(1),F(2)]),
              ([F(1,256),F(1,8),F(1),F(8),F(256)],[F(3),F(5),F(2),F(5),F(3)]),
              ([F(1,4),F(1,4),F(1),F(4)],[F(1),F(2),F(7),F(3)])]
    pair_controls=moment_controls=curvature_controls=upcross=downcross=reciprocal_controls=0
    for ratios,masses in fixtures:
        grouped={}
        for kk,cc in zip(ratios,masses):
            assert kk>0 and cc>0
            grouped[kk]=grouped.get(kk,F(0))+cc
        assert all(grouped[1/kk]==cc for kk,cc in grouped.items())
        nonconstant=len(grouped)>1
        def E(y,x,z,k):return (1+k*y)*(k*z-1)/(1+k*x)**2
        def moments(x):return [sum(cc*kk**p/(1+kk*x)**2 for kk,cc in zip(ratios,masses)) for p in range(3)]
        def step(x,y):
            A,B,C=moments(x)
            return (A+y*B)/(B+y*C)
        assert step(F(1),F(1))==1
        for x in [F(1,16),F(1,4),F(1,2),F(3,4),F(15,16)]:
            for kk in grouped:
                exact=kk*(kk-1)**2*(1-x)**3*(1+x)/((1+kk*x)**2*(kk+x)**2)
                assert E(x*x,x,F(1),kk)+E(x*x,x,F(1),1/kk)==exact
                assert exact>=0 and (exact>0)==(kk!=1)
                pair_controls+=1
            A,B,C=moments(x)
            endpoint=(B+x*x*C)-(A+x*x*B)
            assert endpoint==sum(cc*E(x*x,x,F(1),kk) for kk,cc in zip(ratios,masses))
            assert endpoint>=0 and (endpoint>0)==nonconstant
            assert (step(x,x*x)<1)==nonconstant
            moment_controls+=1
            for factor in [F(1,1024),F(1,64),F(1,4),F(1),F(4)]:
                y=factor*x*x;z=step(x,y)
                assert z>0 and step(1/x,1/y)==1/z
                reciprocal_controls+=1
                if nonconstant and 0<y<x*x:
                    def H(w):return x*x*B+w*(x*x*C-A)-B*w*w
                    assert H(F(0))>0 and H(x*x)>0
                    assert H(y)==(1-y/(x*x))*H(F(0))+y/(x*x)*H(x*x)+B*y*(x*x-y)>0
                    assert z<x*x/y
                    curvature_controls+=1
                if z>1:
                    assert nonconstant and y<x*x and y*z<x*x
                    upcross+=1
                    inverse_current,inverse_previous,inverse_next=1/x,1/y,1/z
                    assert inverse_current>1>inverse_next>0
                    assert inverse_previous*inverse_next>inverse_current**2
                    downcross+=1
    assert upcross>0 and downcross==upcross
    root=Path(__file__).resolve().parents[3]
    files=['proofs/2xn/reciprocal_symmetric_no_six/PROOF.md',
           'code/2xn/reciprocal_symmetric_no_six/check.py',
           'proofs/2xn/lag_root_product_constraints/PROOF.md',
           'proofs/2xn/six_cycle_ordering/PROOF.md',
           'proofs/2x3/symmetric_antiperiodic_family/PROOF.md']
    out=dict(status='PASS exact reciprocal-symmetric no-six controls',
             started_utc=start,stopped_utc=now(),
             arithmetic='Unbounded Fraction and sparse polynomial coefficient identities',
             universal_polynomial_identities=4,
             paired_response_controls=pair_controls,
             exact_moment_endpoint_controls=moment_controls,
             exact_concave_quadratic_controls=curvature_controls,
             upward_crossing_controls=upcross,downward_crossing_controls=downcross,
             reciprocal_transition_controls=reciprocal_controls,
             includes_repeated_poles=True,includes_constant_measure=True,
             solver_checks=0,solver_variables=0,solver_assertions=0,
             source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
             scope='Exact identities supplement the universal analytic no-period-six theorem for balanced reciprocal-symmetric finite measures. No checked solver UNSAT, general balanced-row result, all-period exclusion, global convergence or new physical counterexample.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':
    main()
