"""Exact algebra and finite physical controls for the two-row contrast bound.

No solver, numerical quadrature, floating arithmetic or convergence search.
Universal inequalities are proved in the analytic source, not by fixtures.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path

import sympy as s


def utc():
    return datetime.now(timezone.utc).isoformat()


def mul(a, b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2))
                       for j in range(2)) for i in range(2))


def transpose(a):
    return tuple(zip(*a))


def defect(alpha, beta):
    Q = ((F(5), F(-1)), (F(-1), F(2)))
    A = ((alpha, -beta), (F(1), F(0)))
    product = mul(mul(transpose(A), Q), A)
    return tuple(tuple(F(99, 100)*Q[i][j]-product[i][j]
                       for j in range(2)) for i in range(2))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    started = utc()
    g, m, z, alpha, beta, u, v = s.symbols('g m z alpha beta u v')
    chi = (g-1)/(g+1)
    identities = []

    def identity(name, left, right):
        assert s.cancel(left-right) == 0, name
        identities.append(name)

    identity('tilted total variation gap',
             chi-(g**2-m)*(m-1)/((g**2-1)*m),
             (m-g)**2/((g**2-1)*m))
    identity('logistic range gap',
             chi-(g**2-1)*z/((1+z)*(1+g**2*z)),
             chi*(1-g*z)**2/((1+z)*(1+g**2*z)))
    Q = s.Matrix([[5, -1], [-1, 2]])
    A = s.Matrix([[alpha, -beta], [1, 0]])
    B = s.Rational(99, 100)*Q-A.T*Q*A
    expected = s.Matrix([[s.Rational(59, 20)+2*alpha-5*alpha**2,
                          -s.Rational(99, 100)-beta+5*alpha*beta],
                         [-s.Rational(99, 100)-beta+5*alpha*beta,
                          s.Rational(99, 50)-5*beta**2]])
    for i, j in ((0, 0), (0, 1), (1, 1)):
        identity(f'quadratic matrix entry {i}{j}', B[i, j], expected[i, j])
    U, V = s.Rational(23, 25), s.Rational(23, 50)
    interpolated = s.zeros(2)
    for aa, wa in ((0, 1-alpha/U), (U, alpha/U)):
        for bb, wb in ((0, 1-beta/V), (V, beta/V)):
            interpolated += wa*wb*B.subs({alpha: aa, beta: bb})
    extra = s.diag(5*alpha*(U-alpha), 5*beta*(V-beta))
    for i, j in ((0, 0), (0, 1), (1, 1)):
        identity(f'corner interpolation entry {i}{j}',
                 B[i, j], (interpolated+extra)[i, j])
    energy = (s.Matrix([u, v]).T*Q*s.Matrix([u, v]))[0]
    identity('energy lower bound gap', energy-u**2-v**2, (v-u)**2+3*u**2)
    identity('energy upper bound gap', 6*(u**2+v**2)-energy, (u+v)**2+3*v**2)
    expected_corners = ((F(0), F(0), F(59, 20), F(48609, 10000)),
                        (F(23, 25), F(0), F(279, 500), F(6237, 50000)),
                        (F(0), F(23, 50), F(59, 20), F(3087, 5000)),
                        (F(23, 25), F(23, 50), F(279, 500), F(1773, 25000)))
    corners = []
    for aa, bb, lead, determinant in expected_corners:
        matrix = defect(aa, bb)
        det = matrix[0][0]*matrix[1][1]-matrix[0][1]*matrix[1][0]
        assert matrix[0][0] == lead > 0 and det == determinant > 0
        corners.append({'alpha': str(aa), 'beta': str(bb),
                        'leading_entry': str(lead), 'determinant': str(det)})
    assert F(441, 961) < F(23, 50)
    assert F(26, 5)**2 == F(676, 25) and F(676, 25) > 27

    configurations = (((F(1),), (F(3),)),
                      ((F(1), F(5), F(25)), (F(1, 3),)*3),
                      ((F(2), F(7), F(1352, 25)), (F(1, 5), F(2, 5), F(2, 5))),
                      ((F(1, 100), F(1, 100), F(169, 625)),
                       (F(1, 1000), F(7), F(4, 5))))
    state_pairs = ((F(1), F(1)), (F(1, 1000), F(1000)),
                   (F(1000), F(1, 1000)), (F(7, 3), F(19, 11)),
                   (F(1, 10**20), F(10**20)))
    fixtures = 0
    for k, c in configurations:
        assert min(k) > 0 and min(c) > 0 and max(k)/min(k) <= F(676, 25)
        for x, y in state_pairs:
            weights = tuple(cc*(1+kk*y)/(1+kk*x)**2 for kk, cc in zip(k, c))
            N, D = sum(weights), sum(kk*w for kk, w in zip(k, weights))
            Nx = sum(-2*cc*kk*(1+kk*y)/(1+kk*x)**3 for kk, cc in zip(k, c))
            Dx = sum(-2*cc*kk**2*(1+kk*y)/(1+kk*x)**3 for kk, cc in zip(k, c))
            Ny = sum(cc*kk/(1+kk*x)**2 for kk, cc in zip(k, c))
            Dy = sum(cc*kk**2/(1+kk*x)**2 for kk, cc in zip(k, c))
            actual_alpha, actual_beta = x*(Nx/N-Dx/D), -y*(Ny/N-Dy/D)
            q1 = tuple(w/N for w in weights)
            q0 = tuple(kk*w/D for kk, w in zip(k, weights))
            P = lambda at: tuple(kk*at/(1+kk*at) for kk in k)
            difference = lambda at: sum((a-b)*p for a, b, p in zip(q0, q1, P(at)))
            assert actual_alpha == 2*difference(x) and actual_beta == difference(y)
            assert F(0) <= actual_alpha <= F(23, 25)
            assert F(0) <= actual_beta <= F(23, 50)
            tv = sum(abs(a-b) for a, b in zip(q0, q1))/2
            assert tv <= F(21, 31)
            for at in (x, y):
                span = max(P(at))-min(P(at))
                assert span <= F(21, 31)
                assert 0 <= difference(at) <= tv*span
            matrix = defect(actual_alpha, actual_beta)
            assert matrix[0][0] > 0
            assert matrix[0][0]*matrix[1][1]-matrix[0][1]*matrix[1][0] > 0
            fixtures += 1
    root = Path(__file__).resolve().parents[3]
    proof = root/'proofs/2xn/quadratic_crossratio_convergence/PROOF.md'
    record = {'status': 'PASS exact quadratic/probability identities and finite physical controls',
              'started_utc': started, 'stopped_utc': utc(),
              'symbolic_identities': identities, 'identity_count': len(identities),
              'corner_positive_definite_checks': corners, 'physical_fixtures': fixtures,
              'contrast_bound': '676/25', 'energy_contraction_factor': '99/100',
              'arithmetic': 'Exact Sympy rational identities and unbounded Fraction sums',
              'sympy_version': s.__version__, 'solver_calls': 0,
              'source_hashes': {str(p): hashlib.sha256(p.read_bytes()).hexdigest()
                                for p in (Path(__file__), proof)},
              'scope': 'Algebra and finite code controls; universal convergence follows '
                       'from the complete analytic argument. Specialized Lean still separate.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps(record, indent=2))


if __name__ == '__main__':
    main()
