"""One declared exact mixed-row/rank-two chord binding calibration.

No energy, logarithm, square root, integral, numerical root, trajectory
search, solver or floating-point arithmetic is evaluated. Universal
convergence is supplied by the preceding independently reviewed proof.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path

import sympy as S


def avg(c, x):
    return sum(a*b for a, b in zip(c, x))


def cov(c, x, y):
    return avg(c, [a*b for a, b in zip(x, y)])-avg(c, x)*avg(c, y)


def column_map(k, r, c, q):
    row = [a/sum(b*d for b, d in zip(line, q)) for a, line in zip(r, k)]
    return [c[j]/sum(row[i]*k[i][j] for i in range(len(r))) for j in range(len(c))]


def row_response(model, m):
    a, b, r = model['A'], model['B'], model['r']
    den = [x+y*m for x, y in zip(a, b)]
    assert min(den) > 0
    u = sum(w*x/d for w, x, d in zip(r, a, den))
    v = sum(w*y/d for w, y, d in zip(r, b, den))
    up = -sum(w*x*y/d**2 for w, x, y, d in zip(r, a, b, den))
    vp = -sum(w*y*y/d**2 for w, y, d in zip(r, b, den))
    derivative = (vp*u-v*up)/(u*u)
    assert min(u, v) > 0 and derivative < 0
    return u, v, v/u, derivative


def universal_identities():
    a, bb, l, b, v, phi, phip = S.symbols('a bb l b v phi phip')
    delta = b-l
    lam = delta*bb/(a+l*bb)
    den = a+bb*(l+delta*v)
    w = (1+b*phi)/(1+l*phi)
    big_l = delta/l
    ai, bi, ah, bh, k1, k2 = S.symbols('ai bi ah bh k1 k2')
    u, vv = S.symbols('u vv')
    ids = {
        'row affine denominator lambda factorization': den-(a+l*bb)*(1+lam*v),
        'row lower-endpoint response': (a+l*bb)/den-1/(1+lam*v),
        'row upper-endpoint response': (a+b*bb)/den-(1+lam)/(1+lam*v),
        'literal mixed quotient output': (u+b*vv)/(u+l*vv)-(1+b*vv/u)/(1+l*vv/u),
        'independent mixed log-output derivative': S.diff(w, phi)/w*delta*phip
              -delta**2*phip/((1+b*phi)*(1+l*phi)),
        'coarser strict response rate': big_l/(1+big_l)-delta/b,
        'last response bound positive remainder': big_l/(1+big_l)-big_l*v/(1+big_l*v)
              -big_l*(1-v)/((1+big_l)*(1+big_l*v)),
        'physical two-by-two rank minor': (ai+bi*k1)*(ah+bh*k2)
              -(ai+bi*k2)*(ah+bh*k1)-(ai*bh-ah*bi)*(k2-k1),
    }
    for name, expr in ids.items():
        assert S.cancel(expr) == 0, name
    return list(ids)


def make_model(a, b, k, weights, total, raw_row, gauge, counts):
    a, b, k, raw_row, gauge = [list(map(F, x)) for x in (a, b, k, raw_row, gauge)]
    weights = list(map(F, weights))
    total = F(total)
    c = [total*w/sum(weights) for w in weights]
    assert len(a) == len(b) == len(raw_row) and len(k) == len(c) == len(gauge)
    assert min(k+c+raw_row+gauge) > 0 and min(a+b) >= 0
    assert all(x+y > 0 for x, y in zip(a, b))
    ia = next(i for i in range(len(a)) if a[i] > 0 and b[i] == 0)
    ib = next(i for i in range(len(a)) if a[i] == 0 and b[i] > 0)
    low, high = min(k), max(k)
    assert 0 < low < high
    ua, va = avg(a, raw_row), avg(b, raw_row)
    astar, xstar = [x/ua for x in raw_row], va/ua
    qstar = [w/(1+t*xstar) for w, t in zip(c, k)]
    wstar, d1 = sum(qstar), avg(k, qstar)
    r = [z*(x*wstar+y*d1) for z, x, y in zip(astar, a, b)]
    assert min(r) > 0 and sum(r) == sum(c) == total
    khat = [[x+y*t for t in k] for x, y in zip(a, b)]
    kernel = [[x*d for x, d in zip(line, gauge)] for line in khat]
    j0, j1 = k.index(low), k.index(high)
    minor = khat[ia][j0]*khat[ib][j1]-khat[ia][j1]*khat[ib][j0]
    assert minor == a[ia]*b[ib]*(high-low) > 0
    model = dict(A=a, B=b, k=k, c=c, r=r, gauge=gauge, Khat=khat, K=kernel,
                 low=low, high=high, total=total, astar=astar, xstar=xstar, qstar=qstar)
    u, vv, phi, _ = row_response(model, d1/wstar)
    assert u == wstar and vv == wstar*xstar and phi == xstar
    assert column_map(khat, r, c, qstar) == qstar
    factors = [ri/(wstar*(x+y*d1/wstar)) for ri, x, y in zip(r, a, b)]
    assert factors == astar
    bstar = [q/d for q, d in zip(qstar, gauge)]
    balanced = [[astar[i]*kernel[i][j]*bstar[j] for j in range(len(k))] for i in range(len(a))]
    assert [sum(line) for line in balanced] == r
    assert [sum(balanced[i][j] for i in range(len(a))) for j in range(len(k))] == c
    counts['fixed_profiles_and_both_original_marginals'] += 1
    counts['exact_rank_two_minors'] += 1
    return model


def chi_control(model, v, counts):
    low, high = model['low'], model['high']
    delta, big_l = high-low, (high-low)/low
    m = low+delta*v
    a, b, r = model['A'], model['B'], model['r']
    lam = [delta*y/(x+low*y) for x, y in zip(a, b)]
    assert min(lam) == 0 and max(lam) == big_l
    aa = [w/(1+t*v) for w, t in zip(r, lam)]
    gg = [w*(1+t)/(1+t*v) for w, t in zip(r, lam)]
    h, j = sum(aa), sum(gg)
    alpha, gamma = [x/h for x in aa], [x/j for x in gg]
    obs = [t/(1+t*v) for t in lam]
    assert sum(alpha) == sum(gamma) == 1
    ea, eb = avg(alpha, obs), avg(gamma, obs)
    difference = eb-ea
    tilt = [1+t for t in lam]
    assert difference == cov(alpha, obs, tilt)/avg(alpha, tilt) > 0
    upper = big_l/(1+big_l*v)
    assert 0 <= min(obs) and max(obs) <= upper and difference <= upper
    chi = v*(1-v)*difference
    rate = delta/high
    assert 0 < chi <= v*(1-v)*upper <= v*upper <= rate < 1
    u, vv, phi, derivative = row_response(model, m)
    endpoint = (1+high*phi)/(1+low*phi)
    assert h == u+low*vv and j == u+high*vv
    assert endpoint == j/h
    raw_log_derivative = delta**2*derivative/((1+high*phi)*(1+low*phi))
    assert raw_log_derivative == -difference
    counts['mixed_chi_controls'] += 1
    counts['independent_Phi_derivative_controls'] += 1
    return m, phi, derivative, chi, endpoint


def global_endpoint_control(model, x, counts):
    low, high, c = model['low'], model['high'], model['c']
    delta = high-low
    cp = [w/model['total'] for w in c]
    beta = [(t-low)/delta for t in model['k']]
    lx = [1+(x-1)*t for t in beta]
    assert min(lx) > 0
    hc = sum(w/l for w, l in zip(cp, lx))
    mean_beta = sum(w*t/l for w, t, l in zip(cp, beta, lx))/hc
    assert 0 < mean_beta < 1
    m, phi, derivative, chi, endpoint = chi_control(model, mean_beta, counts)
    w = [cj/l for cj, l in zip(c, lx)]
    assert m == avg(model['k'], w)/sum(w)
    u, _, _, _ = row_response(model, m)
    expected = [sum(w)/u*cj/(1+t*phi) for cj, t in zip(c, model['k'])]
    output = column_map(model['Khat'], model['r'], c, w)
    assert output == expected
    raw_input = [a/d for a, d in zip(w, model['gauge'])]
    assert column_map(model['K'], model['r'], c, raw_input) == [a/d for a, d in zip(output, model['gauge'])]
    p = [x*t/l for t, l in zip(beta, lx)]
    ls = [1+(endpoint-1)*t for t in beta]
    pout = [endpoint*t/l for t, l in zip(beta, ls)]
    pp, variance = avg(cp, p), cov(cp, p, p)
    cc = cov(cp, p, pout)
    assert 0 < pp < 1 and variance > 0 and 0 < cc <= pp*(1-pp)
    aa = sum(w/l**2 for w, l in zip(cp, lx))
    bb = sum(w*t/l**2 for w, t, l in zip(cp, beta, lx))
    c2 = sum(w*t*t/l**2 for w, t, l in zip(cp, beta, lx))
    gt = aa*c2-bb*bb
    assert gt > 0
    raw_beta_derivative = -x*gt/(hc*hc)
    raw_log_output = delta**2*derivative/((1+high*phi)*(1+low*phi))*raw_beta_derivative
    assert raw_log_output == chi*variance/(pp*(1-pp)) > 0
    normalized_product = raw_log_output*cc/variance
    assert normalized_product == chi*cc/(pp*(1-pp)) <= chi <= delta/high < 1
    assert 1 < endpoint < high/low
    assert row_response(model, high)[2] < phi < row_response(model, low)[2]
    counts['global_endpoint_and_normalized_product_controls'] += 1
    counts['literal_column_map_and_gauge_controls'] += 1
    counts['raw_beta_mean_derivative_controls'] += 1
    if x <= 1 or x >= high/low:
        counts['extended_nonphysical_input_chart_guards'] += 1


def profile_control(model, x, y, counts):
    c, k = model['c'], model['k']
    qx, qy = [[w/(1+t*z) for w, t in zip(c, k)] for z in (x, y)]
    extrap = [a*a/b for a, b in zip(qx, qy)]
    m = avg(k, extrap)/sum(extrap)
    u, _, next_parameter, _ = row_response(model, m)
    out = column_map(model['Khat'], model['r'], c, extrap)
    qnext = [w/(1+t*next_parameter) for w, t in zip(c, k)]
    assert out == [sum(extrap)/u*q for q in qnext]
    counts['positive_profile_transition_controls'] += 1


def literal_two_update_prefix(model, counts):
    kernel, khat = model['K'], model['Khat']
    r, c, gauge = model['r'], model['c'], model['gauge']
    auxiliary = [F(1, 2), F(3, 2), F(5, 4)]
    assert len(c) == len(auxiliary) == 3
    matrix = [line[:] for line in kernel]
    row_prefix, column_prefix = [F(1)]*len(r), [F(1)]*len(c)
    qprev, qcurrent = [1/a for a in auxiliary], [F(1)]*len(c)
    assert [d*q for d, q in zip(gauge, qprev)] == [d/a for d, a in zip(gauge, auxiliary)]
    parameters = []
    for _ in range(2):
        extrap = [a*a/b for a, b in zip(qcurrent, qprev)]
        qnext = column_map(kernel, r, c, extrap)
        raw_row = [r[i]/sum(matrix[i][j]*auxiliary[j] for j in range(len(c))) for i in range(len(r))]
        raw_col = [c[j]/sum(matrix[i][j]*raw_row[i] for i in range(len(r))) for j in range(len(c))]
        matrix = [[raw_row[i]*matrix[i][j]*raw_col[j] for j in range(len(c))] for i in range(len(r))]
        row_prefix = [a*b for a, b in zip(row_prefix, raw_row)]
        column_prefix = [a*b for a, b in zip(column_prefix, raw_col)]
        assert column_prefix == qnext
        assert matrix == [[row_prefix[i]*kernel[i][j]*column_prefix[j] for j in range(len(c))] for i in range(len(r))]
        assert [sum(matrix[i][j] for i in range(len(r))) for j in range(len(c))] == c
        gauged_input = [d*w for d, w in zip(gauge, extrap)]
        gauged_output = [d*q for d, q in zip(gauge, qnext)]
        assert gauged_output == column_map(khat, r, c, gauged_input)
        m = avg(model['k'], gauged_input)/sum(gauged_input)
        u, _, parameter, _ = row_response(model, m)
        profile = [w/(1+k*parameter) for w, k in zip(c, model['k'])]
        assert gauged_output == [sum(gauged_input)/u*q for q in profile]
        assert min(raw_row+raw_col+[a for line in matrix for a in line]) > 0
        parameters.append(parameter)
        qprev, qcurrent = qcurrent, qnext
        auxiliary = raw_col
        counts['literal_original_updates'] += 1
    profile_control(model, parameters[-1], parameters[-2], counts)
    counts['same_original_two_profile_prefixes'] += 1


def rank_one_guard(counts):
    f, g = list(map(F, (1, 2, 3))), list(map(F, (2, 1, 4)))
    r, c, aux = list(map(F, (1, 2, 3))), list(map(F, (3, 1, 2))), [F(1, 2), F(2), F(3)]
    kernel = [[a*b for b in g] for a in f]
    row = [r[i]/sum(kernel[i][j]*aux[j] for j in range(3)) for i in range(3)]
    col = [c[j]/sum(kernel[i][j]*row[i] for i in range(3)) for j in range(3)]
    out = [[row[i]*kernel[i][j]*col[j] for j in range(3)] for i in range(3)]
    assert out == [[a*b/sum(r) for b in c] for a in r]
    counts['rank_one_literal_update_guards'] += 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'preserve every prior receipt'
    started = datetime.now(timezone.utc).isoformat()
    identities = universal_identities()
    counts = dict.fromkeys(['fixed_profiles_and_both_original_marginals', 'exact_rank_two_minors',
        'mixed_chi_controls', 'independent_Phi_derivative_controls',
        'global_endpoint_and_normalized_product_controls', 'literal_column_map_and_gauge_controls',
        'raw_beta_mean_derivative_controls', 'extended_nonphysical_input_chart_guards',
        'positive_profile_transition_controls', 'literal_original_updates',
        'same_original_two_profile_prefixes', 'rank_one_literal_update_guards'], 0)
    specifications = [
        ([1, 0], [0, 1], [1, 3, 9], [1, 2, 3], 1, [2, 3], [2, 3, 5]),
        ([1, 0, 2], [0, 1, 1], [1, 2, 5], [2, 1, 3], 3, [1, 2, 1], [2, 3, 5]),
        ([1, 0, 1, 3], [0, 2, 1, 1], [1, 3, 3, 16], [1, 2, 3, 4], 7, [2, 1, 3, 1], [2, 3, 5, 7]),
    ]
    models = [make_model(*s, counts) for s in specifications]
    for model in models:
        for v in (F(1, 8), F(1, 2), F(7, 8)):
            chi_control(model, v, counts)
        for x in (F(1, 4), F(1), F(2), F(8)):
            global_endpoint_control(model, x, counts)
        profile_control(model, F(2, 3), F(5, 4), counts)
    literal_two_update_prefix(models[1], counts)
    rank_one_guard(counts)
    root = Path(__file__).resolve().parents[3]
    paths = ['proofs/general/rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md',
             'proofs/general/rank_two_arc_reflection/CHORD_BINDING_ROUTE.md',
             'code/general/rank_two_arc_reflection/check_chord_global.py',
             'proofs/general/rank_two_arc_reflection/PROOF.md',
             'proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md']
    result = {'status': 'PASS exact general-rank-two mixed-response and SAME-original binding',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Exact symbolic rational identities and unbounded Fraction; no approximate transcendental arithmetic',
        'sympy_version': S.__version__, 'models': len(models), 'model_shapes': [[len(m['r']), len(m['c'])] for m in models],
        'original_target_totals': [str(m['total']) for m in models],
        'universal_identities': identities, 'counts': counts, 'solver_calls': 0,
        'quadrature_calls': 0, 'numerical_root_solves': 0, 'energy_or_trajectory_searches': 0,
        'source_hashes': {p: sha256((root/p).read_bytes()).hexdigest() for p in paths},
        'scope': 'One declared finite algebra and original-binding calibration for the complete analytic all-positive rank<=2 chord theorem. Global mixed derivative/correlation, true extended input, fixed profile, column gauge and bounded two-update prefix are checked. No energy sign evaluation, substitute for universal proof/future Lean, or rank3 conclusion.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
