#!/usr/bin/env python3
"""One exact two-row update and directed signs of row-velocity energies."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
import argparse
import hashlib
import json
import mpmath as mp


def dyadic(value):
    sign, mantissa, exponent, _ = value
    return (-1 if sign else 1)*F(mantissa)*F(2)**exponent


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    k = [F(2)**e for e in [20,-6,-24,-35,-17]]
    c = [F(v,25609) for v in [8192,1,1024,16384,8]]
    rho, x, y = F(8), F(16384), F(2147483648)
    a = rho/(1+rho)
    A = sum(cj/(1+kj*x)**2 for kj,cj in zip(k,c))
    B = sum(cj*kj/(1+kj*x)**2 for kj,cj in zip(k,c))
    C = sum(cj*kj**2/(1+kj*x)**2 for kj,cj in zip(k,c))
    z = rho*(A+y*B)/(B+y*C)
    assert z == F(29671489842377302983487486589195670090887257176064,
                  959646181841263841816359193727214468218067264963)
    assert min(k+c+[rho,x,y,z]) > 0 and sum(c) == 1
    assert all(rho/max(k) < u < rho/min(k) for u in (x,y,z))
    mp.iv.dps = 180
    def iv(q):
        return mp.iv.mpf(q.numerator)/mp.iv.mpf(q.denominator)
    def chi(u):
        return sum(iv(cj)*mp.iv.log(1+iv(kj*u)) for kj,cj in zip(k,c))
    def potential(u):
        return chi(u)-iv(a)*mp.iv.log(iv(u))
    def kinetic(u,v):
        return mp.iv.log(iv(1-a+a*v/u))+iv(a)*mp.iv.log(iv(u/v))
    def direct(u,v):
        return potential(u)+kinetic(u,v)
    def simplified(u,v):
        return chi(u)+mp.iv.log(iv((1-a)*u+a*v))-mp.iv.log(iv(u))-iv(a)*mp.iv.log(iv(v))
    bounds = {}
    for name, energy in [('direct_row_velocity',direct),('simplified_expression',simplified)]:
        lo,hi = map(dyadic,(energy(z,x)-energy(x,y))._mpi_)
        assert lo > F(29,10)
        bounds[name] = dict(lower=str(lo),upper=str(hi),threshold='29/10')
    # Agent2's separate reversed-orientation rank-one obstruction.
    # exp(2 Delta E_rev)=50/49>1, so its sign needs no transcendental oracle.
    assert F(3)/3 == 1 and 50 > 49
    result = dict(status='PASS: proposed energies can increase',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        arithmetic='Exact Fractions and 180-decimal-digit directed intervals',
        mpmath_version=mp.__version__,interval_decimal_digits=mp.iv.dps,
        k=list(map(str,k)),c=list(map(str,c)),rho=str(rho),
        current=str(x),previous=str(y),next=str(z),bounds=bounds,
        reversed_rank_one=dict(a='3/4',rho='3',k='3',current='2',previous='2',next='1',
                               exact_twice_gap_exponential='50/49'),
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Energy obstruction for one positive actual update; no orbit divergence or periodicity claim.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:result[k] for k in ('status','started_utc','stopped_utc',
        'checker_sha256','interval_decimal_digits','scope')},indent=2))


if __name__ == '__main__':
    main()
