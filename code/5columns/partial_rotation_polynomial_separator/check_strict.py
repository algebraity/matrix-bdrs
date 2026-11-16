#!/usr/bin/env python3
"""Exact strict separator replay, independent of any solver/search generator.

Enumerate the625 choices in four integer linear factors directly. All
polynomial coefficients are integers; only target/strictification data
use Fraction. The original weak witness/checker is left untouched.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/partial_rotation_polynomial_separator"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def elevate(poly):
    out = defaultdict(int)
    for monomial, value in poly.items():
        for j in range(5):
            power = list(monomial)
            power[j] += 1
            out[tuple(power)] += value
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write-check", action="store_true")
    args = ap.parse_args()
    started = utc()
    path = DEST / "strict_witness.json"
    data = json.loads(path.read_text())
    old_path = DEST / "witness.json"
    old = json.loads(old_path.read_text())
    assert hashlib.sha256(old_path.read_bytes()).hexdigest() == data["weak_witness_sha256"]
    assert data["q_exponents"] == [14, 13, 0, 10, 0]
    assert data["permutation"] == [3, 0, 1, 2, 4]
    assert data["multiplier_degree"] == 2
    c = list(map(Q, data["c"]))
    assert c == [Q(1, 6)]*4+[Q(1, 3)]
    q = [Q(2)**e for e in data["q_exponents"]]
    z = [q[(j+1) % 4]**2/q[(j+2) % 4] for j in range(4)]+[q[4]]
    alpha = sum(cj*zj/qj for cj, zj, qj in zip(c, z, q))
    target = [cj*zj/(alpha*qj) for cj, zj, qj in zip(c, z, q)]
    y = list(map(int, data["integer_separator"]))
    beta, epsilon = Q(data["beta"]), Q(data["epsilon"])
    scalar = Q(data["strictification_scalar"])
    assert beta == (1+target[4])/2 and epsilon > 0 and scalar > 0
    assert [Q(v) for v in y] == [scalar*(Q(v)+epsilon*(Q(j == 4)-beta))
                                 for j, v in enumerate(old["integer_separator"])]
    target_dot = sum(Q(a)*b for a, b in zip(y, target))
    assert target_dot == Q(data["target_dot"]) < 0
    integer_z = [1024*v for v in z]
    assert all(v.denominator == 1 for v in integer_z)
    integer_z = list(map(int, integer_z))
    assert integer_z == [2**36, 1, 2**16, 2**25, 2**10]
    denominator = defaultdict(int)
    features = [defaultdict(int) for _ in range(5)]
    for columns in product(range(5), repeat=4):
        power = [0]*5
        value = 1
        for row, j in enumerate(columns):
            power[(j-row) % 4 if j < 4 else 4] += 1
            value *= integer_z[j]
        monomial = tuple(power)
        denominator[monomial] += value
        for j in range(5):
            features[j][monomial] += value*columns.count(j)
    assert len(denominator) == 70
    assert all(sum(f[m] for f in features) == 4*v for m, v in denominator.items())
    old_y = list(map(int, old["integer_separator"]))
    weak_base = {m: sum(old_y[j]*features[j][m] for j in range(5)) for m in denominator}
    perturb_base = {m: Q(features[4][m])-4*beta*denominator[m] for m in denominator}
    weak_polynomial = elevate(elevate(weak_base))
    perturb_polynomial = elevate(elevate(perturb_base))
    assert sum(v == 0 for v in weak_polynomial.values()) == 1
    assert weak_polynomial[(0, 0, 0, 0, 6)] == 0
    bounds = {m: Q(weak_polynomial[m])/(-a)
              for m, a in perturb_polynomial.items() if a < 0}
    epsilon_max = min(bounds.values())
    assert epsilon_max == Q(data["epsilon_max"]) > 0
    assert epsilon == epsilon_max/2
    binding = [list(m) for m, bound in sorted(bounds.items()) if bound == epsilon_max]
    assert binding == data["binding_monomials"]
    base = {m: sum(y[j]*features[j][m] for j in range(5)) for m in denominator}
    polynomial = elevate(elevate(base))
    assert len(polynomial) == 210 and all(sum(m) == 6 for m in polynomial)
    assert min(polynomial.values()) > 0
    result = {"started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "multiplier_degree": 2,
        "solver": "none; exact625-term integer expansion",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded exact integer/Fraction", "python": platform.python_version(),
        "quartic_denominator_terms": 70, "positive_degree6_coefficients": 210,
        "zero_degree6_coefficients": 0, "target_dot": str(target_dot),
        "epsilon_max": str(epsilon_max), "epsilon": str(epsilon),
        "binding_monomials": binding, "negative_perturbation_coefficients": len(bounds),
        "strict_positivity_on_nonnegative_seed_simplex": "PASS",
        "minimum_integer_polynomial_coefficient": str(min(polynomial.values())),
        "weak_witness_sha256": data["weak_witness_sha256"],
        "strict_witness_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Exact strict coefficient/target PASS; full semantic proof/Lean separate",
        "scope": "Fixed profile and qualitative nearby direction/invariant-marginal data; no generalC4 or matrix-convergence claim"}
    if args.write_check:
        (DEST / "strict_exact_check.json").write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
