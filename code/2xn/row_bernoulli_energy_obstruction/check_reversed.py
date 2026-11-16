#!/usr/bin/env python3
"""Reconstruct the rank-one reversed-energy exponential using exact rationals."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime, timezone
import argparse
import hashlib
import json


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    a, rho, k, x, y = F(3,4), F(3), F(3), F(2), F(2)
    A = 1/(1+k*x)**2
    B, C = k*A, k*k*A
    z = rho*(A+y*B)/(B+y*C)
    assert z == 1 and 4*a == 3
    # Exp(4[V(z)-V(x)+psi_a(log(x/z))-psi_a(log(y/x))]).
    # Here y=x, so the last old kinetic term vanishes exactly.
    potential = ((1+k*z)/(1+k*x))**4 * (x/z)**3
    kinetic = ((1-a)+a*z/x)**4 * (x/z)**3
    powered_gap = potential*kinetic
    assert powered_gap == F(2500,2401) == F(50,49)**2 and powered_gap > 1
    result = dict(status='PASS', started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fractions; no numerical logarithm',
        a=str(a),rho=str(rho),k=str(k),current=str(x),previous=str(y),next=str(z),
        potential_exponential_factor=str(potential),kinetic_exponential_factor=str(kinetic),
        exp_four_energy_gap=str(powered_gap),
        scope='Reconstructs original rank-one update and reversed-energy expression; '
              'positive gap follows from monotonicity of exp. No divergence claim.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__ == '__main__':
    main()
