"""Exact mass decomposition and actual common-root map averaging controls.

No solver, orbit search, energy probe or convergence claim.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def parts(k, c, x, y):
    n = sum(m*(1+a*y)/(1+a*x)**2 for a, m in zip(k, c))
    d = sum(m*a*(1+a*y)/(1+a*x)**2 for a, m in zip(k, c))
    assert n > 0 and d > 0
    return n, d


def rho_at(k, c, star):
    return star*sum(m*a/(1+a*star) for a, m in zip(k, c))/sum(m/(1+a*star) for a, m in zip(k, c))


def decompose(k, c, rho, star):
    h = [(a*star-rho)/(1+a*star) for a in k]
    assert sum(m*a for m, a in zip(c, h)) == 0
    low = [i for i, a in enumerate(h) if a < 0]
    high = [i for i, a in enumerate(h) if a > 0]
    zero = [i for i, a in enumerate(h) if a == 0]
    components = []
    if low or high:
        assert low and high
        a = {i: -c[i]*h[i] for i in low}
        b = {j: c[j]*h[j] for j in high}
        total = sum(a.values())
        assert total == sum(b.values()) > 0
        for i in low:
            for j in high:
                tau = a[i]*b[j]/total
                comp = [F(0)]*len(k)
                comp[i], comp[j] = tau/(-h[i]), tau/h[j]
                assert comp[i] > 0 and comp[j] > 0
                assert comp[i]*h[i]+comp[j]*h[j] == 0
                assert k[i] < rho/star < k[j]
                components.append(comp)
    else:
        assert len(zero) == len(k)
    for i in zero:
        comp = [F(0)]*len(k)
        comp[i] = c[i]
        components.append(comp)
    assert components
    assert [sum(comp[i] for comp in components) for i in range(len(k))] == c
    return components


def matmul(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def local_derivatives(k, c, rho):
    x = y = F(1)
    n, d = parts(k, c, x, y)
    nx = -2*sum(m*a*(1+a*y)/(1+a*x)**3 for a, m in zip(k, c))
    dx = -2*sum(m*a*a*(1+a*y)/(1+a*x)**3 for a, m in zip(k, c))
    ny = sum(m*a/(1+a*x)**2 for a, m in zip(k, c))
    dy = sum(m*a*a/(1+a*x)**2 for a, m in zip(k, c))
    assert rho*n/d == 1
    return rho*(nx*d-n*dx)/d**2, rho*(ny*d-n*dy)/d**2


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', required=True, type=Path)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    fixtures = [
        ([F(3)]*3, [F(1,7),F(2,7),F(4,7)]),
        ([F(1,4),F(1),F(4)], [F(2,7),F(3,7),F(2,7)]),
        ([F(1,8),F(1,2),F(2),F(8)], [F(i,10) for i in range(1,5)]),
        ([F(1,4),F(1,4),F(2),F(8)], [F(i,5) for i in [1,2,3,4]]),
        ([F(2)**a for a in [-28,-31,13,34,25]], [F(i,4195377) for i in [16,4194304,1,1024,32]]),
        ([F(2)**a for a in [27,22,18,53,-2]], [F(i,68736352257) for i in [1,2**16,2**36,2**24,2**15]]),
    ]
    records, balance_controls, transitions = [], 0, 0
    for k, c in fixtures:
        assert min(k+c) > 0
        for star in [F(1),F(1,7),F(13,2)]:
            rho = rho_at(k,c,star)
            components = decompose(k,c,rho,star)
            for comp in components:
                support = [i for i, m in enumerate(comp) if m]
                assert 1 <= len(support) <= 2
                kk, cc = [k[i] for i in support], [comp[i] for i in support]
                n, d = parts(kk,cc,star,star)
                assert rho*n/d == star
                balance_controls += 1
            for x,y in [(F(1),F(2)),(F(2),F(1)),(F(2)**-20,F(2)**-26),(F(8),F(2)),(star,2*star)]:
                n,d = parts(k,c,x,y)
                ns, ds, fs = [], [], []
                for comp in components:
                    support = [i for i, m in enumerate(comp) if m]
                    nn,dd = parts([k[i] for i in support],[comp[i] for i in support],x,y)
                    ns.append(nn); ds.append(dd); fs.append(rho*nn/dd)
                assert sum(ns) == n and sum(ds) == d
                weights = [dd/d for dd in ds]
                assert min(weights) > 0 and sum(weights) == 1
                value = rho*n/d
                assert sum(w*f for w,f in zip(weights,fs)) == value
                assert min(fs) <= value <= max(fs)
                transitions += 1
            records.append({'ratios':[str(a) for a in k],'mass_total':str(sum(c)),
                            'chosen_fixed_point':str(star),'rho_recalibrated':str(rho),
                            'positive_components':len(components)})
    slopes = []
    for a, expected in [(F(1,19),F(81,100)),(F(9,11),F(1,100))]:
        mu = ((1-a)/(1+a))**2
        assert mu == expected
        fx,fy = local_derivatives([a,1/a],[F(1,2)]*2,F(1))
        assert (fx,fy) == (2*mu,-mu)
        slopes.append([[2*mu,-mu],[F(1),F(0)]])
    product = matmul(matmul(slopes[0],slopes[0]),slopes[1])
    trace = product[0][0]+product[1][1]
    det = product[0][0]*product[1][1]-product[0][1]*product[1][0]
    assert trace == -F(80757,62500)
    assert det == F(6561,1000000)
    assert 1+trace+det == -F(285551,1000000) < 0
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/balanced_two_atom_decomposition/PROOF.md',
             'code/2xn/balanced_two_atom_decomposition/check.py']
    out = {'status':'PASS exact balanced two-atom decomposition controls',
           'started_utc':start,'stopped_utc':now(), 'arithmetic':'Exact unbounded Fraction arithmetic',
           'fixtures':len(records),'balanced_component_controls':balance_controls,
           'actual_map_convex_identities':transitions,
           'switched_trace':str(trace),'switched_determinant':str(det),
           'switched_characteristic_at_minus_one':str(1+trace+det),
           'records':records,'solver':None,'solver_variables':0,'solver_assertions':0,
           'source_hashes':{p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
           'scope':'Exact pointwise decomposition and local common-quadratic obstruction only. No actual switched orbit, original failure, full-orbit comparison or global convergence claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in ['records','source_hashes']}))


if __name__ == '__main__':
    main()
