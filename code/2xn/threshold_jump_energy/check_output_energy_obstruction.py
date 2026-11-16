#!/usr/bin/env python3
"""Exact algebra for the output-energy obstruction on an old rational pair.

No quadrature, floating logarithms, solver, or trajectory search is used.
The full proof supplies the uniform derivative/integral inequalities.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def physical_step(k, c, rho, current, previous):
    weights = [cc*(1+kk*previous)/(1+kk*current)**2
               for kk, cc in zip(k, c)]
    return rho*sum(weights)/sum(kk*ww for kk, ww in zip(k, weights))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    started = utc()
    w = Q(1, 2**80)
    k, c, rho = (w*w, Q(1)), (w, 1-w), Q(1)
    r = (Q(1, 2), Q(1, 2))
    x, y = 8/w, Q(2)
    z = physical_step(k, c, rho, x, y)
    ratio = z/x
    assert Q(5, 2) < ratio < 3
    assert 0 < w < Q(1, 100)
    assert all(1 < value < 1/w**2 for value in (y, x, z))

    A, B = w+w*w-w**3, 1-w+w**3
    assert w <= A <= w*(1+w) and 1-w <= B < 1
    assert A*B-w*w >= w*(1-2*w) > 0

    def T(s):
        return (1+A*s)/(B+w*w*s)

    checks = 0
    for s in (y, Q(1), x, (x+z)/2, z, 3*x, 1/w**2):
        assert T(s) == physical_step(k, c, rho, s, s)
        P = [kk*s/(1+kk*s) for kk in k]
        p = sum(cc*pp for cc, pp in zip(c, P))
        variance = sum(cc*(pp-p)**2 for cc, pp in zip(c, P))
        raw_mu = variance/(p*(1-p))
        rational_mu = s*(A*B-w*w)/((B+w*w*s)*(1+A*s))
        assert raw_mu == rational_mu > 0
        checks += 1
    assert 8 <= w*x < w*z < 24
    mu_lower = Q(49, 50)/(Q(31, 25)*Q(227, 200))
    assert mu_lower == Q(4900, 7037) > Q(1, 2)
    assert 1-2*w > Q(49, 50)
    assert 1+24*w < Q(31, 25)
    assert Q(9, 8)+w < Q(227, 200)
    assert B > Q(1, 2) and A < 2*w
    assert 2*(1+2*24) == 98
    assert x == 2**83
    exp6_partial = sum(Q(6)**n / value for n, value in
                       enumerate((1, 1, 2, 6, 24)))
    exp4_partial = 1+Q(4)+Q(4)**2/2
    assert exp6_partial == 115 > 98
    assert exp4_partial == 13 > 10
    residual_lower = Q(83, 2)-6
    assert residual_lower == Q(71, 2) > 35
    assert 1-1/ratio > Q(3, 5)
    assert 1 < T(y) < T(x) < 10
    assert 1+2*A-(B+2*w*w) == 3*w*(1-w*w) > 0
    potential_lower = Q(35, 2)*Q(3, 5)
    old_kinetic_upper = Q(8)
    assert potential_lower-old_kinetic_upper == Q(5, 2)

    # Exclusion from the first positive pair image is an exact upper
    # bound at zero lag plus the proven strict lag antitonicity.
    A2 = w/(1+2*w*w)**2+(1-w)/9
    B2 = w**3/(1+2*w*w)**2+(1-w)/9
    incoming_max = physical_step(k, c, rho, y, Q(0))
    assert incoming_max == A2/B2
    assert 0 < A2-B2 < w and B2 >= (1-w)/9
    assert incoming_max < 1+9*w/(1-w) < 2 < x

    # One literal original update, not merely a projective recurrence.
    qx = [cc/(1+kk*x) for kk, cc in zip(k, c)]
    qy = [cc/(1+kk*y) for kk, cc in zip(k, c)]
    matrix = [[x*kk*qq for kk, qq in zip(k, qx)], list(qx)]
    aux = [a/b for a, b in zip(qx, qy)]
    assert all(value > 0 for row in matrix for value in row)
    assert all(value > 0 for value in aux)
    assert all(matrix[0][j]+matrix[1][j] == c[j] for j in range(2))
    row_sums = [sum(value*vv for value, vv in zip(row, aux)) for row in matrix]
    left = [rr/total for rr, total in zip(r, row_sums)]
    assert left[0]*x/left[1] == z
    output = [[left[i]*matrix[i][j] for j in range(2)] for i in range(2)]
    for j in range(2):
        total = output[0][j]+output[1][j]
        for i in range(2):
            output[i][j] *= c[j]/total
        assert output[0][j] == c[j]*k[j]*z/(1+k[j]*z)
        assert output[1][j] == c[j]/(1+k[j]*z)
    actual_k = [matrix[0][j]/matrix[1][j] for j in range(2)]
    assert actual_k == [x*kk for kk in k]
    for s in (Q(1), Q(2), Q(3, 5)):
        assert physical_step(actual_k, c, rho, s, s) == T(x*s)/x

    root = Path(__file__).resolve().parents[3]
    old = root/'results/2xn/secant_metric_energy_obstruction/certificate.json'
    prior = json.loads(old.read_text())
    fp = prior['fixed_parameters']
    assert Q(fp['w']) == w and tuple(map(Q, fp['k'])) == k
    assert tuple(map(Q, fp['c'])) == c and tuple(map(Q, fp['r'])) == r
    assert Q(fp['rho']) == rho and Q(fp['current']) == x and Q(fp['previous']) == y
    assert Q(prior['next']) == z
    proof = root/'proofs/2xn/threshold_jump_energy/OUTPUT_ENERGY_OBSTRUCTION.md'
    record = {
        'status': 'PASS exact output-energy obstruction calibration',
        'author': 'agent2', 'started_utc': started, 'stopped_utc': utc(),
        'matrix_shape': '2x2', 'w': str(w), 'k': list(map(str, k)),
        'c': list(map(str, c)), 'r': list(map(str, r)), 'rho': str(rho),
        'current': str(x), 'previous': str(y), 'next': str(z),
        'next_over_current': str(ratio), 'all_three_scalars_in_output_interval': True,
        'diagonal_and_raw_variance_controls': checks,
        'uniform_mu_lower': str(mu_lower), 'uniform_residual_lower': '35',
        'potential_gain_strict_lower': str(potential_lower),
        'old_kinetic_strict_upper': str(old_kinetic_upper),
        'output_energy_gain_strict_lower': '5/2',
        'first_image_incoming_upper': str(incoming_max),
        'pair_has_no_positive_predecessor': True,
        'input_matrix': [[str(value) for value in row] for row in matrix],
        'initial_auxiliary': list(map(str, aux)),
        'literal_original_update_verified': True,
        'old_fixture_sha256': hashlib.sha256(old.read_bytes()).hexdigest(),
        'proof_sha256': hashlib.sha256(proof.read_bytes()).hexdigest(),
        'checker_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'arithmetic': 'Unbounded exact Fraction sums. The proof bounds the entire '
                      'logarithmic integral; no integral quadrature or floating logarithm.',
        'solver': None, 'solver_variables': None, 'solver_assertions': None,
        'period_searched': None, 'compiler_calls': 0, 'worker_launches': 0,
        'scope': 'Same physical inverse-free OUTPUT energy increases at a valid '
                 'original first step of an already convergent2x2 model. The pair '
                 'is outside the first positive-history image. No image/eventual '
                 'energy obstruction, full-excursion energy growth, cycle or divergence.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps({key: value for key, value in record.items()
                      if key not in ['next', 'next_over_current', 'input_matrix',
                                     'initial_auxiliary', 'first_image_incoming_upper']}, indent=2))


if __name__ == '__main__':
    main()
