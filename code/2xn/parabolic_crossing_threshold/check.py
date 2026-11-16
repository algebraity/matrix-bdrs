"""Exact calibration of the unique parabolic crossing threshold.

No solver, cycle search, numerical root, or floating-point sign is used.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sympy as s


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    identities = 0

    def zero(v):
        nonlocal identities
        assert s.cancel(v) == 0
        identities += 1

    x,k = s.symbols('x k', positive=True)
    zero((1+k*x*x)/(1+k*x)**2-1/(1+k)-k*(x-1)**2/((1+k)*(1+k*x)**2))
    rho,A,B,C,v = s.symbols('rho A B C v', positive=True)
    H = lambda vv: x*x*B+vv*(x*x*C-rho*A)-rho*B*vv*vv
    zero(H(v)-(1-v/(x*x))*H(0)-v/(x*x)*H(x*x)-rho*B*v*(x*x-v))
    zero(H(v)-(B+v*C)*(x*x-v*rho*(A+v*B)/(B+v*C)))
    lo,hi = s.symbols('lo hi', positive=True)
    zero(hi/(1+hi*x)-lo/(1+lo*x)-(hi-lo)/((1+hi*x)*(1+lo*x)))
    zero(k*(k-1)/(1+k)**3+(1/k)*(1/k-1)/(1+1/k)**3)
    a,b,c,d,e,f = s.symbols('a b c d e f')
    zero((a*e-b*f)*c*e+(c*e-b*d)*b*f+(b*b-a*c)*e*e+(d*f-e*e)*b*b)

    def normalize(masses):
        total = sum(masses)
        return [v/total for v in masses]

    models = [
        ([Q(1,9),Q(2,3),Q(4)], [Q(2),Q(7),Q(5)]),
        ([Q(1,2),Q(100)], [Q(297),Q(101)]),
        ([Q(1,16),Q(1),Q(16)], [Q(3),Q(1),Q(3)]),
        ([Q(1,4),Q(4),Q(1,2),Q(2)], [Q(1,6),Q(1,3),Q(1,10),Q(2,5)]),
        ([Q(1,4),Q(1,4),Q(2),Q(9)], [Q(1),Q(2),Q(4),Q(3)]),
        ([Q(1,8),Q(1,2),Q(3),Q(32)], [Q(5),Q(3),Q(2),Q(7)]),
    ]
    grid = [Q(1,16),Q(1,4),Q(1,2),Q(3,4),Q(1),Q(5,4),Q(2),Q(4),Q(16)]
    balance_controls = factor_controls = ratio_derivative_controls = 0
    up_controls = down_controls = endpoint_controls = 0
    results = []
    for ratios,raw_masses in models:
        masses = normalize(raw_masses)
        pr = sum(c*k/(1+k) for c,k in zip(masses,ratios))
        qr = sum(c/(1+k) for c,k in zip(masses,ratios))
        rr = pr/qr
        signed = [c*(k-rr)/(1+k) for c,k in zip(masses,ratios)]
        assert sum(signed) == 0
        assert any(dd>0 for dd in signed) and any(dd<0 for dd in signed)
        balance_controls += 1
        j0 = sum(dd*k for dd,k in zip(signed,ratios))
        jinf = sum(dd/k for dd,k in zip(signed,ratios))
        assert j0 == sum(dd*(k-rr) for dd,k in zip(signed,ratios)) > 0
        assert jinf == sum(dd*(1/k-1/rr) for dd,k in zip(signed,ratios)) < 0
        endpoint_controls += 2

        def moments(xx):
            return [sum(c*k**power/(1+k*xx)**2 for c,k in zip(masses,ratios)) for power in range(3)]

        def step(xx,yy):
            # Raw physical response: denominator weights contain the
            # same old mass, ratio, current and previous at every column.
            weights = [c*(1+k*yy)/(1+k*xx)**2 for c,k in zip(masses,ratios)]
            return rr*sum(weights)/sum(k*w for k,w in zip(ratios,weights))

        assert step(Q(1),Q(1)) == 1
        for xx in grid:
            aa,bb,cc = moments(xx)
            assert aa*cc-bb*bb == sum(
                masses[i]*masses[j]*(ratios[i]-ratios[j])**2/
                ((1+ratios[i]*xx)**2*(1+ratios[j]*xx)**2)
                for i in range(len(ratios)) for j in range(i)) > 0
            jj = sum(dd*k/(1+k*xx)**2 for dd,k in zip(signed,ratios))
            ee = sum(c*(1+k*xx*xx)*(k-rr)/(1+k*xx)**2 for c,k in zip(masses,ratios))
            assert ee == (xx-1)**2*jj
            assert ee == (bb+xx*xx*cc)*(1-step(xx,xx*xx))
            factor_controls += 1
            pos = [(dd,k) for dd,k in zip(signed,ratios) if dd>0]
            neg = [(-dd,k) for dd,k in zip(signed,ratios) if dd<0]
            pp = sum(dd*k/(1+k*xx)**2 for dd,k in pos)
            nn = sum(dd*k/(1+k*xx)**2 for dd,k in neg)
            dp = -2*sum(dd*k*k/(1+k*xx)**3 for dd,k in pos)
            dn = -2*sum(dd*k*k/(1+k*xx)**3 for dd,k in neg)
            cross = sum(
                dh*kh/(1+kh*xx)**2 * dl*kl/(1+kl*xx)**2 *
                (-2*kh/(1+kh*xx)+2*kl/(1+kl*xx))
                for dh,kh in pos for dl,kl in neg)
            assert dp*nn-pp*dn == cross < 0
            ratio_derivative_controls += 1
            for multiple in [Q(1,16),Q(1,4),Q(1,2),Q(1),Q(2),Q(4),Q(16)]:
                yy = multiple*xx*xx
                zz = step(xx,yy)
                if jj >= 0 and zz > 1:
                    assert yy < xx*xx and yy*zz < xx*xx
                    up_controls += 1
                if jj <= 0 and zz < 1:
                    assert yy > xx*xx and yy*zz > xx*xx
                    down_controls += 1
        results.append(dict(ratios=[str(v) for v in ratios],masses=[str(v) for v in masses],
            rho=str(rr),J0=str(j0),J_infinite_scaled=str(jinf),
            J1=str(sum(dd*k/(1+k)**2 for dd,k in zip(signed,ratios)))))

    assert results[0]['rho'] == '1' and results[0]['J1'] == '0'
    assert set(models[0][0]) != {1/k for k in models[0][0]}
    assert results[2]['rho'] == '1' and results[2]['J1'] == '0'
    assert results[3]['rho'] == '3/2' and results[3]['J1'] == '0'
    negative_k,negative_c = models[1][0],normalize(models[1][1])
    neg_w = [c*(1+k*Q(1,4))/(1+k*Q(1,2))**2 for c,k in zip(negative_c,negative_k)]
    assert sum(neg_w)/sum(k*w for k,w in zip(negative_k,neg_w)) == Q(70204,67927)>1
    assert up_controls and down_controls
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/parabolic_crossing_threshold/PROOF.md',
             'code/2xn/parabolic_crossing_threshold/check.py']
    result = dict(status='PASS exact crossing-threshold calibration',
        started_utc=started, stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Exact symbolic polynomial identities and Fraction finite sums',
        universal_identities=identities, normalized_physical_models=balance_controls,
        endpoint_sign_controls=endpoint_controls, parabolic_factor_controls=factor_controls,
        strict_ratio_derivative_controls=ratio_derivative_controls,
        strict_upcross_controls=up_controls, strict_downcross_controls=down_controls,
        models=results, solver_checks=0, worker_launches=0,
        source_hashes={f:hashlib.sha256((root/f).read_bytes()).hexdigest() for f in files},
        scope='Finite same-model identities and conditional six-word exclusion. No actual cyclic tuple or global convergence conclusion.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['source_hashes','models']}))


if __name__ == '__main__':
    main()
