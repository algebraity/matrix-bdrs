"""Exact polynomial and finite cyclic controls for the all-period amplitude proof."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def constant(v):
    return {(0, 0, 0): F(v)} if v else {}


def add(*ps):
    out = {}
    for p in ps:
        for k, v in p.items():
            out[k] = out.get(k, F(0)) + v
    return {k: v for k, v in out.items() if v}


def scale(p, s):
    return {k: v*s for k, v in p.items() if v*s}


def mul(p, q):
    out = {}
    for a, x in p.items():
        for b, y in q.items():
            k = tuple(i+j for i, j in zip(a, b))
            out[k] = out.get(k, F(0)) + x*y
    return {k: v for k, v in out.items() if v}


def power(p, n):
    out = constant(1)
    for _ in range(n):
        out = mul(out, p)
    return out


def value(p, z, c, mu):
    return sum(v*z**a*c**b*mu**d for (a, b, d), v in p.items())


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    started = now()
    one = constant(1)
    z, zi = {(1, 0, 0): F(1)}, {(-1, 0, 0): F(1)}
    c, mu = {(0, 1, 0): F(1)}, {(0, 0, 1): F(1)}
    a = add(constant(5), scale(c, -4))
    A = add(one, scale(c, 2), scale(power(c, 2), -2))
    q = add(mul(a, power(mu, 2)), scale(mul(A, mu), -2), one)
    b = scale(power(add(one, scale(c, -1)), 3), F(1, 8))
    lhs = mul(a, add(q, scale(b, -1)))
    rhs = add(power(add(mul(a, mu), scale(A, -1)), 2),
              scale(mul(add(constant(27), scale(c, 36)),
                        power(add(one, scale(c, -1)), 3)), F(1, 8)))
    assert lhs == rhs
    # Universal Laurent identity: the exact cyclic symbol's squared modulus is q(C,mu).
    C = scale(add(z, zi), F(1, 2))
    ac = add(constant(5), scale(C, -4))
    Ac = add(one, scale(C, 2), scale(power(C, 2), -2))
    qc = add(mul(ac, power(mu, 2)), scale(mul(Ac, mu), -2), one)
    L = add(z, mul(mu, zi), scale(mu, -2))
    Lstar = add(zi, mul(mu, z), scale(mu, -2))
    assert mul(L, Lstar) == qc
    delta_norm_squared = add(constant(2), scale(z, -1), scale(zi, -1))
    assert scale(power(delta_norm_squared, 3), F(1, 64)) == scale(
        power(add(one, scale(C, -1)), 3), F(1, 8))
    # Coefficientwise reduction at each finite cyclic length, without evaluating roots.
    reductions = 0
    for p in range(2, 65):
        def reduce(poly):
            out = {}
            for (ez, ec, em), coeff in poly.items():
                key = (ez % p, ec, em)
                out[key] = out.get(key, F(0)) + coeff
            return {k: v for k, v in out.items() if v}
        assert reduce(mul(L, Lstar)) == reduce(qc)
        reductions += 1
    # Finite rational sign controls supplement, but do not replace, the two-case proof.
    sign_controls = 0
    mus = [F(0), F(1, 100), F(1, 4), F(1, 2), F(99, 100), F(1), F(2), F(10)]
    for cc in [F(i, 16) for i in range(-16, 17)]:
        aa = 5-4*cc
        AA = 1+2*cc-2*cc*cc
        bb = (1-cc)**3/8
        assert aa >= 1 and 0 <= bb <= 1
        for mm in mus:
            qq = value(q, F(1), cc, mm)
            assert qq >= bb
            if cc >= -F(1, 2):
                assert 27+36*cc >= 9
                assert aa*(qq-bb) == (aa*mm-AA)**2+(27+36*cc)*(1-cc)**3/8
            else:
                assert AA < 0 and qq >= 1
            sign_controls += 1
    # Direct squared-norm controls for real zero-mean finite cyclic vectors.
    norm_controls = 0
    for p in range(2, 65):
        bases = [[int(i == 0) for i in range(p)],
                 [(-1)**i for i in range(p)],
                 [(i*i+3*i+1) % 11 for i in range(p)],
                 [min(i, p-i) for i in range(p)]]
        for base in bases:
            zz = [p*x-sum(base) for x in base]
            assert sum(zz) == 0
            norm = sum(x*x for x in zz)
            for mm in mus:
                image = [zz[(i+1) % p]-2*mm*zz[i]+mm*zz[(i-1) % p]
                         for i in range(p)]
                assert sum(x*x for x in image) >= F(64, p**6)*norm
                norm_controls += 1
    assert F(1, 8)*(F(1, 2)+1)**2 == F(9, 32)
    for p in range(2, 1001):
        sigma_squared = F(64, p**6)
        bound = (sigma_squared/2)/(p*F(9, 32)**2)
        assert bound == F(32768, 81*p**7)
        assert bound > F(400, p**8)
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/fixed_period_amplitude_gap/PROOF.md',
             'code/2xn/fixed_period_amplitude_gap/check.py',
             'proofs/2xn/six_cycle_amplitude_gap/PROOF.md',
             'proofs/2xn/bernoulli_momentum/PROOF.md',
             'proofs/2xn/bernoulli_entropy_control/PROOF.md']
    result = dict(status='PASS exact fixed-period amplitude controls',
                  started_utc=started, stopped_utc=now(),
                  arithmetic='Unbounded exact Fraction/Laurent-polynomial algebra; no floating point',
                  universal_polynomial_identities=3,
                  identity_coefficient_terms=len(lhs), finite_cyclic_reductions=reductions,
                  rational_symbol_controls=sign_controls,
                  direct_zero_mean_cyclic_norm_controls=norm_controls,
                  rational_period_constant_controls=999,
                  periods='All integer p>=2 in the analytic theorem; finite controls p2..64 and constants p2..1000',
                  squared_log_amplitude_lower='32768/(81*p^7)',
                  strict_state_ratio_lower='1+20/p^4', solver=None, solver_variables=0,
                  solver_assertions=0,
                  source_hashes={p: hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
                  scope='Finite controls support the full universal analytic Taylor/Fourier proof. No physical periodic witness, all-period exclusion, global convergence or specialized Lean binding.')
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'source_hashes'}))


if __name__ == '__main__':
    main()
