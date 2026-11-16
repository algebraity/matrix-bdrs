#!/usr/bin/env python3
"""Exact finite controls for common-measure Hermite and cross-minor identities."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
from itertools import combinations
import json
from pathlib import Path


def utc():
    return datetime.now(timezone.utc).isoformat()


def determinant(matrix):
    rows = [list(row) for row in matrix]
    result = F(1)
    for j in range(len(rows)):
        pivot = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if pivot is None:
            return F(0)
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            result = -result
        value = rows[j][j]
        result *= value
        for i in range(j+1, len(rows)):
            factor = rows[i][j]/value
            for h in range(j+1, len(rows)):
                rows[i][h] -= factor*rows[j][h]
    return result


def product(values):
    result = F(1)
    for value in values:
        result *= value
    return result


def vandermonde(values):
    return product(values[j]-values[i] for i in range(len(values)) for j in range(i+1, len(values)))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    started = utc()
    supports = [
        [F(2)], [F(1, 4), F(3)], [F(1, 3), F(2), F(7)],
        [F(1, 4), F(1, 4), F(5), F(9)],
        [F(1, 8), F(1, 2), F(2), F(8), F(32)],
        [F(1, 16), F(1, 3), F(1), F(3), F(9), F(64)],
    ]
    xs = [F(1, 3), F(2), F(5), F(11), F(17), F(23)]
    columns = [
        [F(1, 2), F(3), F(7), F(13), F(19), F(29)],
        [F(2), F(4), F(11), F(16), F(23), F(31)],
    ]
    minor_cases = entry_cases = hermite_cases = cauchy_cases = 0
    rank_cases = []
    for poles in supports:
        raw = [F(i+1) for i in range(len(poles))]
        weights = [v/sum(raw) for v in raw]
        distinct = len(set(poles))
        def Q(x):
            return sum(c/(x+s) for c, s in zip(weights, poles))
        def D(x):
            return sum(c/(x+s)**2 for c, s in zip(weights, poles))
        def G(x, y, nu):
            return sum(c*s**nu/((x+s)*(y+s)) for c, s in zip(weights, poles))
        for ys in columns:
            for x in xs:
                for y in ys:
                    for nu in [0, 1]:
                        if x == y:
                            expected = D(x) if nu == 0 else Q(x)-x*D(x)
                        else:
                            expected = (Q(x)-Q(y))/(y-x) if nu == 0 else (x*Q(x)-y*Q(y))/(x-y)
                        assert G(x, y, nu) == expected
                        entry_cases += 1
            for r in range(1, 7):
                row = xs[:r]
                col = ys[:r]
                for nu in [0, 1]:
                    actual = determinant([[G(x, y, nu) for y in col] for x in row])
                    expanded = F(0)
                    for indices in combinations(range(len(poles)), r):
                        ps = [poles[i] for i in indices]
                        denominator = product((x+s)*(y+s) for x, y in zip(row, col) for s in ps)
                        expanded += product(weights[i]*poles[i]**nu for i in indices)*vandermonde(ps)**2/denominator
                        for nodes in [row, col]:
                            cauchy = determinant([[1/(x+s) for s in ps] for x in nodes])
                            exact = vandermonde(nodes)*vandermonde(ps)/product(x+s for x in nodes for s in ps)
                            assert cauchy == exact
                            cauchy_cases += 1
                    expanded *= vandermonde(row)*vandermonde(col)
                    assert actual == expanded
                    assert (actual > 0) if distinct >= r else (actual == 0)
                    minor_cases += 1
                    rank_cases.append(dict(columns=len(poles), distinct_poles=distinct,
                                           order=r, nu=nu, strict=actual > 0))

        physical_k = [1/s for s in poles]
        for rho in [F(1, 7), F(1), F(11)]:
            for x, y in [(F(1), F(1)), (F(2), F(1, 3)),
                         (F(1, 7), F(9)), (F(13), F(2)), (F(2, 3), F(5, 4))]:
                response = [c*(1+k*y)/(1+k*x)**2 for c, k in zip(weights, physical_k)]
                z = rho*sum(response)/sum(k*v for k, v in zip(physical_k, response))
                A = z-rho*y+2*rho*x
                B = (y-x)*(z+rho*x)
                assert A*Q(x)+B*D(x) == rho*sum(weights)
                for s in poles+[F(1, 5), F(1), F(23)]:
                    direct = (s+y)*(z-rho*s)/(s+x)**2
                    assert direct == -rho+A/(s+x)+B/(s+x)**2
                hermite_cases += 1
    root = Path(__file__).resolve().parents[3]
    proof = root/'proofs/2xn/stieltjes_hermite_total_positivity/PROOF.md'
    record = dict(status='PASS', started_utc=started, stopped_utc=utc(),
                  arithmetic='Exact unbounded integer/Fraction determinant and finite-sum identities',
                  source_hashes={str(proof.relative_to(root)): hashlib.sha256(proof.read_bytes()).hexdigest(),
                                 str(Path(__file__).resolve().relative_to(root)): hashlib.sha256(Path(__file__).read_bytes()).hexdigest()},
                  controls=dict(supports=len(supports), cross_minor_cases=minor_cases,
                                loewner_entry_cases=entry_cases, cauchy_determinants=cauchy_cases,
                                independent_single_transition_hermite_cases=hermite_cases,
                                maximum_minor_order=6, repeated_support_included=True,
                                overlapping_observation_knots_included=True),
                  rank_cases=rank_cases, solver=None, solver_variables=0, solver_assertions=0,
                  precision='Exact rational; no floating point or interval arithmetic',
                  scope='Finite controls of the separately proved universal Hermite/total-positivity identities. Noncyclic transitions are generated individually; no periodic word, feasibility/exclusion, interpolation converse or global convergence is claimed.')
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps({k: record[k] for k in ['status', 'started_utc', 'stopped_utc', 'controls', 'scope']}, indent=2))


if __name__ == '__main__':
    main()
