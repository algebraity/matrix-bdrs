"""Exact binding for the preceding analytic compatible-pair energy guard.

No logarithm, integral, root, floating-point calculation, solver or search
is used. The universal force/integration argument is in the full proof.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path


def moments(k, c, x):
    return tuple(sum(w * a**j / (1+a*x)**2 for a, w in zip(k, c))
                 for j in range(3))


def scalar(k, c, rho, x, y):
    # Direct raw positive quotient, independently from moments().
    weights = [w*(1+a*y)/(1+a*x)**2 for a, w in zip(k, c)]
    return rho*sum(weights)/sum(a*w for a, w in zip(k, weights))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'preserve existing receipts'
    started = datetime.now(timezone.utc).isoformat()

    E, B, L = 2**8, 2**32, 2**120
    A = E+1
    N = 2*(L+E)**2+B*L*(L+1)*A**2
    D = 2*(L+E)**2+B*(L+1)*A**2
    rho = F(N, D)
    k = [F(1), F(L)]
    c = [F(1, 1+B), F(B, 1+B)]
    r = [rho/(1+rho), 1/(1+rho)]
    older, previous, current = F(1), F(1, E), F(1)
    assert sum(c) == sum(r) == 1
    assert min(k+c+r) > 0

    relations = {
        'large pole versus all incoming scales': L > 16*B*A*A,
        'large pole versus incoming ratio': L > 16*E,
        'large pole versus endpoint mass': L > 8*B,
        'middle endpoint bound': 4*A < 3*B,
        'strict full-line force coefficients': L > B*B,
        'incoming ratio domain': E > 6,
        'rho denominator universal bound': F(305, 128) < 3,
        'rho upper literal margin': (6*E*E-5*A*A)*B > 10,
    }
    assert all(relations.values())
    assert D < F(305, 128)*L*L < 3*L*L
    assert N > B*L*L*E*E
    assert F(B*E*E, 3) < rho < F(3*B*E*E, 5)
    assert rho/B < F(1, B)+F(A*A, 2) < F(3*E*E, 5)
    assert 6*E*E-5*A*A == 62971

    my = moments(k, c, previous)
    assert my[0]*my[2] > my[1]**2
    assert rho == (my[1]+older*my[2])/(my[0]+older*my[1])
    assert scalar(k, c, rho, previous, older) == current
    next_state = scalar(k, c, rho, current, previous)
    z_formula = rho*F(A*(L+1)**2+4*B*(L+E),
                        A*(L+1)**2+4*B*L*(L+E))
    assert next_state == z_formula

    pole_ratio = F(L+E, (L+1)**2)
    assert 1 < L*pole_ratio < 1+F(E, L) < F(17, 16)
    assert pole_ratio < F(2, L)
    output_ratio = (A+4*B*pole_ratio)/(A+4*B*L*pole_ratio)
    assert F(E, 5*B) < output_ratio < F(E, 3*B)
    assert F(E**3, 15) < next_state < F(E**3, 5)
    assert 2**20 < next_state < 2**22
    assert 1 < rho/B < 2**16

    force_coefficients = [1+B*L-B-B*B,
                          L*(1+B)-B*(L+B)]
    assert force_coefficients == [B*(L-B-1)+1, L-B*B]
    assert min(force_coefficients) > 0
    # These are the coefficients of odds numerator minus B*denominator;
    # positivity proves the full-line force bound, not only sampled X.
    logarithmic_square_coefficient = 20**2-16*22-F(8**2, 2)
    assert logarithmic_square_coefficient == 16
    analytic_lower_bound = logarithmic_square_coefficient*F(2, 3)**2
    assert analytic_lower_bound == F(64, 9) > 7

    lower, upper = rho/L, rho
    assert 0 < lower < previous < older < upper
    assert scalar(k, c, rho, previous, upper) < current
    assert current < scalar(k, c, rho, previous, lower)
    assert rho*my[1]/my[2] < current < rho*my[0]/my[1]
    recovered = (rho*my[0]-current*my[1])/(current*my[2]-rho*my[1])
    assert recovered == older
    assert lower < next_state < upper

    # Two independent literal original matrix updates.
    K = [k[:], [F(1), F(1)]]
    profile = lambda s: [w/(1+a*s) for a, w in zip(k, c)]
    q_previous, q_older = profile(previous), profile(older)
    row_prefix = [previous, F(1)]
    col_prefix = q_previous[:]
    matrix = [[row_prefix[i]*K[i][j]*col_prefix[j]
               for j in range(2)] for i in range(2)]
    initial_matrix = [line[:] for line in matrix]
    aux = [a/b for a, b in zip(q_previous, q_older)]
    initial_aux = aux[:]
    assert [sum(matrix[i][j] for i in range(2)) for j in range(2)] == c
    steps = []
    for expected in [current, next_state]:
        u = [r[i]/sum(matrix[i][j]*aux[j] for j in range(2))
             for i in range(2)]
        new_aux = [c[j]/sum(matrix[i][j]*u[i] for i in range(2))
                   for j in range(2)]
        matrix = [[u[i]*matrix[i][j]*new_aux[j] for j in range(2)]
                  for i in range(2)]
        row_prefix = [a*b for a, b in zip(row_prefix, u)]
        col_prefix = [a*b for a, b in zip(col_prefix, new_aux)]
        assert row_prefix[0]/row_prefix[1] == expected
        assert matrix == [[row_prefix[i]*K[i][j]*col_prefix[j]
                           for j in range(2)] for i in range(2)]
        assert [sum(matrix[i][j] for i in range(2)) for j in range(2)] == c
        q_expected = profile(expected)
        assert col_prefix[0]/q_expected[0] == col_prefix[1]/q_expected[1] > 0
        assert min(u+new_aux+[a for line in matrix for a in line]) > 0
        steps.append({'cumulative_row_ratio': str(expected),
                      'exact_column_targets': True, 'positive_factors': True})
        aux = new_aux

    root = Path(__file__).resolve().parents[3]
    paths = [
        'proofs/2xn/unequal_row_directed_work/COMPATIBLE_ENERGY_OBSTRUCTION.md',
        'code/2xn/unequal_row_directed_work/check_compatible_energy.py',
        'proofs/2xn/unequal_row_directed_work/PREDECESSOR_ENERGY_TARGET.md',
        'proofs/2xn/unequal_row_directed_work/PROOF.md',
    ]
    out = {
        'status': 'PASS exact compatible direct-energy obstruction binding',
        'started_utc': started,
        'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Unbounded exact Fraction and integers; no transcendental evaluation',
        'matrix_size': [2, 2], 'period_searched': None,
        'solver_calls': 0, 'quadrature_calls': 0, 'numerical_root_solves': 0,
        'parameters': {'E': E, 'B': B, 'L': L, 'rho': str(rho),
                       'ratios': list(map(str, k)), 'columns': list(map(str, c)),
                       'rows': list(map(str, r))},
        'history': {'older': str(older), 'previous': str(previous),
                    'current': str(current), 'next': str(next_state),
                    'D1_strict_membership': True,
                    'unique_positive_predecessor_recovered': True},
        'integer_relations': relations,
        'universal_force_gap_coefficients': force_coefficients,
        'analytic_energy_lower_bound': str(analytic_lower_bound),
        'energy_gap_strictly_greater_than': 7,
        'original': {'matrix': [[str(a) for a in line] for line in initial_matrix],
                     'auxiliary': list(map(str, initial_aux)), 'literal_steps': steps},
        'source_hashes': {p: sha256((root/p).read_bytes()).hexdigest() for p in paths},
        'scope': 'Supports the preceding complete analytic direct E_G increase >7 at a genuine D1 pair after one valid original update. Not a numerical integral, energy approximation, cycle or divergence witness; two-column actual convergence is unaffected.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
