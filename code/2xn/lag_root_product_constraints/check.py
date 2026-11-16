"""Exact monotonicity and rational lag-root controls for six-word product cuts."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def moments(k, c, x):
    return [sum(cc*kk**p/(1+kk*x)**2 for kk, cc in zip(k, c)) for p in range(3)]


def transition(A, B, C, rho, y):
    return rho*(A+y*B)/(B+y*C)


def quadratic(A, B, C, rho, q):
    return C*q*q+(1-rho)*B*q-rho*A


def old_cuts(word):
    a, b, c, d, e, f = word
    assert a == 1
    return [b*d*f*f < e*c*c, b*e*e < f*c*c, c*f*f < e*b*b]


def new_cuts(word):
    a, b, c, d, e, f = word
    return [b*f < a*e, b*d < c*e, a*c < d*f, a*c < e*e, b*b < d*f]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    fixtures = [([F(3), F(3)], [F(1), F(2)]),
                ([F(1, 19), F(19)], [F(1, 2), F(1, 2)]),
                ([F(1, 4), F(1), F(4)], [F(2, 7), F(3, 7), F(2, 7)]),
                ([F(2)**a for a in [27, 22, 18, 53, -2]],
                 [F(a, 68736352257) for a in [1, 2**16, 2**36, 2**24, 2**15]])]
    current = [F(1, 100), F(1), F(100)]
    comparisons = roots = bracket_controls = current_order_controls = 0
    for k, masses in fixtures:
        nonconstant = min(k) < max(k)
        for x in current:
            A, B, C = moments(k, masses, x)
            variance = A*C-B*B
            assert variance >= 0 and (variance > 0) == nonconstant
            # The root can be chosen rational by calibrating rho; no root approximation.
            for q in [F(1, 5), F(1), F(5)]:
                rho = q*(B+q*C)/(A+q*B)
                assert rho > 0 and quadratic(A, B, C, rho, q) == 0
                discriminant = (1-rho)**2*B*B+4*C*rho*A
                assert discriminant > 0 and -rho*A < 0 < C
                roots += 1
                for factor in [F(1, 4), F(1, 2), F(1), F(2), F(4)]:
                    y = factor*q
                    z = transition(A, B, C, rho, y)
                    assert z > 0
                    assert z-q == rho*variance*(q-y)/((B+y*C)*(B+q*C))
                    if not nonconstant:
                        assert z == q
                    elif y < q:
                        assert y < q < z and y*z < q*q
                    elif y > q:
                        assert z < q < y and q*q < y*z
                    else:
                        assert z == q == y
                    if nonconstant and y != q:
                        bracket_controls += 1
                # Q at another current is ordered by testing its root polynomial at q.
                for factor in [F(1, 3), F(3)]:
                    other = factor*x
                    AA, BB, CC = moments(k, masses, other)
                    at_q = quadratic(AA, BB, CC, rho, q)
                    if nonconstant:
                        assert (at_q > 0) == (other < x)
                        assert at_q != 0
                    else:
                        assert at_q == 0
                    current_order_controls += 1
            for rho in [F(1, 512), F(1), F(8)]:
                for lo, hi in [(F(1, 5), F(1)), (F(1), F(7))]:
                    Flo = transition(A, B, C, rho, lo)
                    Fhi = transition(A, B, C, rho, hi)
                    den = (B+lo*C)*(B+hi*C)
                    assert Flo-Fhi == rho*(hi-lo)*variance/den
                    assert hi*Fhi-lo*Flo == rho*(hi-lo)*(A*B+(lo+hi)*B*B+lo*hi*B*C)/den
                    assert Flo >= Fhi and hi*Fhi > lo*Flo
                    comparisons += 1
        # Actual diagonal fixed point can likewise be chosen rational.
        for fixed in [F(1, 3), F(1), F(7)]:
            A, B, C = moments(k, masses, fixed)
            rho = fixed*(B+fixed*C)/(A+fixed*B)
            assert transition(A, B, C, rho, fixed) == fixed
            assert quadratic(A, B, C, rho, fixed) == 0
    excluded = [[F(x) for x in [1, 3, 10, 18, 6, 2]],
                [F(1), F(3), F(10), F(18), F(11, 2), F(2)]]
    for word in excluded:
        a, b, c, d, e, f = word
        assert a <= f < b < e < c <= d
        assert all(old_cuts(word))
        assert new_cuts(word) == [False, True, True, True, True]
    surviving = [F(1), F(3), F(8), F(10), F(5), F(3, 2)]
    assert all(old_cuts(surviving)) and all(new_cuts(surviving))
    # Homogeneous cut truth is preserved under common state scaling.
    for word in excluded+[surviving]:
        for scale in [F(1, 7), F(1), F(13)]:
            assert new_cuts([scale*x for x in word]) == new_cuts(word)
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/lag_root_product_constraints/PROOF.md',
             'code/2xn/lag_root_product_constraints/check.py',
             'proofs/2xn/six_cycle_ordering/PROOF.md']
    out = dict(status='PASS exact lag-root product-constraint controls',
               started_utc=start, stopped_utc=now(),
               arithmetic='Unbounded Fraction arithmetic; roots exactly calibrated, not approximated',
               rational_positive_roots=roots,
               transition_monotonicity_controls=comparisons,
               strict_geometric_root_brackets=bracket_controls,
               ordered_current_root_polynomial_controls=current_order_controls,
               excluded_ordered_control_words=2,
               surviving_necessary_cut_control_words=1,
               new_normalized_necessary_cuts=['b*f<e', 'b*d<c*e', 'c<d*f', 'c<e^2', 'b^2<d*f'],
               solver=None, solver_variables=0, solver_assertions=0,
               source_hashes={p: hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
               scope='Supports universal monotone lag-root proof. No physical cycle, exhaustive six-word exclusion, general UNSAT, combined formal binding or global convergence.')
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k: v for k, v in out.items() if k != 'source_hashes'}))


if __name__ == '__main__':
    main()
