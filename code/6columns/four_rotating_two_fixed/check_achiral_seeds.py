#!/usr/bin/env python3
"""Exact polynomial tests of all binary and repeated-value ternary seeds."""
from datetime import datetime, timezone
import hashlib
from itertools import product, permutations
import json
from pathlib import Path

from check_product_orientation import add, mul, sub, variable


def main():
    start = datetime.now(timezone.utc).isoformat()
    u = [variable(i) for i in range(3)]
    x = [variable(4+i) for i in range(4)]
    f = variable(8)
    def reflection_difference(pattern):
        seed = [u[i] for i in pattern]
        def P(v):
            return mul(*(add(f, *(mul(seed[(j-i) % 4], v[j]) for j in range(4))) for i in range(4)))
        return sub(P(x), P([x[0], x[3], x[2], x[1]]))
    binary_count = 0
    for pattern in product(range(2), repeat=4):
        assert reflection_difference(pattern) == {}
        binary_count += 1
    ternary = {"opposite_repetition_even": 0, "adjacent_repetition_non_even": 0}
    for pattern in set(permutations((0, 0, 1, 2))):
        zeros = [i for i, v in enumerate(pattern) if v == 0]
        opposite = (zeros[1]-zeros[0]) % 4 == 2
        odd_polynomial = reflection_difference(pattern)
        assert bool(odd_polynomial) != opposite
        key = "opposite_repetition_even" if opposite else "adjacent_repetition_non_even"
        ternary[key] += 1
    assert binary_count == 16 and ternary == {"opposite_repetition_even": 4, "adjacent_repetition_non_even": 8}
    source = Path(__file__).with_name("check_product_orientation.py")
    print(json.dumps({"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "columns": 6, "moving_columns": 4, "period": 4,
        "binary_symbolic_patterns_reflection_even": binary_count,
        "ternary_symbolic_patterns": ternary,
        "solver": "none; exact integer polynomial coefficient comparison",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "exact integer coefficients in three seed values, four inputs and f",
        "interval_precision": "not used",
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "polynomial_helper_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "scope": "Finite symbolic pattern checks; general classification and conditional D4 exclusion analytic"}), flush=True)


if __name__ == "__main__":
    main()
