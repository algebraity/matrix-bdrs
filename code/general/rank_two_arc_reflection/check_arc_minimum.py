#!/usr/bin/env python3
"""Exact controls for the written rank-two aligned convergence theorem.

No solver, compiler, quadrature, approximate logarithm or orbit search.
The complete analytic proof gives convergence; these fixed rational controls
audit the mixed-row response, entire-chart derivative and original binding.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path

import sympy as S


def response(A, B, row, mm):
    uu = sum(r*a/(a+b*mm) for a, b, r in zip(A, B, row))
    vv = sum(r*b/(a+b*mm) for a, b, r in zip(A, B, row))
    return vv/uu


def scalar_update(kk, col, A, B, row, xx, yy):
    weights = [c*(1+k*yy)/(1+k*xx)**2 for k, c in zip(kk, col)]
    return response(A, B, row, sum(k*w for k, w in zip(kk, weights))/sum(weights))


def symbols_check():
    mm, lo, hi = S.symbols('m l b', positive=True)
    uu, vv, ud, vd, rr, dd = S.symbols('U V Ud Vd R D', nonzero=True)
    z = vv/uu
    M = S.symbols('M', positive=True)
    aa = (M+1)/2
    ids = {
        'mixed-row Phi quotient derivative':
            (-dd*uu-vv*(-vv+mm*dd))/uu**2
            +(rr*dd-vv**2)/uu**2,
        'endpoint logarithmic derivative':
            (ud+hi*vd)/(uu+hi*vv)-(ud+lo*vd)/(uu+lo*vv)
            -(hi*z/(1+hi*z)-lo*z/(1+lo*z))*(vd/vv-ud/uu),
        'explicit mixed three-row response':
            (1/(3*(1+mm))+1/(3*mm))/(S.Rational(1,3)+1/(3*(1+mm)))
            -(2*mm+1)/(mm*(mm+2)),
        'explicit row dependence': aa-(1+M)/2,
        'explicit endpoint minor': 1-M**2-(1-M)*(1+M),
        'explicit reciprocal class beta': (1-1/M)/(M-1/M)-1/(M+1),
        'explicit fixed endpoint chart': (1+M)/(1+1/M)-M,
        'explicit balancing profile entry zero': 1/(3*(1+M))-1/(3*(M+1)),
        'explicit balancing profile entry one': S.Rational(1,6)-aa/(3*(M+1)),
        'explicit balancing profile entry two': 1/(3*(1+1/M))-M/(3*(M+1)),
        'explicit original limit scale': S.Rational(2,3)/(3*(M+1))-1/(9*aa),
    }
    # U+mV=R is the exact mixed-row normalizer relation, so this
    # substitution belongs to the quotient-derivative identity itself.
    ids['mixed-row Phi quotient derivative'] = ids['mixed-row Phi quotient derivative'].subs(rr, uu+mm*vv)
    for label, expr in ids.items():
        assert S.cancel(S.expand(expr)) == 0, label
    return list(ids)


def fixtures():
    out = []
    for big in (F(11, 10), F(2), F(26, 5), F(10), F(256), F(2)**80):
        aa = (big+1)/2
        out.append(dict(name='uniform_symmetric_3x3', k=[big, F(1), 1/big],
                        A=[F(1), F(1, 2), F(0)], B=[F(0), F(1, 2), F(1)],
                        d=[F(1), aa, big], r=[F(1, 3)]*3, c=[F(1, 3)]*3,
                        star=F(1), M=big))
    for repeated, mass in ((False, F(1)), (True, F(7, 3))):
        levels = [F(1, 4), F(19, 6), F(9)]
        cp = [F(1, 10), F(7, 10), F(1, 5)]
        kk, col = [], []
        for k, c in zip(levels, cp):
            if repeated:
                kk.extend([k, k]); col.extend([mass*c/3, mass*2*c/3])
            else:
                kk.append(k); col.append(mass*c)
        star = F(3, 8)
        mu = sum(c*k/(1+k*star) for k, c in zip(kk, col))/sum(c/(1+k*star) for k, c in zip(kk, col))
        target = star*mu/(1+star*mu)
        A = [F(1), F(1), F(2), F(1, 10), F(0)]
        B = [F(0), F(1, 2), F(3), F(10), F(1)]
        tiny = target*(1-target)/30
        middle = [tiny]*3
        eta = [B[i]*mu/(A[i]+B[i]*mu) for i in range(1, 4)]
        pureB = target-sum(r*e for r, e in zip(middle, eta))
        pureA = 1-target-sum(r*(1-e) for r, e in zip(middle, eta))
        row = [mass*pureA] + [mass*r for r in middle] + [mass*pureB]
        dg = [F(1, 7), F(11), F(2)**10]
        if repeated:
            dg = [z for d in dg for z in (d, 3*d)]
        out.append(dict(name='asymmetric_aligned_repeated' if repeated else 'asymmetric_aligned',
                        k=kk, A=A, B=B, d=dg, r=row, c=col, star=star))
    return out


def audit_model(model, counts):
    kk, A, B, dg, row, col, star = [model[k] for k in ('k', 'A', 'B', 'd', 'r', 'c', 'star')]
    nn, mm = len(kk), len(A)
    total = sum(col)
    assert min(kk+dg+row+col) > 0 and sum(row) == total
    assert min(A+B) >= 0 and all(a+b > 0 for a, b in zip(A, B))
    assert any(a > 0 and b == 0 for a, b in zip(A, B))
    assert any(a == 0 and b > 0 for a, b in zip(A, B))
    lo, middle, hi = sorted(set(kk)); delta = hi-lo
    beta = [(k-lo)/delta for k in kk]
    cp = [c/total for c in col]
    cm = [sum(c for k, c in zip(kk, cp) if k == lev) for lev in (lo, middle, hi)]
    ss = (middle-lo)/delta
    Xstar = cm[2]*(1-ss)/(cm[0]*ss)
    assert (1+hi*star)/(1+lo*star) == Xstar
    cap = 1-lo/hi
    assert 0 < cap < 1

    hat = [[a+b*k for k in kk] for a, b in zip(A, B)]
    kernel = [[h*d for h, d in zip(line, dg)] for line in hat]
    mu = sum(c*k/(1+k*star) for k, c in zip(kk, col))/sum(c/(1+k*star) for k, c in zip(kk, col))
    assert response(A, B, row, mu) == star

    qstar_hat = [c/(1+k*star) for k, c in zip(kk, col)]
    qstar = [q/d for q, d in zip(qstar_hat, dg)]
    pstar = [r/sum(k*q for k, q in zip(line, qstar)) for r, line in zip(row, kernel)]
    assert [c/sum(kernel[i][j]*pstar[i] for i in range(mm)) for j, c in enumerate(col)] == qstar
    limit = [[pstar[i]*kernel[i][j]*qstar[j] for j in range(nn)] for i in range(mm)]
    assert [sum(line) for line in limit] == row
    assert [sum(limit[i][j] for i in range(mm)) for j in range(nn)] == col
    counts['fixed_original_limits'] += 1

    for XX in (F(1, 100), F(1, 2), F(1), Xstar/2, Xstar, Xstar**2, 100*Xstar**2):
        forms = [1-b+b*XX for b in beta]
        P = [b*XX/L for b, L in zip(beta, forms)]
        rowden = [sum(h*c/L for h, c, L in zip(line, col, forms)) for line in hat]
        u = [r/den for r, den in zip(row, rowden)]
        vi = [sum(h*c*p/L for h, c, p, L in zip(line, col, P, forms))/den for line, den in zip(hat, rowden)]
        assert all(0 < v < 1 for v in vi)
        Uout, Vout = sum(a*v for a, v in zip(A, u)), sum(b*v for b, v in zip(B, u))
        dU = sum(a*v*w for a, v, w in zip(A, u, vi))/Uout
        dV = sum(b*v*w for b, v, w in zip(B, u, vi))/Vout
        assert 0 < dV-dU < 1
        zout = Vout/Uout
        slope = (hi*zout/(1+hi*zout)-lo*zout/(1+lo*zout))*(dV-dU)
        outX = (1+hi*zout)/(1+lo*zout)

        # Independent rational derivative through the scalar mean and Phi.
        ww = [c/L for c, L in zip(col, forms)]
        mean = sum(k*w for k, w in zip(kk, ww))/sum(ww)
        mean_d = -sum(w*(k-mean)*p for k, p, w in zip(kk, P, ww))/sum(ww)
        assert mean_d < 0 and zout == response(A, B, row, mean)
        DD = sum(r*b*b/(a+b*mean)**2 for r, a, b in zip(row, A, B))
        UU = sum(r*a/(a+b*mean) for r, a, b in zip(row, A, B))
        VV = sum(r*b/(a+b*mean) for r, a, b in zip(row, A, B))
        phiprime = -(total*DD-VV*VV)/(UU*UU)
        assert phiprime < 0
        scalar_slope = (hi/(1+hi*zout)-lo/(1+lo*zout))*phiprime*mean_d
        assert slope == scalar_slope and 0 < slope <= cap

        def speed2(xx):
            pp = [b*xx/(1-b+b*xx) for b in beta]
            avg = sum(c*p for c, p in zip(cp, pp))
            return sum(c*(p-avg)**2 for c, p in zip(cp, pp))

        ain, aout = speed2(XX), speed2(outX)
        if XX < Xstar:
            assert XX < outX < Xstar
        elif XX > Xstar:
            assert Xstar < outX < XX
        else:
            assert outX == Xstar
        assert 0 < aout <= ain and aout*slope*slope <= ain*cap*cap
        counts['entire_chart_inputs'] += 1
        counts['two_independent_derivative_formulas'] += 1
        counts['same_arc_speed_and_slope_bounds'] += 1

    # Actual algorithm on the given original matrix and arbitrary positive
    # auxiliary start, independently of the cumulative profile computation.
    matrix = [line[:] for line in kernel]
    aux = [F(2*j+1, j+2) for j in range(nn)]
    olderQ, currentQ = [1/v for v in aux], [F(1)]*nn
    rowcum, colcum = [F(1)]*mm, [F(1)]*nn
    profile_params = []
    # A finite prefix, not a convergence experiment. Three updates suffice
    # to bind the scalar recurrence on moderate models. Extreme-size and
    # five-row rational fixtures use two direct updates; extending their
    # exact iterates adds large Fraction cost without a new proof premise.
    prefix_steps = 3 if 'M' in model and model['M'] <= 10 else 2
    for _ in range(prefix_steps):
        oldmatrix = matrix
        uu = [row[i]/sum(oldmatrix[i][j]*aux[j] for j in range(nn)) for i in range(mm)]
        vv = [col[j]/sum(oldmatrix[i][j]*uu[i] for i in range(mm)) for j in range(nn)]
        matrix = [[uu[i]*oldmatrix[i][j]*vv[j] for j in range(nn)] for i in range(mm)]
        aux = vv
        rowcum = [a*b for a, b in zip(rowcum, uu)]
        colcum = [a*b for a, b in zip(colcum, vv)]
        ZZ = [a*a/b for a, b in zip(currentQ, olderQ)]
        Praw = [r/sum(k*z for k, z in zip(line, ZZ)) for r, line in zip(row, kernel)]
        newQ = [c/sum(kernel[i][j]*Praw[i] for i in range(mm)) for j, c in enumerate(col)]
        assert rowcum == Praw and colcum == newQ
        assert matrix == [[Praw[i]*kernel[i][j]*newQ[j] for j in range(nn)] for i in range(mm)]
        assert [sum(matrix[i][j] for i in range(mm)) for j in range(nn)] == col
        weights_hat = [d*z for d, z in zip(dg, ZZ)]
        phi = response(A, B, row, sum(k*w for k, w in zip(kk, weights_hat))/sum(weights_hat))
        qhat = [d*q for d, q in zip(dg, newQ)]
        scales = [q*(1+k*phi)/c for q, k, c in zip(qhat, kk, col)]
        assert all(z == scales[0] > 0 for z in scales)
        profile_params.append(phi)
        if len(profile_params) >= 3:
            assert phi == scalar_update(kk, col, A, B, row, profile_params[-2], profile_params[-3])
            counts['mixed_row_scalar_prefix_checks'] += 1
        olderQ, currentQ = currentQ, newQ
        counts['literal_original_updates'] += 1
        counts['exact_original_cumulative_completions'] += 1

    if 'M' in model:
        big = model['M']; aa = (big+1)/2
        expected = [[F(1), aa, big], [aa, aa, aa], [big, aa, F(1)]]
        assert kernel == expected and all(sum(line) == 3*aa for line in kernel)
        assert all(sum(kernel[i][j] for i in range(3)) == 3*aa for j in range(3))
        assert all(kernel[1][j] == (kernel[0][j]+kernel[2][j])/2 for j in range(3))
        assert kernel[0][0]*kernel[2][2]-kernel[0][2]*kernel[2][0] == 1-big*big != 0
        assert limit == [[v/(9*aa) for v in line] for line in kernel]
        contrasts = [kernel[i][j]*kernel[h][t]/(kernel[i][t]*kernel[h][j])
                     for i in range(3) for h in range(3) for j in range(3) for t in range(3)]
        assert max(contrasts) == big*big
        counts['symmetric_exact_rank_limit_and_contrast'] += 1
    return {'name': model['name'], 'rows': mm, 'columns': nn,
            'M': str(model['M']) if 'M' in model else None,
            'marginal_total': str(total), 'balanced_scalar': str(star),
            'fixed_endpoint_coordinate': str(Xstar), 'energy_rate_bound': str(cap),
            'literal_original_prefix_steps': prefix_steps}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'Preserve existing receipts.'
    started = datetime.now(timezone.utc).isoformat()
    identities = symbols_check()
    counts = {name: 0 for name in ('fixed_original_limits', 'entire_chart_inputs',
        'two_independent_derivative_formulas', 'same_arc_speed_and_slope_bounds',
        'literal_original_updates', 'exact_original_cumulative_completions',
        'mixed_row_scalar_prefix_checks', 'symmetric_exact_rank_limit_and_contrast')}
    models = []
    for model in fixtures():
        models.append(audit_model(model, counts))
        print(json.dumps({'completed_fixed_model': model['name'],
                          'M': str(model.get('M'))}), flush=True)
    repo = Path(__file__).resolve().parents[3]
    sources = ['code/general/rank_two_arc_reflection/check_arc_minimum.py',
        'proofs/general/rank_two_arc_reflection/PROOF.md',
        'proofs/general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md',
        'proofs/3x3/symmetric_rank_two_convergence/PROOF.md',
        'proofs/2x3/arc_minimum_convergence/PROOF.md',
        'proofs/2xn/global_arc_reflection/PROOF.md']
    result = {'status': 'PASS exact rank-two aligned convergence controls',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'symbolic_identities': identities, 'counts': counts, 'models': models,
        'source_hashes': {p: sha256((repo/p).read_bytes()).hexdigest() for p in sources},
        'arithmetic': 'Exact SymPy rational identities and Fraction finite physical controls; no approximate logs, square roots, quadrature, root solving or orbit search.',
        'solver_calls': 0, 'compiler_calls': 0,
        'scope': 'Supports the written complete aligned rank-two theorem and unbounded uniform symmetric 3x3 family. Convergence follows from the analytic energy proof, not these finite controls. No all-rank-two or rank-three convergence claim.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'models'}, indent=2))


if __name__ == '__main__':
    main()
