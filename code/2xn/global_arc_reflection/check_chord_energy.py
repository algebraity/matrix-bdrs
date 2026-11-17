"""Exact TP2/physical-binding controls for the preceding global chord proof.

The controls below are a fixed declared list. This does not evaluate the
new energy, integrate a curve, solve a root, search a trajectory, or use
floating-point or approximate transcendental arithmetic. The universal
convergence argument is the full separately reviewed analytic proof.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path

import sympy as S


def det3(a):
    return (a[0][0]*(a[1][1]*a[2][2]-a[1][2]*a[2][1])
            -a[0][1]*(a[1][0]*a[2][2]-a[1][2]*a[2][0])
            +a[0][2]*(a[1][0]*a[2][1]-a[1][1]*a[2][0]))


def coefficient(x, y):
    return [[F(1), x+y-2, (x-1)*(y-1)],
            [F(0), x, x*(y-1)], [F(0), y, y*(x-1)]]


def avg(c, values):
    return sum(w*v for w, v in zip(c, values))


def cov(c, p, q):
    return avg(c, [a*b for a, b in zip(p, q)])-avg(c, p)*avg(c, q)


def forms(beta, x):
    return [1+(x-1)*b for b in beta]


def cells(beta, x):
    return [x*b/l for b, l in zip(beta, forms(beta, x))]


def mean(beta, c, x):
    lx = forms(beta, x)
    return sum(w*b/l for w, b, l in zip(c, beta, lx))/sum(w/l for w, l in zip(c, lx))


def scalar(k, c, rho, x, y):
    weights = [w*(1+a*y)/(1+a*x)**2 for a, w in zip(k, c)]
    return rho*sum(weights)/sum(a*w for a, w in zip(k, weights))


def universal_identities():
    x, y, t = S.symbols('x y t')
    bx = S.Matrix([[1, x+y-2, (x-1)*(y-1)],
                   [0, x, x*(y-1)], [0, y, y*(x-1)]])
    l1, l2 = 1+(x-1)*t, 1+(y-1)*t
    basis = bx*S.Matrix([1, t, t*t])
    p, q, aa, bb, cc, dd = S.symbols('p q aa bb cc dd')
    cross = S.Matrix([[1, p, q], [aa, bb, cc], [dd, x, y]])
    schur = (bb-aa*p)*(y-dd*q)-(cc-aa*q)*(x-dd*p)
    l, b, rho, m, out = S.symbols('l b rho m out')
    delta = b-l
    chosen_rho = (out-1)*(l+delta*m)/(b-l*out)
    am, bm, cm, lag = S.symbols('am bm cm lag')
    raw_mean = (bm+lag*cm)/(am+lag*bm)
    response = 1+delta*rho/(l*(1+rho)+delta*raw_mean)
    u = l*(1+rho)+delta*raw_mean
    raw_derivative = -delta**2*rho*(am*cm-bm**2)/(u**2*(am+lag*bm)**2)
    vr, vy, vs, vz, chi, cvt, cvs, pp = S.symbols('vr vy vs vz chi cvt cvs pp')
    dprime_sq = chi**2*vr*vs/(pp**2*(1-pp)**2)
    a_sq = cvt**2/(vr*vy)
    kernel_sq = cvs**2/(vz*vs)
    xr, xs, xq, tangent = S.symbols('xr xs xq tangent')
    ids = {
        'coefficient determinant': bx.det()-x*y*(x-y),
        'basis mass row': basis[0]-l1*l2,
        'basis first probability row': basis[1]-x*t*l2,
        'basis second probability row': basis[2]-y*t*l1,
        'mass-one Schur covariance determinant': cross.det()-schur,
        'literal output rho solution': 1+delta*chosen_rho/(l*(1+chosen_rho)+delta*m)-out,
        'raw positive-lag derivative': S.diff(response, lag)-raw_derivative,
        'new kernel-weighted product square cancellation': dprime_sq*a_sq*kernel_sq
             -chi**2*cvt**2*cvs**2/(pp**2*(1-pp)**2*vy*vz),
        'matching chord force and kinetic derivative':
             (xr-xs)*tangent+(xs-xq)*tangent-(xr-xq)*tangent,
    }
    for name, expr in ids.items():
        assert S.cancel(expr) == 0, name
    return list(ids)


def tp2_control(beta, c, x1, x2, y1, y2, counts):
    assert 0 < x1 <= x2 and 0 < y1 <= y2
    lx1, lx2, ly1, ly2 = [forms(beta, x) for x in (x1, x2, y1, y2)]
    weights = [w/(a*b*d*e) for w, a, b, d, e in zip(c, lx1, lx2, ly1, ly2)]
    assert min(weights) > 0
    moments = [sum(w*b**n for w, b in zip(weights, beta)) for n in range(5)]
    h = [[moments[i+j] for j in range(3)] for i in range(3)]
    hankel = det3(h)
    triple_sum = F(0)
    for i, j, k in combinations(range(len(c)), 3):
        vdm = (beta[j]-beta[i])*(beta[k]-beta[i])*(beta[k]-beta[j])
        triple_sum += weights[i]*weights[j]*weights[k]*vdm**2
        counts['Hankel_triple_terms'] += 1
    assert hankel == triple_sum >= 0
    ps = [cells(beta, x) for x in (x1, x2, y1, y2)]
    left_basis = [[F(1)]*len(c), ps[0], ps[1]]
    right_basis = [[F(1)]*len(c), ps[2], ps[3]]
    cross = [[avg(c, [a*b for a, b in zip(f, g)]) for g in right_basis] for f in left_basis]
    ax, ay = coefficient(x1, x2), coefficient(y1, y2)
    reconstructed = [[sum(ax[i][a]*h[a][b]*ay[j][b] for a in range(3) for b in range(3))
                      for j in range(3)] for i in range(3)]
    assert reconstructed == cross
    minor = cov(c, ps[0], ps[2])*cov(c, ps[1], ps[3])-cov(c, ps[0], ps[3])*cov(c, ps[1], ps[2])
    factor = x1*x2*y1*y2*(x2-x1)*(y2-y1)*hankel
    assert minor == det3(cross) == det3(ax)*det3(ay)*hankel == factor >= 0
    if len(set(beta)) >= 3 and x1 < x2 and y1 < y2:
        assert minor > 0
        counts['strict_TP2_controls'] += 1
    else:
        assert minor == 0
        counts['zero_minor_guards'] += 1
    counts['TP2_quadruples'] += 1


def literal_original_binding(k, c, rho, x, y, expected, counts):
    profile = lambda t: [w/(1+a*t) for a, w in zip(k, c)]
    qx, qy = profile(x), profile(y)
    rows = [rho/(1+rho), 1/(1+rho)]
    kernel = [k[:], [F(1)]*len(k)]
    matrix = [[x*kernel[0][j]*qx[j] for j in range(len(k))], qx[:]]
    aux = [a/b for a, b in zip(qx, qy)]
    assert [sum(matrix[i][j] for i in range(2)) for j in range(len(k))] == c
    raw_row = [rows[i]/sum(matrix[i][j]*aux[j] for j in range(len(k))) for i in range(2)]
    raw_col = [c[j]/sum(matrix[i][j]*raw_row[i] for i in range(2)) for j in range(len(k))]
    next_matrix = [[raw_row[i]*matrix[i][j]*raw_col[j] for j in range(len(k))] for i in range(2)]
    assert x*raw_row[0]/raw_row[1] == expected
    qe = profile(expected)
    assert next_matrix == [[expected*kernel[0][j]*qe[j] for j in range(len(k))], qe]
    assert min(aux+raw_row+raw_col+[a for row in next_matrix for a in row]) > 0
    counts['literal_original_updates'] += 1


def matched_control(beta, c, x, reflected, output_factor, z_factor, counts, bind_original):
    lx, lr = forms(beta, x), forms(beta, reflected)
    am = sum(w/l**2 for w, l in zip(c, lx))
    bm = sum(w*b/l**2 for w, b, l in zip(c, beta, lx))
    cm = sum(w*b*b/l**2 for w, b, l in zip(c, beta, lx))
    gt = am*cm-bm*bm
    assert gt > 0
    m = mean(beta, c, reflected)
    assert m*bm-cm != 0
    lag = 1+(bm-m*am)/(m*bm-cm)
    out = x+output_factor*(reflected-x)
    z = x+z_factor*(reflected-x)
    assert 1 < min(x, reflected, lag, out, z) <= max(x, reflected, lag, out, z) < 64
    assert (reflected-x)*(lag-x) < 0
    assert (out-x)*(reflected-x) > 0
    ly = forms(beta, lag)
    extrap = [w*y/l**2 for w, y, l in zip(c, ly, lx)]
    normalizer = sum(extrap)
    assert sum(a*b for a, b in zip(extrap, beta))/normalizer == m
    raw_tilt = [a*r for a, r in zip(extrap, lr)]
    tilt = [a/sum(raw_tilt) for a in raw_tilt]
    pr, py, ps, pz = [cells(beta, t) for t in (reflected, lag, out, z)]
    assert avg(tilt, pr) == avg(c, pr)
    vr, vy, vs, vz = [cov(c, p, p) for p in (pr, py, ps, pz)]
    assert min(vr, vy, vs, vz) > 0
    cry, crs, czy, czs = cov(c, pr, py), cov(c, pr, ps), cov(c, pz, py), cov(c, pz, ps)
    tilted = cov(tilt, pr, py)
    pp = avg(c, pr)
    assert 0 < tilted <= cry and min(crs, czy, czs) > 0
    chain = [tilted*czs, cry*czs, crs*czy, pp*(1-pp)*czy]
    assert 0 < chain[0] <= chain[1] <= chain[2] <= chain[3]

    low, high = F(1), F(64)
    width = high-low
    rho = (out-1)*(low+width*m)/(high-low*out)
    assert rho > 0
    aa, bb, cc, dd = low+high*rho, high*(1+rho), low*(1+rho), high+low*rho
    n = (1-m)/m
    determinant = aa*dd-bb*cc
    assert determinant == rho*width**2 > 0
    assert (aa*n+bb)/(cc*n+dd) == out
    chi = n*determinant/((aa*n+bb)*(cc*n+dd))
    rate = determinant/(aa*dd+bb*cc)
    assert 0 < chi <= rate < 1
    assert chi**2*chain[0]**2 <= rate**2*chain[3]**2

    a_lag_sq = tilted**2/(vr*vy)
    diagonal_sq = chi**2*vr*vs/(pp**2*(1-pp)**2)
    new_integrand_sq = diagonal_sq*a_lag_sq*czs**2/(vz*vs)
    assert new_integrand_sq <= rate**2*czy**2/(vz*vy)
    u = low*(1+rho)+width*m
    raw_log_lag = lag/out*width**2*rho*gt/(u*u*normalizer**2)
    actual_arc_lag_sq = vs/vy*raw_log_lag**2
    assert actual_arc_lag_sq == diagonal_sq*a_lag_sq

    physical = lambda w: (w-1)/(high-low*w)
    k = [low+width*b for b in beta]
    raw_x, raw_y, raw_r, raw_s = map(physical, (x, lag, reflected, out))
    assert min(k+[raw_x, raw_y, raw_r, raw_s]) > 0
    assert scalar(k, c, rho, raw_x, raw_y) == raw_s
    assert scalar(k, c, rho, raw_r, raw_r) == raw_s
    if bind_original:
        literal_original_binding(k, c, rho, raw_x, raw_y, raw_s, counts)
    counts['matched_same_model_controls'] += 1
    counts['raw_positive_scalar_bindings'] += 2
    counts['new_weighted_speed_controls'] += 1
    counts['raw_derivative_square_controls'] += 1
    if output_factor > 1:
        counts['inward_beyond_matched_output_controls'] += 1
    else:
        counts['between_current_and_matched_output_controls'] += 1
    counts['positive_speed_controls' if reflected > x else 'negative_speed_controls'] += 1
    if len(set(beta)) == 2:
        assert a_lag_sq == 1
        counts['two_class_reflection_equalities'] += 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'preserve every existing execution receipt'
    started = datetime.now(timezone.utc).isoformat()
    identities = universal_identities()
    models = [
        ([F(0), F(1)], [F(2, 7), F(5, 7)]),
        ([F(0), F(1, 3), F(1)], [F(1, 5), F(3, 10), F(1, 2)]),
        ([F(0), F(1, 8), F(1, 3), F(3, 4), F(1)], [F(j, 15) for j in (1, 2, 3, 4, 5)]),
        ([F(0), F(1, 3), F(1, 3), F(1)], [F(j, 10) for j in (1, 2, 3, 4)]),
    ]
    quadruples = [tuple(map(F, q)) for q in [(2, 3, 4, 6), (3, 8, 2, 5),
                    (2, 2, 5, 9), (2, 7, 5, 5)]]
    quadruples += [(F(3, 4), F(3, 2), F(1, 2), F(2)), (F(1, 8), F(12), F(1, 5), F(9))]
    keys = ['TP2_quadruples', 'Hankel_triple_terms', 'strict_TP2_controls',
            'zero_minor_guards', 'matched_same_model_controls', 'raw_positive_scalar_bindings',
            'new_weighted_speed_controls', 'raw_derivative_square_controls',
            'inward_beyond_matched_output_controls', 'between_current_and_matched_output_controls',
            'positive_speed_controls', 'negative_speed_controls',
            'two_class_reflection_equalities', 'literal_original_updates', 'constant_ratio_guards']
    counts = dict.fromkeys(keys, 0)
    for beta, c in models:
        assert min(c) > 0 and sum(c) == 1 and min(beta) == 0 and max(beta) == 1
        for q in quadruples:
            tp2_control(beta, c, *q, counts)
        for x in map(F, (4, 8)):
            for factor in (F(99, 100), F(101, 100)):
                reflected = factor*x
                for output_factor in (F(1, 2), F(2)):
                    for z_factor in (F(0), F(1, 2), F(1)):
                        bind = (x == 4 and factor == F(101, 100)
                                and output_factor == 2 and z_factor == F(1, 2))
                        matched_control(beta, c, x, reflected, output_factor, z_factor, counts, bind)
    for k, c in [([F(3)], [F(1)]), ([F(3)]*3, [F(1, 6), F(1, 3), F(1, 2)])]:
        for x, y in [(F(1, 4), F(5)), (F(9), F(2, 7))]:
            for rho in (F(1, 3), F(7)):
                assert scalar(k, c, rho, x, y) == rho/3
                counts['constant_ratio_guards'] += 1
    root = Path(__file__).resolve().parents[3]
    paths = ['proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md',
             'proofs/2xn/global_arc_reflection/CHORD_TP2_BINDING_ROUTE.md',
             'code/2xn/global_arc_reflection/check_chord_energy.py',
             'proofs/2xn/global_arc_reflection/PROOF.md',
             'proofs/2xn/global_arc_reflection/CORRELATION_AND_EXCURSION_WORK.md',
             'proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md']
    result = {'status': 'PASS exact chord TP2 and SAME-physical binding controls',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Exact symbolic rational algebra and unbounded Fraction; no approximate transcendental arithmetic',
        'models': len(models), 'universal_identities': identities, 'counts': counts,
        'sympy_version': S.__version__, 'solver_calls': 0, 'quadrature_calls': 0,
        'numerical_root_solves': 0, 'trajectory_or_energy_sign_tests': 0,
        'source_hashes': {p: sha256((root/p).read_bytes()).hexdigest() for p in paths},
        'scope': 'Finite algebra and original-binding controls for the separately reviewed universal chord-force Lyapunov proof. Includes actual inward output beyond the matched input, repeated and two classes, constant ratios and literal positive original updates. This is not an energy evaluation or substitute for the universal analytic proof/future complete Lean binding.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
