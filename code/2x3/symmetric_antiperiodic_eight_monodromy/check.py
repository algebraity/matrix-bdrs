"""Independent raw finite-column Fraction calibration; no solver call."""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def raw(M, eta, x, y):
    ratios = (1/M, F(1), M)
    masses = (eta, F(1), eta)
    moments = [sum(w*k**j/(1+k*x)**2 for k, w in zip(ratios, masses))
               for j in range(3)]
    slopes = [sum(-2*w*k**(j+1)/(1+k*x)**3
                  for k, w in zip(ratios, masses)) for j in range(3)]
    A, B, C = moments
    Ax, Bx, Cx = slopes
    N, D = A+y*B, B+y*C
    alpha = x*((Ax+y*Bx)/N-(Bx+y*Cx)/D)
    lag = y*(B/N-C/D)
    assert 0 < -lag < 1
    return N/D, ((alpha, lag), (F(1), F(0))), N, D


def product(left, right):
    return tuple(tuple(sum(left[i][k]*right[k][j] for k in range(2))
                       for j in range(2)) for i in range(2))


def shifted_det(matrix, sign):
    return ((1+sign*matrix[0][0])*(1+sign*matrix[1][1])
            - matrix[0][1]*matrix[1][0])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', required=True)
    args = parser.parse_args()
    started = utc()
    source = Path(__file__).with_name('polynomials.py')
    spec = importlib.util.spec_from_file_location('monodromy_proposal', source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    fixtures = ((F(2), F(3, 4), F(3, 2), F(4, 3)),
                (F(3), F(1, 2), F(2), F(1)),
                (F(11, 4), F(2, 3), F(5, 4), F(3, 2)))
    count = products = reciprocal = determinant_checks = 0
    for M in (F(3, 2), F(2), F(3), F(5), F(17)):
        T = M+1/M
        for e, f in ((F(1), F(1)), (F(1), F(3)), (F(7), F(2))):
            for d, a, q, p in fixtures:
                actual = ((F(1), F(0)), (F(0), F(1)))
                charts = ((F(1), d, F(1), p), (a, F(1), F(1), d),
                          (q, F(1), a, F(1)), (p, F(1), q, F(1)))
                for U, V, Y, R in charts:
                    x, y = U/V, Y/R
                    response, jac, Nphys, Dphys = raw(M, e/f, x, y)
                    N, D, *_ = module.response_derivatives(T, e, f, U, V, Y, R)
                    num, den = module.log_jacobian_numerator(T, e, f, U, V, Y, R)
                    assert N > 0 and D > 0 and den > 0
                    assert N/D == response
                    clearing = f*R*(U+V)**2*(V**2+T*U*V+U**2)**2/V**2
                    assert N == clearing*Nphys and D == clearing*Dphys
                    assert all(num[2*i+j]/den == jac[i][j]
                               for i in range(2) for j in range(2))
                    inv_response, inv_jac, *_ = raw(M, e/f, 1/x, 1/y)
                    assert inv_response*response == 1 and inv_jac == jac
                    reciprocal += 1
                    actual = product(jac, actual)
                    count += 1
                num, den = module.anti8_half_product(T, e, f, d, a, q, p)
                assert den > 0
                assert all(num[2*i+j]/den == actual[i][j]
                           for i in range(2) for j in range(2))
                for sign in (-1, 1):
                    assert module.index_numerator(num, den, sign) == (
                        den**2*shifted_det(actual, sign))
                    determinant_checks += 1
                products += 1
    proof = Path('proofs/2x3/symmetric_antiperiodic_eight_monodromy/PROOF.md')
    receipt = {'status': 'PASS exact raw finite-column calibration',
               'started_utc': started, 'stopped_utc': utc(),
               'arithmetic': 'unbounded exact Fraction',
               'physical_log_jacobians': count,
               'raw_clearing_factor_checks': 2*count,
               'reciprocity_derivative_checks': reciprocal,
               'four_step_temporal_products': products,
               'cleared_determinant_checks': determinant_checks,
               'files': {str(p): hashlib.sha256(p.read_bytes()).hexdigest()
                         for p in (source, Path(__file__), proof)},
               'solver_calls': 0, 'phase_feasibility_asserted': False,
               'scope': 'Finite implementation calibration only; universal algebra '
                        'in proof. No periodic orbit, index theorem formalization '
                        'or production cut asserted.'}
    Path(args.output).write_text(json.dumps(receipt, indent=2)+'\n')
    print(json.dumps(receipt, indent=2))


if __name__ == '__main__':
    main()
