"""Exact algebra behind the preceding qualitative rank-three theorem.

This does not compute an admissible epsilon, a compact cover or an orbit.
It differentiates the actual column map at its fixed direction and checks
the displayed eigenstructure and common quadratic-form identities.
"""

import argparse
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path

import sympy as S


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    M, epsilon = S.symbols('M epsilon', positive=True)
    a = (M+1)/2
    kernel = S.Matrix([[1+epsilon, a, M],
                       [a, a+epsilon, a],
                       [M, a, 1+epsilon]])
    total = 3*a+epsilon
    one = S.ones(3, 1)
    identities = []

    def check_zero(name, value):
        values = list(value) if isinstance(value, S.MatrixBase) else [value]
        assert all(S.cancel(v) == 0 for v in values), name
        identities.append(name)

    check_zero('all row sums', kernel*one-total*one)
    check_zero('all column sums', kernel.T*one-total*one)
    v1, v2 = S.Matrix([1, 0, -1]), S.Matrix([1, -2, 1])
    check_zero('first mean-zero eigenvector', kernel*v1-(epsilon-(M-1))*v1)
    check_zero('second mean-zero eigenvector', kernel*v2-epsilon*v2)
    check_zero('rank-three determinant factor', kernel.det()-total*epsilon*(epsilon-(M-1)))
    check_zero('orthogonal mean-zero basis', v1.dot(v2))

    # Independently differentiate the actual rational column map. Evaluate
    # its derivative at the positive fixed vector before simplifying.
    q = S.Matrix(S.symbols('q0:3', positive=True))
    row_update = [(S.Rational(1, 3)/(kernel*q)[i]) for i in range(3)]
    column_den = kernel.T*S.Matrix(row_update)
    column_map = S.Matrix([S.Rational(1, 3)/column_den[j] for j in range(3)])
    at_one = dict(zip(q, [S.Integer(1)]*3))
    actual_jac = column_map.jacobian(q).subs(at_one)
    check_zero('actual column fixed vector', column_map.subs(at_one)-one)
    check_zero('actual fixed column-map derivative', actual_jac-kernel.T*kernel/total**2)
    projection = S.eye(3)-S.ones(3)/3
    projected = projection*actual_jac*projection
    check_zero('projective Jacobian first eigenvalue', projected*v1-((M-1-epsilon)/total)**2*v1)
    check_zero('projective Jacobian second eigenvalue', projected*v2-(epsilon/total)**2*v2)
    limit = kernel/(3*total)
    check_zero('original limiting row marginals', limit*one-one/3)
    check_zero('original limiting column marginals', limit.T*one-one/3)
    check_zero('attained opposite-corner cross-ratio', kernel[0, 2]*kernel[2, 0]/(kernel[0, 0]*kernel[2, 2])-M**2/(1+epsilon)**2)

    Q = S.Matrix([[5, -1], [-1, 2]])
    cap = S.Rational(19, 20)
    A0 = S.Matrix([[0, 0], [1, 0]])
    A1 = S.Matrix([[S.Rational(8, 9), -S.Rational(4, 9)], [1, 0]])
    gap0 = cap*Q-A0.T*Q*A0
    gap1 = cap*Q-A1.T*Q*A1
    check_zero('zero eigenvalue quadratic gap', gap0-S.Matrix([[55, -19], [-19, 38]])/20)
    check_zero('four-ninths quadratic gap', gap1-S.Matrix([[935, 941], [941, 1478]])/1620)
    assert Q[0, 0] > 0 and Q.det() == 9
    assert gap0[0, 0] > 0 and gap0.det()*20**2 == 1729 > 0
    assert gap1[0, 0] > 0 and gap1.det()*1620**2 == 496449 > 0
    t = S.symbols('t', real=True)
    At = (1-t)*A0+t*A1
    check_zero('entire-interval quadratic convexity identity',
               (1-t)*A0.T*Q*A0+t*A1.T*Q*A1-At.T*Q*At
               -t*(1-t)*(A1-A0).T*Q*(A1-A0))

    root = Path(__file__).resolve().parents[3]
    paths = ['code/3x3/symmetric_rank_three_convergence/check_algebra.py',
             'proofs/3x3/symmetric_rank_three_convergence/PROOF.md',
             'results/3x3/symmetric_rank_three_convergence/SOURCE_MANIFEST.json']
    out = {
        'status': 'PASS exact symbolic fixed-map and common-norm identities',
        'started_utc': started, 'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'arithmetic': 'Exact SymPy rational functions; no floating arithmetic or intervals',
        'sympy_version': S.__version__,
        'identities': identities,
        'positive_quadratic_determinants': {'Q': '9', 'first_gap_numerator': '1729', 'second_gap_numerator': '496449'},
        'source_hashes': {p: sha256((root/p).read_bytes()).hexdigest() for p in paths},
        'solver_calls': 0, 'compiler_calls': 0, 'trajectory_steps': 0,
        'effective_epsilon_computed': False,
        'scope': 'Algebra supporting the complete qualitative rank-three analytic proof. Global entry and positive epsilon existence are the written compactness argument, not symbolic sample evidence. No unrestricted3x3 or machine-checked theorem asserted.',
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
