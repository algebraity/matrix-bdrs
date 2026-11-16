#!/usr/bin/env python3
"""Exact linear templates for C4 tail separators with a lower threshold.

The unknown moving separator entries are polynomials in u=t-threshold;
the fixed entry is one. Nonnegative translated coefficient lists suffice
for all real u>=0. SAT is a separator candidate, never a matrix failure.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from math import comb
from pathlib import Path
import sys


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def shifted_monomial(coefficient, degree, threshold):
    return [coefficient * comb(degree, k) * threshold ** (degree - k)
            for k in range(degree + 1)]


def integer_features(threshold):
    z = [(128, 3), (1024, 0), (1, 2), (512, 2), (128, 1)]
    features = defaultdict(lambda: [defaultdict(int) for _ in range(5)])
    for columns in product(range(5), repeat=4):
        seed = [0] * 5
        factor, degree = 1, 0
        for phase, j in enumerate(columns):
            seed[(j - phase) % 4 if j < 4 else 4] += 1
            factor *= z[j][0]
            degree += z[j][1]
        for j in range(5):
            for k, value in enumerate(shifted_monomial(factor * columns.count(j), degree, threshold)):
                features[tuple(seed)][j][k] += value
    return features, z


def solve(threshold, degree, timeout_ms):
    started = utc()
    features, z = integer_features(threshold)
    unknowns = [z3.Real(f"v_{j}_{k}") for j in range(4) for k in range(degree + 1)]
    constraints = []
    # Each stored row is a linear form in the unknowns plus a constant.
    def add_positive_polynomial(rows, constant_bound):
        for k, row in enumerate(rows):
            bound = constant_bound if k == 0 else 0
            constraints.append((row, bound))
    def polynomial(feature):
        max_degree = max((max(row, default=0) for row in feature), default=0)
        rows = [[0] * (len(unknowns) + 1) for _ in range(max_degree + degree + 1)]
        for j in range(4):
            for power, value in feature[j].items():
                for k in range(degree + 1):
                    rows[power + k][j * (degree + 1) + k] += value
        for power, value in feature[4].items():
            rows[power][-1] += value
        return rows
    for seed, feature in features.items():
        if seed != (1, 1, 1, 1, 0):
            add_positive_polynomial(polynomial(feature), 1)
    uniform = [dict(enumerate(shifted_monomial(a, b, threshold))) for a, b in z]
    uniform[4] = {}
    add_positive_polynomial(polynomial(uniform), 1)
    target_features = [dict(enumerate(shifted_monomial(a, b, threshold)))
                       for a, b in [(64, 3), (1024, 0), (1, 3), (4096, 2), (256, 2)]]
    negative_target = [[-v for v in row] for row in polynomial(target_features)]
    add_positive_polynomial(negative_target, 1)
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=timeout_ms)
    for row, bound in constraints:
        if not any(row):
            assert bound == 0
            continue
        solver.add(z3.Sum([coefficient * variable for coefficient, variable in zip(row, unknowns)
                          if coefficient]) + row[-1] >= bound)
    status = solver.check()
    result = {"started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
              "threshold": threshold, "degree": degree, "variables": len(unknowns),
              "assertions": len(solver.assertions()), "solver": "Z3 " + z3.get_version_string(),
              "solver_result": str(status), "timeout_ms": timeout_ms,
              "arithmetic": "Exact integer linear constraints and rational model replay",
              "scope": "Sufficient translated-polynomial separator template; no convergence or counterexample inference"}
    if status == z3.sat:
        model = solver.model()
        values = [Q(str(model.eval(v, model_completion=True))) for v in unknowns]
        for row, bound in constraints:
            assert sum(a * b for a, b in zip(row, values)) + row[-1] >= bound
        result["separator_coefficients_in_u"] = [list(map(str, values[j * (degree + 1):(j + 1) * (degree + 1)]))
                                                  for j in range(4)] + [["1"]]
        result["verification"] = "Exact model satisfies every generated row; independent raw polynomial replay required"
    elif status == z3.unknown:
        result["reason"] = solver.reason_unknown()
    else:
        result["verification"] = "Solver reports template UNSAT; no independent UNSAT proof retained or claimed"
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--thresholds", default="2048,1024,512,256,128,64,32,16,8,4,2,1")
    parser.add_argument("--degree", type=int, default=2)
    parser.add_argument("--timeout-ms", type=int, default=10000)
    parser.add_argument("--z3-path", type=Path,
                        default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    global z3
    sys.path.insert(0, str(args.z3_path))
    import z3
    assert args.degree >= 0
    assert not args.output.exists(), "Use a new trace path"
    args.output.parent.mkdir(parents=True, exist_ok=True)
    source_hash = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    with args.output.open("w") as out:
        for threshold in map(int, args.thresholds.split(",")):
            assert threshold > 0
            result = solve(threshold, args.degree, args.timeout_ms)
            result["source_sha256"] = source_hash
            out.write(json.dumps(result) + "\n")
            out.flush()
            print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
