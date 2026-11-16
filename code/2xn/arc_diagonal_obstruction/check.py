#!/usr/bin/env python3
"""Exact rational obstruction to global diagonal contraction in column arc length."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
import argparse
import hashlib
import json
import sys
sys.set_int_max_str_digits(0)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    source = Path('results/2xn/projective_log_energy_obstruction/certificate.json')
    data = json.loads(source.read_text())
    k, c = list(map(F,data['k'])), list(map(F,data['c']))
    rho, x = F(data['rho']), F(data['current'])
    assert k == [F(2)**e for e in [-28,-31,13,34,25]]
    assert c == [F(v,4195377) for v in [16,4194304,1,1024,32]]
    assert rho == F(1,16) and x == F(9,1879048192)
    assert sum(c) == 1 and min(k+c+[rho,x]) > 0
    def moments(v):
        Q = sum(cj*kj/(1+kj*v) for kj,cj in zip(k,c))
        C = sum(cj*kj**2/(1+kj*v)**2 for kj,cj in zip(k,c))
        return Q, C, C-Q*Q
    Q, C, G = moments(x)
    T = rho*(1-x*Q)/Q
    QT, CT, GT = moments(T)
    assert T == F(127419804378485476070842593303050106346997195127,
                  103118901613060457311080337207133145246776663037968384)
    assert G > 0 and GT > 0
    assert rho/max(k) < min(x,T) and max(x,T) < rho/min(k)
    squared = rho*rho*G*GT/(Q**4)
    assert squared > F(51,50) > 1
    result = dict(status='PASS',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        frozen_source=str(source),frozen_source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fraction arithmetic; no numerical square roots or logarithms',
        k=list(map(str,k)),c=list(map(str,c)),rho=str(rho),x=str(x),T=str(T),
        Q=str(Q),C=str(C),G=str(G),Q_at_T=str(QT),C_at_T=str(CT),G_at_T=str(GT),
        arc_diagonal_derivative_squared=str(squared),strict_threshold='51/50',
        exact_threshold_cross_difference=str(50*squared.numerator-51*squared.denominator),
        attainable_interval=[str(rho/max(k)),str(rho/min(k))],
        solver=None,solver_variables=0,solver_assertions=0,
        scope='One positive2x5 model and attainable state refute global derivative<=1 in '
              'the specific column-arc coordinate. No two-row divergence or general-coordinate obstruction.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:result[k] for k in ('status','started_utc','stopped_utc',
        'checker_sha256','strict_threshold','scope')},indent=2))


if __name__ == '__main__':
    main()
