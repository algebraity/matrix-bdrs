#!/usr/bin/env python3
"""Independent exact replay of a five-column fixed-profile separator.

Construct the polynomial directly from four row denominators, without
importing the search generator or using a solver. Nonnegative, nonzero
coefficients prove positivity on all strictly positive seeds. The full
symmetrization/orbit implication is in the accompanying analytic proof.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
WITNESS = ROOT/"results/5columns/partial_rotation_polynomial_separator/witness.json"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def multiply(left, right):
    out = {}
    for a, x in left.items():
        for b, y in right.items():
            monomial = tuple(i+j for i, j in zip(a, b))
            out[monomial] = out.get(monomial, Q(0))+x*y
    return out


def main():
    started = utc()
    data = json.loads(WITNESS.read_text())
    assert data["permutation"] == [3, 0, 1, 2, 4]
    assert data["q_exponents"] == [14, 13, 0, 10, 0]
    assert data["multiplier_degree"] == 1
    q = [Q(2)**e for e in data["q_exponents"]]
    c = [Q(x) for x in data["c"]]
    assert c == [Q(1, 6)]*4+[Q(1, 3)]
    y = [Q(x) for x in data["integer_separator"]]
    assert all(v.denominator == 1 for v in y) and y[0] < 0 and y[4] == 0
    previous = [q[(j+1)%4] for j in range(4)]+[q[4]]
    previous2 = [q[(j+2)%4] for j in range(4)]+[q[4]]
    z = [a*a/b for a, b in zip(previous, previous2)]
    alpha = sum(c[j]*z[j]/q[j] for j in range(5))
    target = [c[j]*z[j]/(alpha*q[j]) for j in range(5)]
    assert sum(target) == 1 and sum(a*b for a, b in zip(y, target)) == 0

    units = [tuple(int(j == h) for j in range(5)) for h in range(5)]
    zero = (0,)*5
    row_indices = [[(j-i)%4 for j in range(4)]+[4] for i in range(4)]
    denominators = [{units[indices[j]]: z[j] for j in range(5)}
                    for indices in row_indices]
    product = {zero: Q(1)}
    for linear in denominators:
        product = multiply(product, linear)
    numerators = [{} for _ in range(5)]
    for i, indices in enumerate(row_indices):
        others = {zero: Q(1)}
        for h, linear in enumerate(denominators):
            if h != i:
                others = multiply(others, linear)
        for j in range(5):
            term = multiply({units[indices[j]]: z[j]/4}, others)
            for monomial, value in term.items():
                numerators[j][monomial] = numerators[j].get(monomial, Q(0))+value
    assert len(product) == 70
    assert all(sum(numerator.get(m, Q(0)) for numerator in numerators) == value
               for m, value in product.items())
    base = {m: sum(y[j]*numerators[j].get(m, Q(0)) for j in range(5))
            for m in product}
    polynomial = multiply(base, {unit: Q(1) for unit in units})
    assert len(polynomial) == 126 and all(sum(m) == 5 for m in polynomial)
    assert min(polynomial.values()) >= 0 and max(polynomial.values()) > 0
    assert sum(v > 0 for v in polynomial.values()) == 120
    assert sum(v == 0 for v in polynomial.values()) == 6
    zeros = [list(m) for m, v in sorted(polynomial.items()) if v == 0]
    if "zero_monomials" in data:
        assert zeros == data["zero_monomials"]
    print(json.dumps({
        "started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
        "q_exponents": data["q_exponents"], "permutation": data["permutation"],
        "solver": "none; independent direct polynomial expansion",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded exact rational/integer", "python": platform.python_version(),
        "target_dot": "0", "euler_polynomial_identity": "PASS",
        "positive_degree5_coefficients": 120, "zero_degree5_coefficients": 6,
        "strict_positivity_on_positive_orthant": "PASS",
        "witness_sha256": hashlib.sha256(WITNESS.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Exact finite polynomial PASS; full semantic proof/Lean separate",
        "zero_monomials": zeros,
    }), flush=True)


if __name__ == "__main__":
    main()
