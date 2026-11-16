#!/usr/bin/env python3
"""Exact model identities and Taylor coefficient; does not numerically integrate an energy."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import argparse,hashlib,json

def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    while len(c)>1 and c[-1]==0:c.pop()
    return c
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):c[i+j]+=v*w
    return add(c,[F(0)])
def scale(a,s):return add([v*s for v in a],[F(0)])
def product(items):
    p=[F(1)]
    for v in items:p=mul(p,v)
    return p
def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();start=datetime.now(timezone.utc).isoformat()
    k=[F(64),F(1),F(1,64)];c=[F(v,5265) for v in [73,520,4672]];rho=F(324,3901)
    assert sum(c)==1 and min(c)>0 and min(k)>0
    tau=[1/v for v in k];den=product([[t,F(1)] for t in tau])
    qnum=[F(0)]
    for j in range(3):qnum=add(qnum,scale(product([[tau[l],F(1)] for l in range(3) if l!=j]),c[j]))
    assert qnum==[F(1),F(65,8),F(1)]
    tnum=scale(add(den,scale([F(0)]+qnum,F(-1))),rho)
    a=rho;poles=[F(1,8),F(8)];mixture_num=[F(0)]
    for j,t in enumerate(poles):
        mnum=[a*t,a+(1-a)*(1+t)]
        mixture_num=add(mixture_num,scale(mul(mnum,[poles[1-j],F(1)]),F(1,2)))
    mixture_den=product([[t,F(1)] for t in poles])
    assert mul(tnum,mixture_den)==mul(mixture_num,qnum)
    Q1=sum(cj*kj/(1+kj) for cj,kj in zip(c,k))
    C1=sum(cj*kj*kj/(1+kj)**2 for cj,kj in zip(c,k))
    assert rho*(1-Q1)/Q1==1 and sum(cj*kj for cj,kj in zip(c,k))==1
    mu=rho*(C1-Q1*Q1)/(Q1*Q1)
    mean=sum(poles)/2;nu=(1-a)*mean/(1+mean)
    assert mu==(1-a)/2==F(3577,7802) and nu==F(232505,315981)
    old_metric=1/nu-1;coefficient=old_metric*(mu*mu-1)+(1-mu)**2
    assert coefficient==(1-mu)*(2*nu-1-mu)/nu==F(540865,55815508)>0
    assert 2*nu-1-mu==F(8321,631962)>0 and rho/64<1<64*rho
    proof=Path('proofs/2xn/fixed_point_mobius_mixtures/LOCAL_ENERGY_CAUTION.md')
    rec=dict(status='PASS',started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fraction polynomial identities and leading Taylor coefficient',
        actual_kernel_rows=[[str(v) for v in k],['1']*3],column_probability=[str(v) for v in c],rho=str(rho),
        actual_fixed_slope=str(mu),reference_fixed_slope=str(nu),strict_margin=str(2*nu-1-mu),
        twice_leading_coefficient_divided_by_coordinate_derivative_square=str(coefficient),
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Exact finite calibration of the complete local Taylor proof; no explicit epsilon/radius, integrated energy evaluation, periodic orbit or actual divergence.')
    assert not args.out.exists();args.out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
if __name__=='__main__':main()
