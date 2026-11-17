"""Exact binding of the inherited current-probability energy counterguard.

This verifies one fixed rational history and the analytic comparison margin.
It inherits an earlier audited directed energy certificate; it never evaluates
a logarithm, energy, integral, fixed point or square root. No search or solver.
"""
from argparse import ArgumentParser
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]


def scalar(k, c, rho, x, y):
    w = [cj * (1 + kj*y)/(1 + kj*x)**2 for kj, cj in zip(k, c)]
    return rho * sum(w)/sum(kj*wj for kj, wj in zip(k, w))


def moments(k, c, x):
    return [sum(cj*kj**j/(1+kj*x)**2 for kj, cj in zip(k, c))
            for j in range(3)]


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'preserve earlier receipts'
    started = datetime.now(timezone.utc).isoformat()
    eps, rho, y, x = Q(1, 2**40), Q(1, 3), Q(1, 729), Q(1)
    k, c, r = [eps, 1/eps], [Q(1, 4), Q(3, 4)], [Q(1, 4), Q(3, 4)]

    inherited = ROOT/'results/2xn/plateau_energy_obstructions/certificate.json'
    assert sha256(inherited.read_bytes()).hexdigest() == \
        'a2713d75001eb725cf858d556ea662e0128149102e6892dca544c52a647c6754'
    old = json.loads(inherited.read_text())
    assert old['checker_sha256'] == sha256((ROOT/
        'code/2xn/plateau_energy_obstructions/check.py').read_bytes()).hexdigest()
    assert old['proof_sha256'] == sha256((ROOT/
        'proofs/2xn/plateau_energy_obstructions/PROOF.md').read_bytes()).hexdigest()
    case = next(a for a in old['cases'] if a['name'] == 'mu_weighted_row_kinetic')
    assert list(map(Q, old['k'])) == k and list(map(Q, old['c'])) == c
    assert Q(old['rho']) == rho and Q(case['current']) == x
    assert Q(case['previous']) == y
    assert all(Q(v['lower']) > Q(1, 2) for v in case['bounds'].values())
    z = scalar(k, c, rho, x, y)
    assert z == Q(case['next'])

    a, b = (eps+y)**2, (1+eps*y)**2
    n = a*(1-3*eps)+3*eps*b*(eps-3)
    d = eps*a*(3*eps-1)+3*b*(3-eps)
    older = n/d
    assert eps < Q(1, 16) and 0 < y < 1
    assert a < 4 and 1 < b < 4 and y*y > Q(1, 2**20)
    assert 5 < d < 36
    assert n > a/2-9*eps*b > y*y/2-36*eps
    assert n-eps*d/3 > y*y/2-48*eps > 0
    assert n < a < 4 and eps/3 < older < Q(4, 5) < 1/(3*eps)
    lo, hi = rho*eps, rho/eps
    assert lo < y < hi and lo < older < hi
    aa, bb, cc = moments(k, c, y)
    recovered = (rho*aa-x*bb)/(x*cc-rho*bb)
    assert recovered == older and scalar(k, c, rho, y, older) == x
    assert scalar(k, c, rho, y, hi) < x < scalar(k, c, rho, y, lo)

    def p_mu(s):
        ps = [kj*s/(1+kj*s) for kj in k]
        p = sum(cj*pj for cj, pj in zip(c, ps))
        var = sum(cj*(pj-p)**2 for cj, pj in zip(c, ps))
        return p, var/(p*(1-p))

    p, mu = p_mu(x)
    pn, mun = p_mu(z)
    assert p == (3+eps)/(4*(1+eps))
    assert 1-mu == 16*eps/(3+10*eps+3*eps*eps) < 16*eps/3
    assert 0 < mun < 1 and 0 < pn < 1
    assert (16*eps/3)*12 == 64*eps == Q(1, 2**34)
    margin = Q(1, 2)-64*eps
    assert margin > Q(49, 100)

    K = [k, [Q(1), Q(1)]]
    profile = lambda s: [cj/(1+kj*s) for kj, cj in zip(k, c)]
    qy, qo = profile(y), profile(older)
    row, col = [y, Q(1)], qy[:]
    matrix = [[row[i]*K[i][j]*col[j] for j in range(2)] for i in range(2)]
    matrix0 = [v[:] for v in matrix]
    aux = [qy[j]/qo[j] for j in range(2)]
    aux0 = aux[:]
    for expected in [x, z]:
        left = [r[i]/sum(matrix[i][j]*aux[j] for j in range(2))
                for i in range(2)]
        right = [c[j]/sum(left[i]*matrix[i][j] for i in range(2))
                 for j in range(2)]
        matrix = [[left[i]*matrix[i][j]*right[j] for j in range(2)]
                  for i in range(2)]
        row = [a*b for a, b in zip(row, left)]
        col = [a*b for a, b in zip(col, right)]
        assert row[0]/row[1] == expected
        assert matrix == [[row[i]*K[i][j]*col[j] for j in range(2)]
                          for i in range(2)]
        assert [sum(matrix[i][j] for i in range(2)) for j in range(2)] == c
        assert min(left+right+[a for line in matrix for a in line]) > 0
        aux = right

    # Exact rational factors in the general kinetic and step identities.
    incoming_z = p*(y/x)+(1-p)
    assert incoming_z == sum(cj*(1+kj*y)/(1+kj*x) for kj, cj in zip(k, c))
    ratios = [(1+kj*z)/(1+kj*x) for kj in k]
    assert pn*(x/z)+(1-pn) == sum(cj/rj for cj, rj in zip(c, ratios))

    files = [
        'proofs/general/two_reversible_row_metrics/CURRENT_PROBABILITY_ENERGY_GUARD.md',
        'code/general/two_reversible_row_metrics/check_current_probability_guard.py',
        'proofs/general/two_reversible_row_metrics/CATEGORICAL_MOMENTUM.md',
        'proofs/2xn/plateau_energy_obstructions/PROOF.md',
        'code/2xn/plateau_energy_obstructions/check.py',
        'results/2xn/plateau_energy_obstructions/certificate.json']
    output = {'status': 'PASS exact inherited-certificate and D1/original binding',
              'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
              'arithmetic': 'Unbounded exact integer/Fraction only',
              'fixed_models': 1, 'literal_original_updates': 2,
              'numerical_energy_evaluations': 0, 'logarithm_evaluations': 0,
              'quadrature_calls': 0, 'solver_calls': 0, 'parameter_trials': 0,
              'inherited_energy_receipt': str(inherited.relative_to(ROOT)),
              'inherited_receipt_authorship': 'Earlier Agent4 author run 2026-11-16T14:52:41.428449+00:00; no directed replay here',
              'history': {'older': str(older), 'previous': str(y), 'current': str(x),
                          'next': str(z), 'D1_strict_membership': True},
              'new_analytic_energy_lower_bound': str(margin),
              'energy_gain_strictly_greater_than': '49/100',
              'original_input': [[str(a) for a in line] for line in matrix0],
              'original_start': list(map(str, aux0)),
              'source_hashes': {p: sha256((ROOT/p).read_bytes()).hexdigest() for p in files},
              'scope': 'Supports the complete analytic U+K_p counterguard on genuine D1 using an inherited audited energy certificate. No new numerical energy evaluation, divergent orbit or convergence claim.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(output, indent=2)+'\n')
    print(json.dumps({k: output[k] for k in ['status', 'started_utc', 'stopped_utc',
                                         'fixed_models', 'literal_original_updates',
                                         'energy_gain_strictly_greater_than']}, indent=2))


if __name__ == '__main__':
    main()
