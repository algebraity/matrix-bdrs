#!/usr/bin/env python3
"""Exact rational premises for the unequal-state secant-energy obstruction."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    started = utc()
    w = F(2) ** -80
    k = [w*w, F(1)]
    c = [w, 1-w]
    r = [F(1, 2), F(1, 2)]
    x, y = 8/w, F(2)
    response = [cj*(1+kj*y)/(1+kj*x)**2 for kj, cj in zip(k, c)]
    z = sum(response)/sum(kj*v for kj, v in zip(k, response))
    ratio = z/x
    assert F(5, 2) < ratio < 3
    assert 1 < y < x < z < 1/(w*w)
    assert 0 < w < F(1, 44) < F(1, 2)
    quarter = F(2) ** -20
    assert quarter**4 == w and quarter < F(1, 56)

    # Pure rational checks of the constants in the COMPLETE analytic proof.
    # They are not an algorithm for evaluating the non-elementary metric.
    assert F(2, 3)+F(1, 36) == F(25, 36) < F(7, 10)
    assert 3*F(7, 10)+F(1, 8) == F(89, 40) < 3
    assert F(28, 5)**2 < 32
    assert F(5, 28)*(2+3*F(7, 10)) == F(41, 56)
    assert F(1, 56)+F(41, 56) == F(3, 4)
    old_kinetic_upper = F(1, 2)*F(3, 4)**2
    assert old_kinetic_upper == F(9, 32)
    potential_lower = F(3, 7)-F(55, 56)*w
    energy_lower = potential_lower-old_kinetic_upper
    assert energy_lower == F(33, 224)-F(55, 56)*w > F(1, 8)
    assert (F(1, 2)-w)*F(6, 7)-w/8 == potential_lower

    K = [k, [F(1), F(1)]]
    A = [x, F(1)]
    qx = [cj/(1+kj*x) for kj, cj in zip(k, c)]
    qy = [cj/(1+kj*y) for kj, cj in zip(k, c)]
    matrix = [[A[i]*K[i][j]*qx[j] for j in range(2)] for i in range(2)]
    auxiliary = [qx[j]/qy[j] for j in range(2)]
    assert min(k+c+r+qx+qy+auxiliary) > 0
    assert min(v for row in matrix for v in row) > 0
    assert sum(c) == sum(r) == 1
    assert [sum(matrix[i][j] for i in range(2)) for j in range(2)] == c
    original_rows = [r[i]/sum(matrix[i][j]*auxiliary[j] for j in range(2)) for i in range(2)]
    actual_input = [qx[j]**2/qy[j] for j in range(2)]
    for i in range(2):
        assert original_rows[i]*A[i] == r[i]/sum(K[i][j]*actual_input[j] for j in range(2))
    assert original_rows[0]*A[0]/(original_rows[1]*A[1]) == z
    # The input's own column ratios and relative original states are exact.
    assert [matrix[0][j]/matrix[1][j] for j in range(2)] == [x*kj for kj in k]
    assert 1/x < y/x < 1 < z/x < 1/(x*w*w)

    root = Path(__file__).resolve().parents[3]
    sources = [
        'proofs/2xn/secant_metric_energy_obstruction/PROOF.md',
        'proofs/2xn/secant_metric_diagonal_dissipation/PROOF.md',
        'proofs/2xn/bernoulli_momentum/PROOF.md',
        'code/2xn/secant_metric_energy_obstruction/check.py',
    ]
    record = dict(
        status='PASS: exact rational premises for the complete analytic energy increase >1/8',
        started_utc=started, stopped_utc=utc(), matrix_shape=[2, 2],
        arithmetic='Exact unbounded integer/Fraction arithmetic; no logarithm, square-root or quadrature approximation',
        period_searched=None, solver=None, solver_variables=0, solver_assertions=0,
        fixed_parameters=dict(w=str(w), k=list(map(str, k)), c=list(map(str, c)),
                              r=list(map(str, r)), rho='1', current=str(x), previous=str(y)),
        next=str(z), next_to_current_ratio=str(ratio),
        positive_original_input=[[str(v) for v in row] for row in matrix],
        positive_original_start=list(map(str, auxiliary)),
        original_update_relative_row_ratio_verified=True,
        all_three_states_strictly_inside_image_interval=True,
        rational_constants=dict(old_metric_length_strict_upper='3/4',
                                old_kinetic_strict_upper=str(old_kinetic_upper),
                                potential_gain_strict_lower=str(potential_lower),
                                energy_gain_strict_lower=str(energy_lower),
                                asserted_energy_gain_strict_lower='1/8'),
        source_hashes={p: hashlib.sha256((root/p).read_bytes()).hexdigest() for p in sources},
        analytic_dependency='Sections 2--4 of the complete proof bound the finite metric integral and potential analytically. This checker verifies their rational premises, not a separate numerical integration.',
        verification='Complete analytic proof plus exact finite premise/original-step checker; independent reviews and specialized Lean binding separate.',
        scope='Rejects one-step monotonicity of the corrected secant-metric geodesic energy on a valid positive original 2x2 update. The 2-column class converges; no periodic orbit, nonconvergence or global2xn theorem is claimed.')
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps({k: record[k] for k in ['status', 'started_utc', 'stopped_utc', 'matrix_shape', 'arithmetic', 'scope']}, indent=2))


if __name__ == '__main__':
    main()
