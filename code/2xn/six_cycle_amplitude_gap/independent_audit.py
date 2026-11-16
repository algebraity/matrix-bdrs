#!/usr/bin/env python3
"""Independent characteristic-polynomial and direct mixture-curvature calibration."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path
import sympy as sp


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    m, lam = sp.symbols('independent_mu independent_eigenvalue')
    shift = sp.zeros(6)
    for i in range(6):
        shift[i, (i+1) % 6] = 1
    operator = shift - 2*m*sp.eye(6) + m*shift.T
    normal = operator.T * operator
    actual = sp.Poly(normal.charpoly(lam).as_expr(), lam, m)
    first = 3*(m-sp.Rational(1,2))**2+sp.Rational(1,4)
    second = 1+m+7*m*m
    third = (1+3*m)**2
    expected = sp.Poly((lam-(1-m)**2)*(lam-first)**2*(lam-second)**2*(lam-third), lam, m)
    assert actual == expected
    assert all(sp.expand(value) == 0 for value in
               normal*sp.ones(6,1) - (1-m)**2*sp.ones(6,1))
    curvature = 0
    for p in [F(1,10000),F(1,100),F(1,3),F(1,2),F(2,3),F(99,100),F(9999,10000)]:
        for mu in [F(0),F(1,10000),F(1,4),F(1,2),F(99,100),F(9999,10000)]:
            for E in [F(2)**exponent for exponent in [-20,-10,-2,0,2,10,20]]:
                q = p*E/(1-p+p*E)
                bar = (1-mu)*p+mu*q
                bar_first = -mu*q*(1-q)
                bar_second = mu*q*(1-q)*(1-2*q)
                # Direct differentiation of h-logit(bar), not the softplus formula.
                R_second = -bar_second/(bar*(1-bar)) + bar_first**2*(1-2*bar)/(bar**2*(1-bar)**2)
                A = (1-mu)*p*(1-p)
                B = p*(mu+(1-mu)*p)
                C = (1-p)*(1-(1-mu)*p)
                softplus_difference = C*A*E/(C+A*E)**2-A*B*E/(A+B*E)**2
                assert R_second == softplus_difference and abs(R_second) <= F(1,4)
                if E == 1:
                    assert -bar_first/(bar*(1-bar)) == mu
                curvature += 1
    amplitude = (F(1,8))/(6*F(9,32)**2)
    log_upper = 2*F(1,4)+2*F(1,4)**3/(3*(1-F(1,4)**2))
    assert amplitude == F(64,243) and log_upper == F(23,45)
    assert amplitude-log_upper**2 == F(13,6075)>0
    proof = Path('proofs/2xn/six_cycle_amplitude_gap/PROOF.md')
    result = dict(status='PASS', started_utc=start, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  full_six_by_six_characteristic_polynomial_exact=True,
                  method='Exact symbolic characteristic polynomial; direct Fraction first/second derivatives of mixed Bernoulli probability',
                  direct_mixture_curvature_controls=curvature, squared_log_amplitude=str(amplitude),
                  rational_log_upper=str(log_upper), positive_squared_gap=str(amplitude-log_upper**2),
                  sympy_version=sp.__version__, proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
                  auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  solver=None, solver_variables=0, solver_assertions=0,
                  scope='Independent finite calibration of the complete uniform six-cycle amplitude proof; no physical periodic witness or global convergence theorem.')
    assert not args.out.exists()
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__ == '__main__':
    main()
