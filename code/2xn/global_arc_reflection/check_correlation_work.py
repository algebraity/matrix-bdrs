"""Exact algebra/binding controls for the preceding correlation-work proof.

All fixtures are declared below. There is no search, approximate root,
logarithm, integral, square root, solver or trajectory energy evaluation.
The complete analytic argument supplies the work/energy inequalities.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path

import sympy as S


def universal_identities():
    l, b, rho, n = S.symbols('l b rho n', positive=True)
    A, B, C, D = l+b*rho, b*(1+rho), l*(1+rho), b+l*rho
    psi = (A*n+B)/(C*n+D)
    chi = n*(A*D-B*C)/((A*n+B)*(C*n+D))
    sig, x, y, z = S.symbols('sig x y z')
    vals = [x, y, z]
    old = [q/(sig-(sig-1)*q) for q in vals]
    determinant = S.det(S.Matrix([[1, q, p] for q, p in zip(vals, old)]))
    vandermonde = (y-x)*(z-x)*(z-y)
    ids = {
        'positive response determinant': A*D-B*C-rho*(b-l)**2,
        'positive denominator excess': (A*n+B)*(C*n+D)-n*(A*D-B*C)
            -(A*C*n*n+2*B*C*n+B*D),
        'literal logarithmic response derivative': n*S.diff(psi, n)/psi-chi,
        'exact cross-Gram Mobius divided difference': determinant
            -sig*(sig-1)*vandermonde/S.prod(sig-(sig-1)*q for q in vals),
    }
    for name, expr in ids.items():
        assert S.cancel(expr) == 0, name
    return list(ids)


def avg(c, values):
    return sum(w*v for w, v in zip(c, values))


def cov(c, p, q):
    return avg(c, [a*b for a, b in zip(p, q)])-avg(c, p)*avg(c, q)


def cells(beta, X):
    return [q*X/(1-q+q*X) for q in beta]


def form(beta, X):
    return [1-q+q*X for q in beta]


def det3(rows):
    a, b, c = rows
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))


def mean(beta, c, X):
    L = form(beta, X)
    return sum(w*q/d for w, q, d in zip(c, beta, L))/sum(w/d for w, d in zip(c, L))


def scalar(k, c, rho, x, y):
    weights = [w*(1+a*y)/(1+a*x)**2 for a, w in zip(k, c)]
    return rho*sum(weights)/sum(a*w for a, w in zip(k, weights))


def correlation_control(c, base, other, sigma, counts):
    vp, vq, cc = cov(c, base, base), cov(c, other, other), cov(c, base, other)
    assert min(vp, vq, cc) > 0 and cc*cc <= vp*vq
    p = avg(c, base)
    assert cc <= p*(1-p)
    q2 = [x*x for x in other]
    kk = vq*cov(c, base, q2)-cc*cov(c, other, q2)
    matrix = [[F(1), avg(c, other), avg(c, q2)],
              [avg(c, other), avg(c, q2), avg(c, [x**3 for x in other])],
              [avg(c, base), avg(c, [x*y for x, y in zip(base, other)]),
               avg(c, [x*y*y for x, y in zip(base, other)])]]
    assert det3(matrix) == kk
    triple_sum = F(0)
    for ids in combinations(range(len(c)), 3):
        qq = [other[i] for i in ids]
        pp = [base[i] for i in ids]
        vdm = (qq[1]-qq[0])*(qq[2]-qq[0])*(qq[2]-qq[1])
        left = det3([[F(1), q, p] for q, p in zip(qq, pp)])
        denominator = F(1)
        for q in qq:
            denominator *= sigma-(sigma-1)*q
        assert denominator > 0
        assert left == sigma*(sigma-1)*vdm/denominator
        right = det3([[F(1), q, q*q] for q in qq])
        assert right == vdm
        triple_sum += c[ids[0]]*c[ids[1]]*c[ids[2]]*left*right
        counts['triple_determinants'] += 1
    assert triple_sum == kk
    if len(c) >= 3 and sigma != 1:
        assert kk*(sigma-1) > 0
    else:
        assert kk == 0
    counts['correlation_derivative_controls'] += 1
    return vp, vq, cc


def one_control(beta, c, X, R, S_out, counts):
    assert sum(c) == 1 and min(c) > 0
    lx = form(beta, X)
    ax = sum(w/d**2 for w, d in zip(c, lx))
    bx = sum(w*q/d**2 for w, q, d in zip(c, beta, lx))
    cx = sum(w*q*q/d**2 for w, q, d in zip(c, beta, lx))
    gx = ax*cx-bx*bx
    m = mean(beta, c, R)
    y_chart = (bx-m*ax)/(m*bx-cx)
    Y = 1+y_chart
    assert 1 < min(X, R, Y, S_out) < max(X, R, Y, S_out) < 64
    assert (R-X)*(Y-X) < 0
    assert min(R, Y) < S_out < max(R, Y)
    ly, lr = form(beta, Y), form(beta, R)
    extrap = [w*y/x**2 for w, x, y in zip(c, lx, ly)]
    normalizer = sum(extrap)
    assert sum(a*q for a, q in zip(extrap, beta))/normalizer == m
    tilt_raw = [a*r for a, r in zip(extrap, lr)]
    tilt = [a/sum(tilt_raw) for a in tilt_raw]
    pr, py, ps = cells(beta, R), cells(beta, Y), cells(beta, S_out)
    assert avg(tilt, pr) == avg(c, pr)

    vr, vy, cry = correlation_control(c, pr, py, Y/R, counts)
    vr2, vs, crs = correlation_control(c, pr, ps, S_out/R, counts)
    assert vr == vr2
    assert crs*crs*vy >= cry*cry*vs  # squared correlation ordering
    tilted_cov = cov(tilt, pr, py)
    assert 0 < tilted_cov <= cry
    a_lag_sq = tilted_cov*tilted_cov/(vr*vy)

    low, high = F(1), F(64)
    n = (1-m)/m
    rho = (S_out-1)*(high+low*n)/((1+n)*(high-low*S_out))
    A, B, C, D = low+high*rho, high*(1+rho), low*(1+rho), high+low*rho
    assert rho > 0
    assert (A*n+B)/(C*n+D) == S_out
    determinant = A*D-B*C
    assert determinant == rho*(high-low)**2 > 0
    chi = n*determinant/((A*n+B)*(C*n+D))
    assert 0 < chi < 1
    p = avg(c, pr)
    assert n == R*(1-p)/p
    diagonal_arc_sq = chi*chi*vr*vs/(p*p*(1-p)**2)
    assert diagonal_arc_sq*a_lag_sq <= chi*chi < 1

    physical = lambda W: (W-1)/(high-low*W)
    k = [low+(high-low)*q for q in beta]
    x, y, reflected, out = map(physical, [X, Y, R, S_out])
    assert min(k+[x, y, reflected, out]) > 0
    assert scalar(k, c, rho, x, y) == out
    assert scalar(k, c, rho, reflected, reflected) == out

    # Independent raw chart derivative, squared to avoid square roots.
    U = low*(1+rho)+(high-low)*m
    abs_endpoint_lag = Y/S_out*(high-low)**2*rho*gx/(U*U*normalizer**2)
    actual_arc_lag_sq = vs/vy*abs_endpoint_lag**2
    assert actual_arc_lag_sq == diagonal_arc_sq*a_lag_sq
    counts['ordered_same_model_controls'] += 1
    counts['literal_positive_scalar_bindings'] += 2
    if len(c) == 2:
        assert a_lag_sq == 1
        counts['two_class_equality_guards'] += 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    identities = universal_identities()
    models = [
        ([F(0), F(1)], [F(2, 7), F(5, 7)]),
        ([F(0), F(1, 3), F(1)], [F(1, 5), F(3, 10), F(1, 2)]),
        ([F(0), F(1, 8), F(1, 3), F(3, 4), F(1)],
         [F(j, 15) for j in [1, 2, 3, 4, 5]]),
    ]
    counts = {s: 0 for s in ['ordered_same_model_controls',
        'correlation_derivative_controls', 'triple_determinants',
        'literal_positive_scalar_bindings', 'two_class_equality_guards']}
    for beta, c in models:
        for X in map(F, [2, 4, 8]):
            for factor in [F(99, 100), F(101, 100)]:
                R = X*factor
                lx = form(beta, X)
                ax = sum(w/d**2 for w, d in zip(c, lx))
                bx = sum(w*q/d**2 for w, q, d in zip(c, beta, lx))
                cx = sum(w*q*q/d**2 for w, q, d in zip(c, beta, lx))
                m = mean(beta, c, R)
                Y = 1+(bx-m*ax)/(m*bx-cx)
                for mix in [F(1, 4), F(3, 4)]:
                    S_out = mix*R+(1-mix)*Y
                    one_control(beta, c, X, R, S_out, counts)
    root = Path(__file__).resolve().parents[3]
    paths = ['proofs/2xn/global_arc_reflection/CORRELATION_AND_EXCURSION_WORK.md',
             'code/2xn/global_arc_reflection/check_correlation_work.py',
             'proofs/2xn/global_arc_reflection/PROOF.md',
             'proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md']
    out = {'status': 'PASS exact correlation/work algebra and SAME-map controls',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Exact symbolic rational identities and unbounded Fraction; no approximate transcendental evaluation',
        'universal_identities': identities, 'models': len(models), 'counts': counts,
        'sympy_version': S.__version__, 'solver_calls': 0, 'quadrature_calls': 0,
        'numerical_root_solves': 0, 'trajectory_or_energy_sign_tests': 0,
        'source_hashes': {s: sha256((root/s).read_bytes()).hexdigest() for s in paths},
        'scope': 'Finite algebra/binding controls for the preceding full analytic correlation monotonicity, coupled ordered lag bound and outward/crossing implicit-energy laws. No finite-sample universal inference, inward work budget or global unequal-row convergence.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
