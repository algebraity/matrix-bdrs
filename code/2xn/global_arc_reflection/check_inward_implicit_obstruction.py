"""One exact exponent-defined binding for the preceding implicit-energy proof.

No integral, logarithm, square root, fixed-point solve, approximate energy,
parameter trial, trajectory search, solver or compiler is evaluated.
Large rationals are recorded by reconstructible definitions and canonical
binary hashes/bit lengths, not enormous decimal expansions.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path


def fingerprint(value):
    value = F(value)
    assert value > 0
    numerator, denominator = value.numerator, value.denominator
    nb = numerator.to_bytes((numerator.bit_length()+7)//8, 'big')
    db = denominator.to_bytes((denominator.bit_length()+7)//8, 'big')
    data = len(nb).to_bytes(8, 'big')+nb+len(db).to_bytes(8, 'big')+db
    return {'numerator_bits': numerator.bit_length(),
            'denominator_bits': denominator.bit_length(),
            'sha256_length_prefixed_positive_binary': sha256(data).hexdigest()}


def moments(k, c, x):
    return [sum(w*a**j/(1+a*x)**2 for a, w in zip(k, c)) for j in range(3)]


def scalar(k, c, rho, x, y):
    weights = [w*(1+a*y)/(1+a*x)**2 for a, w in zip(k, c)]
    return rho*sum(weights)/sum(a*w for a, w in zip(k, weights))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'preserve existing execution receipts'
    started = datetime.now(timezone.utc).isoformat()
    n = 8192
    u = F(2**n)
    k = [u**-8, F(1), u**8]
    c = [F(1, 2), F(2, 5), F(1, 10)]
    rho = u
    rows = [u/(1+u), 1/(1+u)]
    older, previous = u**-5, u**-4
    assert sum(c) == sum(rows) == 1
    assert min(k+c+rows+[older, previous]) > 0
    assert u >= 64

    first_weights = [w*(1+a*older)/(1+a*previous)**2 for a, w in zip(k, c)]
    assert first_weights[0] > F(1, 8)
    assert first_weights[1] > F(1, 10)
    assert F(9, 40) < sum(first_weights) < 2
    first_den = sum(a*w for a, w in zip(k, first_weights))
    assert u**3/40 < first_den < 2*u**3
    current = scalar(k, c, rho, previous, older)
    assert F(9, 80)*u**-2 < current < 80*u**-2
    assert u**-2/16 < current < 128*u**-2
    assert current < F(1, 2)
    assert u**6/16 < u**8*current < 128*u**6

    second_weights = [w*(1+a*previous)/(1+a*current)**2 for a, w in zip(k, c)]
    assert F(1, 8) < second_weights[0] < 1
    assert F(8, 45) < second_weights[1] < F(4, 5)
    assert second_weights[2] < F(256, 5)*u**-8 < 1
    assert F(1, 4) < sum(second_weights) < 3
    second_den = sum(a*w for a, w in zip(k, second_weights))
    assert F(1, 8) < second_den < 54
    next_state = scalar(k, c, rho, current, previous)
    assert u/216 < next_state < 24*u
    assert u/512 < next_state < 32*u
    assert previous < current < next_state

    lower, upper = u**-7, u**9
    assert lower < older < previous < upper
    assert scalar(k, c, rho, previous, upper) < current
    assert current < scalar(k, c, rho, previous, lower)
    my = moments(k, c, previous)
    assert my[0]*my[2] > my[1]**2
    recovered = (rho*my[0]-current*my[1])/(current*my[2]-rho*my[1])
    assert recovered == older
    assert lower < current < upper and lower < next_state < upper
    probability_next = sum(w*a*next_state/(1+a*next_state) for a, w in zip(k, c))
    assert k[0]*next_state < 32*u**-7 < 1
    assert probability_next < F(3, 4) < rows[0]

    # All analytic coefficients and uniform-error arithmetic, without sqrt/log.
    a1, a2, T, shift = F(3, 10), F(1, 2), F(1, 4), F(1, 8)
    assert a1*a1 == c[2]*(1-c[2])
    assert a2*a2 == c[0]*(1-c[0])
    assert 1+4+F(4**2, 2)+F(4**3, 6) == F(71, 3) > 19
    potential_coefficient = -a1*a1*shift*T+a2*(a1-a2)*shift**2/2-a1*a2*shift**2
    incoming_coefficient = a1*T
    outgoing_coefficient = a2*shift+a1*T
    kinetic_coefficient = (outgoing_coefficient**2-incoming_coefficient**2)/2
    assert potential_coefficient == -F(19, 3200)
    assert kinetic_coefficient == F(17, 2560)
    gain_coefficient = potential_coefficient+kinetic_coefficient
    assert gain_coefficient == F(9, 12800)
    potential_error = F(7)+F(3, 8)+F(5, 8)
    assert potential_error == 8
    kinetic_linear = outgoing_coefficient*22+incoming_coefficient*16
    kinetic_constant = F(22**2+16**2, 2)
    assert kinetic_linear == F(169, 40) and kinetic_constant == 370
    assert kinetic_linear*100+kinetic_constant < 8*100
    L_lower = 8*n*F(2, 3)
    assert L_lower == F(131072, 3) > 40000 > 100
    assert gain_coefficient*40000-16 == F(97, 8) > 1
    assert F(3, 8)*100+20 < 100
    # These are endpoint/inverse-window implications of L>40000.
    assert -F(3, 8)*40000-12 > -F(3, 4)*40000
    assert 16 < F(1, 2)*40000

    K = [k[:], [F(1)]*3]
    profile = lambda s: [w/(1+a*s) for a, w in zip(k, c)]
    q_previous, q_older = profile(previous), profile(older)
    row_prefix = [previous, F(1)]
    col_prefix = q_previous[:]
    matrix = [[row_prefix[i]*K[i][j]*col_prefix[j] for j in range(3)] for i in range(2)]
    initial_matrix = [line[:] for line in matrix]
    auxiliary = [a/b for a, b in zip(q_previous, q_older)]
    initial_auxiliary = auxiliary[:]
    assert [sum(matrix[i][j] for i in range(2)) for j in range(3)] == c
    literal_steps = []
    for expected in [current, next_state]:
        raw_row = [rows[i]/sum(matrix[i][j]*auxiliary[j] for j in range(3)) for i in range(2)]
        raw_col = [c[j]/sum(matrix[i][j]*raw_row[i] for i in range(2)) for j in range(3)]
        matrix = [[raw_row[i]*matrix[i][j]*raw_col[j] for j in range(3)] for i in range(2)]
        row_prefix = [a*b for a, b in zip(row_prefix, raw_row)]
        col_prefix = [a*b for a, b in zip(col_prefix, raw_col)]
        assert row_prefix[0]/row_prefix[1] == expected
        assert matrix == [[row_prefix[i]*K[i][j]*col_prefix[j] for j in range(3)] for i in range(2)]
        assert [sum(matrix[i][j] for i in range(2)) for j in range(3)] == c
        expected_profile = profile(expected)
        scales = [a/b for a, b in zip(col_prefix, expected_profile)]
        assert all(q == scales[0] > 0 for q in scales)
        assert min(raw_row+raw_col+[a for line in matrix for a in line]) > 0
        literal_steps.append({'cumulative_row_ratio': fingerprint(expected),
                              'positive_factors_and_entries': True,
                              'exact_column_targets': True})
        auxiliary = raw_col

    root = Path(__file__).resolve().parents[3]
    sources = ['proofs/2xn/global_arc_reflection/INWARD_IMPLICIT_ENERGY_OBSTRUCTION.md',
               'code/2xn/global_arc_reflection/check_inward_implicit_obstruction.py',
               'proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md',
               'proofs/2xn/global_arc_reflection/CORRELATION_AND_EXCURSION_WORK.md']
    out = {'status': 'PASS exact finite inward implicit-energy obstruction binding',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'matrix_size': [2, 3], 'period_searched': None,
        'arithmetic': 'Exact unbounded integers/Fraction; no transcendental evaluation',
        'parameters': {'n': n, 'u': '2^n', 'L': '8*n*log(2)',
            'ratios': ['u^-8', '1', 'u^8'], 'columns': ['1/2', '2/5', '1/10'],
            'rho': 'u', 'rows': ['u/(1+u)', '1/(1+u)'],
            'older': 'u^-5', 'previous': 'u^-4'},
        'history': {'current': fingerprint(current), 'next': fingerprint(next_state),
                    'strict_D1_membership': True, 'unique_predecessor_recovered': True,
                    'same_side_inward_without_fixedpoint_approximation': True},
        'analytic_coefficients': {'arc_speed_lower_plateau': str(a1),
            'arc_speed_upper_plateau': str(a2), 'potential_L_squared': str(potential_coefficient),
            'kinetic_L_squared': str(kinetic_coefficient), 'net_L_squared': str(gain_coefficient),
            'potential_error_at_most': '8L', 'kinetic_error_at_most': '8L',
            'L_strict_lower_bound': str(L_lower), 'energy_gain_strictly_greater_than': 'L > 40000'},
        'original': {'matrix': [[fingerprint(a) for a in line] for line in initial_matrix],
                     'auxiliary': [fingerprint(a) for a in initial_auxiliary],
                     'literal_steps': literal_steps},
        'source_hashes': {s: sha256((root/s).read_bytes()).hexdigest() for s in sources},
        'solver_calls': 0, 'numerical_root_solves': 0, 'quadrature_calls': 0,
        'numerical_log_or_sqrt_calls': 0, 'parameter_trials': 0,
        'scope': 'Exact algebra/state/original binding for the preceding complete analytic implicit arc-energy increase on a compatible inward D1 step. Uniform logistic/arc/inverse bounds are proved in the source, not numerically integrated. No periodic point, divergent orbit or failure of full-excursion compensation is claimed.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
