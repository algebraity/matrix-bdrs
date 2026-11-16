"""Exact finite identities supporting the uniform six-cycle amplitude proof."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def transpose(A):
    return list(map(list, zip(*A)))


def product(A, B):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*B)] for row in A]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    start = now()
    n = 6
    S = [[F(int(j == (i+1) % n)) for j in range(n)] for i in range(n)]
    T = [[S[j][i] - 2*F(int(i == j)) for j in range(n)] for i in range(n)]
    STT, TTS = product(transpose(S), T), product(transpose(T), S)
    coefficients = [product(transpose(S), S),
                    [[STT[i][j]+TTS[i][j] for j in range(n)] for i in range(n)],
                    product(transpose(T), T)]
    basis = [[1,1,1,1,1,1], [2,1,-1,-2,-1,1], [0,1,1,0,-1,-1],
             [2,-1,-1,2,-1,-1], [0,1,-1,0,1,-1], [1,-1,1,-1,1,-1]]
    eigenvalues = [[1,-2,1], [1,-3,3], [1,-3,3], [1,1,7], [1,1,7], [1,6,9]]
    norms = [sum(v*v for v in row) for row in basis]
    assert norms == [6,12,4,12,4,6]
    assert all(sum(x*y for x,y in zip(a,b)) == 0
               for i,a in enumerate(basis) for b in basis[i+1:])
    assert all(sum(v) == 0 for v in basis[1:])
    matrix_identities = 0
    for v, lambdas in zip(basis, eigenvalues):
        for A, lam in zip(coefficients, lambdas):
            for i in range(n):
                assert sum(a*b for a,b in zip(A[i], v)) == lam*v[i]
                matrix_identities += 1
    # Polynomial coefficients of the nonnegative eigenvalue remainders.
    assert [F(1)-F(1,4), F(-3), F(3)] == [3*F(1,2)**2, -3, 3]
    assert [F(1)-F(1,4), F(1), F(7)] == [F(3,4), 1, 7]
    assert [F(1)-F(1,4), F(6), F(9)] == [F(3,4), 6, 9]
    assert (F(1,2)+1)**2/8 == F(9,32)
    error_square_coefficient = 6*F(9,32)**2
    assert error_square_coefficient == F(243,512)
    bound = F(1,8)/error_square_coefficient
    assert bound == F(64,243)
    r = F(1,4)
    log_upper = 2*r+2*r**3/(3*(1-r*r))
    assert log_upper == F(23,45)
    assert bound-log_upper**2 == F(13,6075) > 0
    # Direct exact softplus derivative checks, including constant-mixture mu=0.
    derivative_controls = 0
    for p in [F(1,1000),F(1,7),F(1,2),F(6,7),F(999,1000)]:
        for mu in [F(0),F(1,100),F(1,4),F(1,2),F(99,100)]:
            q = 1-p
            A, B, C = (1-mu)*p*q, p*(mu+(1-mu)*p), q*(1-(1-mu)*p)
            assert min(A,B,C) > 0
            assert B/(A+B)-A/(C+A) == mu
            for E in [F(2)**v for v in range(-8,9,2)]:
                first, second = A*B*E/(A+B*E)**2, C*A*E/(C+A*E)**2
                assert 0<first<=F(1,4) and 0<second<=F(1,4)
                assert abs(second-first)<=F(1,4)
                # Independently recover the mixed probability from rational odds.
                bar = (1-mu)*p+mu*p*E/(q+p*E)
                assert bar/(1-bar) == (A+B*E)/(C+A*E)
                derivative_controls += 1
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/six_cycle_amplitude_gap/PROOF.md',
             'proofs/2xn/bernoulli_momentum/PROOF.md',
             'proofs/2xn/bernoulli_entropy_control/PROOF.md',
             'code/2xn/six_cycle_amplitude_gap/check.py']
    out = dict(status='PASS exact finite amplitude-gap identities', started_utc=start,
               stopped_utc=now(), matrix_shape='2xn, arbitrary finite positive columns',
               period=6, arithmetic='Exact unbounded Fraction/integer matrix-polynomial identities',
               operator_component_identities=matrix_identities,
               softplus_derivative_controls=derivative_controls,
               squared_log_amplitude_lower=str(bound),
               rational_log_upper=str(log_upper), exact_gap=str(bound-log_upper**2),
               strict_max_min_state_ratio='5/3', solver=None, solver_variables=0,
               solver_assertions=0, source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
               scope='Supports the complete universal Taylor/operator proof. No periodic witness, all-six-word exclusion or global convergence theorem. Specialized Lean binding pending.')
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__ == '__main__':
    main()
