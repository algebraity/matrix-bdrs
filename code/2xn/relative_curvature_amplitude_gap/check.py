"""Exact coefficient and finite controls for relative-curvature amplitude bounds.

No production imports, floating-point signs, solver, orbit search or compiler.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


DIM = 4  # Bernoulli mean, elasticity, positive velocity exponential, 1-cos(theta)


def const(a):
    return {(0,)*DIM:F(a)} if a else {}


def var(i):
    key = [0]*DIM
    key[i] = 1
    return {tuple(key):F(1)}


def add(*polys):
    out = {}
    for poly in polys:
        for key,value in poly.items():
            out[key] = out.get(key,F(0))+value
    return {k:v for k,v in out.items() if v}


def scale(poly,a):
    return {k:v*a for k,v in poly.items() if v*a}


def mul(a,b):
    out = {}
    for ka,va in a.items():
        for kb,vb in b.items():
            key = tuple(x+y for x,y in zip(ka,kb))
            out[key] = out.get(key,F(0))+va*vb
    return {k:v for k,v in out.items() if v}


def power(a,n):
    out = const(1)
    for _ in range(n):
        out = mul(out,a)
    return out


def derivative(poly,index):
    out = {}
    for key,value in poly.items():
        if key[index]:
            kk = list(key)
            kk[index] -= 1
            out[tuple(kk)] = value*key[index]
    return out


def evaluate(poly,values):
    total = F(0)
    for powers,value in poly.items():
        term = value
        for exponent,argument in zip(powers,values):
            term *= argument**exponent
        total += term
    return total


def norm(v):
    return sum(x*x for x in v)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    one = const(1)
    pi,u,r,d = [var(i) for i in range(DIM)]
    q,v = add(one,scale(pi,-1)),add(one,scale(u,-1))
    A = mul(mul(v,pi),q)
    B = mul(pi,add(u,mul(v,pi)))
    C = mul(q,add(one,scale(mul(v,pi),-1)))
    identities = 0
    assert add(A,B) == pi
    identities += 1
    assert add(C,A) == q
    identities += 1
    assert add(mul(B,C),scale(power(A,2),-1)) == mul(mul(u,pi),q)
    identities += 1
    pn,pd,qn,qd = mul(B,r),add(A,mul(B,r)),mul(A,r),add(C,mul(A,r))
    numerator = add(mul(pn,qd),scale(mul(qn,pd),-1))
    denominator = mul(pd,qd)
    assert numerator == mul(mul(mul(r,u),pi),q)
    identities += 1
    # d/dvelocity = -r*d/dr. Clear the square of the positive denominator.
    bprime = add(scale(mul(mul(r,derivative(numerator,2)),denominator),-1),
                 mul(mul(r,numerator),derivative(denominator,2)))
    centered_sum = add(mul(pn,qd),mul(qn,pd),scale(denominator,-1))
    assert bprime == mul(numerator,centered_sum)
    identities += 1
    complement = add(denominator,scale(numerator,-1))
    assert add(centered_sum,complement) == scale(mul(qn,pd),2)
    identities += 1
    assert add(complement,scale(centered_sum,-1)) == scale(mul(add(pd,scale(pn,-1)),qd),2)
    identities += 1
    # Exact real symbol and its operator-SOS remainder.
    symbol = add(power(v,2),scale(mul(mul(u,v),d),-4),scale(mul(u,power(d,2)),4))
    real = add(v,scale(mul(add(one,u),d),-1))
    imag_squared = mul(power(v,2),mul(d,add(const(2),scale(d,-1))))
    assert add(power(real,2),imag_squared) == symbol
    identities += 1
    bracket = add(const(4),scale(u,4),scale(power(u,3),-1))
    sos_linear = add(scale(mul(u,d),4),
                     scale(mul(mul(u,v),add(const(2),mul(u,v))),-1))
    lhs = scale(mul(u,add(symbol,scale(mul(mul(power(u,2),power(v,2)),d),-2))),4)
    rhs = add(power(sos_linear,2),mul(mul(u,power(v,4)),bracket))
    assert lhs == rhs
    identities += 1
    assert add(bracket,scale(add(const(4),scale(u,3)),-1)) == mul(mul(u,v),add(one,u))
    identities += 1
    assert add(scale(power(pi,2),F(1,2)),mul(pi,r),scale(power(r,2),F(1,2))) == scale(power(add(pi,r),2),F(1,2))
    identities += 1

    velocity_controls = 0
    for pp in [F(i,9) for i in range(1,9)]:
        for uu in [F(1,100),F(1,4),F(1,2),F(3,4),F(99,100)]:
            for rr in [F(2)**e for e in [-10,-2,0,2,10]]:
                values = [pp,uu,rr,F(0)]
                nn,dd = evaluate(numerator,values),evaluate(denominator,values)
                beta = nn/dd
                derivative_value = evaluate(bprime,values)/dd**2
                assert 0 < beta < 1
                assert abs(derivative_value) <= beta*(1-beta)
                if rr == 1:
                    assert beta == uu
                velocity_controls += 1

    physical_controls = 0
    fixtures = [
        ([F(3)]*3,[F(1,6),F(1,3),F(1,2)]),
        ([F(1,19),F(19)],[F(1,2)]*2),
        ([F(1,4),F(1),F(4)],[F(2,7),F(3,7),F(2,7)]),
        ([F(2)**e for e in [27,22,18,53,-2]],
         [F(w,68736352257) for w in [1,2**16,2**36,2**24,2**15]]),
    ]
    for k,c in fixtures:
        assert min(k+c)>0 and sum(c)==1
        for x in [F(2)**e for e in [-26,-20,-3,0,4,20]]:
            pvals = [kk*x/(1+kk*x) for kk in k]
            mean = sum(cc*pp for cc,pp in zip(c,pvals))
            first = sum(cc*pp*(1-pp) for cc,pp in zip(c,pvals))
            second = sum(cc*pp*(1-pp)*(1-2*pp) for cc,pp in zip(c,pvals))
            variance = sum(cc*(pp-mean)**2 for cc,pp in zip(c,pvals))
            mu = variance/(mean*(1-mean))
            assert mu == 1-first/(mean*(1-mean))
            muprime = -second/(mean*(1-mean))+first**2*(1-2*mean)/(mean**2*(1-mean)**2)
            assert 0 <= mu < 1 and abs(muprime) <= mu*(1-mu)
            assert (mu == 0) == (len(set(k)) == 1)
            physical_controls += 1

    operator_controls = range_controls = projection_controls = 0
    us = [F(0),F(1,100),F(1,4),F(1,2),F(3,4),F(99,100),F(1)]
    for period in range(2,49):
        bases = [[int(i==0) for i in range(period)],list(range(period)),
                 [(-1)**i for i in range(period)],
                 [(i*i+3*i+1)%11 for i in range(period)]]
        for base in bases:
            z = [F(period*b-sum(base)) for b in base]
            assert sum(z)==0
            delta = [z[(i+1)%period]-z[i] for i in range(period)]
            width = max(z)-min(z)
            assert norm(delta) >= F(4,period)*width**2
            range_controls += 1
            avg = F(sum(base),period)
            assert norm([F(b)-avg for b in base]) == sum(F(b)**2 for b in base)-period*avg**2
            projection_controls += 1
            H = [z[i]-(z[(i+1)%period]+z[(i-1)%period])/2 for i in range(period)]
            for uu in us:
                vv = 1-uu
                image = [z[(i+1)%period]-2*uu*z[i]+uu*z[(i-1)%period] for i in range(period)]
                square_vector = [4*uu*h-uu*vv*(2+uu*vv)*zz for h,zz in zip(H,z)]
                left = 4*uu*(norm(image)-(uu*vv)**2*norm(delta))
                right = norm(square_vector)+uu*vv**4*(4*(1+uu)-uu**3)*norm(z)
                assert left == right and right >= 0
                assert norm(image) >= (uu*vv)**2*norm(delta)
                operator_controls += 1

    arc_controls = 0
    for period in range(2,201):
        for length in range(1,period):
            assert F(1,length)+F(1,period-length) >= F(4,period)
            arc_controls += 1
    assert F(1,2)*(F(1,2)+1)**2 == F(9,8)
    assert F(32,81)-F(25,64) == F(23,5184) > 0
    assert F(1,4)-F(8,81) == F(49,324) > 0
    constant_controls = 0
    for period in range(2,1001):
        implicit = F(4,period)/(period*F(9,8)**2)
        assert implicit == F(256,81*period**2)
        explicit = implicit/8
        assert explicit == F(32,81*period**2) <= F(8,81) < F(1,4)
        assert explicit > F(25,64*period**2)
        constant_controls += 1
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/relative_curvature_amplitude_gap/PROOF.md',
             'code/2xn/relative_curvature_amplitude_gap/check.py',
             'proofs/2xn/bernoulli_momentum/PROOF.md',
             'proofs/2xn/bernoulli_entropy_control/PROOF.md',
             'proofs/2xn/six_cycle_amplitude_gap/PROOF.md']
    result = dict(status='PASS exact relative-curvature amplitude controls',
        started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Unbounded Fraction and sparse coefficient dictionaries only',
        universal_polynomial_identities=identities,
        rational_velocity_controls=velocity_controls,
        physical_relative_elasticity_controls=physical_controls,
        exact_operator_SOS_norm_controls=operator_controls,
        cyclic_range_controls=range_controls,mean_projection_controls=projection_controls,
        two_arc_constant_controls=arc_controls,rational_period_constant_controls=constant_controls,
        implicit_log_amplitude_lower='D^2*exp(3D)>=256/(81*p^2)',
        squared_log_amplitude_lower='32/(81*p^2)',
        strict_state_ratio_lower='1+5/(8*p)',
        source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
        solver_checks=0,worker_launches=0,compiler_launches=0,
        scope='Finite exact controls support the all-real physical relative-curvature and cyclic operator proof. No global convergence, physical periodic witness, all-period exclusion or production-query change.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_hashes'}))


if __name__ == '__main__':
    main()
