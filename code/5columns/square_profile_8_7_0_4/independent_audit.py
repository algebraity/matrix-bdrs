#!/usr/bin/env python3
"""Agent 4: direct625 expansion of the literal weighted-square certificate.

The production checker uses sparse convolution.  This replay sums all
four-factor column choices, then independently expands the saved squares.
No production, catalogue, solver, symbolic or numerical package is imported.
"""
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/square_profile_8_7_0_4"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def rotated(e, k):
    out = [0] * 5
    for j, power in enumerate(e):
        out[(j + k) % 4 if j < 4 else 4] += power
    return tuple(out)


def main():
    started = datetime.now(timezone.utc).isoformat()
    packet = DEST / "witness.json"
    assert sha(packet) == "658671464fa46d2d6a085ff0ef6c8255953256c302391d26f60b8f146d49feac"
    d = json.loads(packet.read_text())
    q, c, Z, y, target = [list(map(Q, d[key])) for key in ("q", "c", "Z", "separator", "target")]
    assert q == [256, 128, 1, 16, 1] and c == [Q(1, 6)] * 4 + [Q(1, 3)]
    previous = [q[1], q[2], q[3], q[0], q[4]]
    previous2 = [q[2], q[3], q[0], q[1], q[4]]
    z = [a * a / b for a, b in zip(previous, previous2)]
    scale = Q(d["positive_input_scale"])
    assert scale == 16 and Z == [scale * v for v in z] and min(Z) > 0
    raw_target = [c[j] * z[j] / q[j] for j in range(5)]
    assert target == [v / sum(raw_target) for v in raw_target]
    polynomial = defaultdict(Q)
    product_denominator = defaultdict(Q)
    choices = 0
    for columns in product(range(5), repeat=4):
        exponents = [0] * 5
        coefficient = Q(1)
        numerator_weight = Q(0)
        for row, column in enumerate(columns):
            exponents[(column - row) % 4 if column < 4 else 4] += 1
            coefficient *= Z[column]
            numerator_weight += y[column]
        polynomial[tuple(exponents)] += coefficient * numerator_weight
        product_denominator[tuple(exponents)] += coefficient
        choices += 1
    assert choices == 625 and len(polynomial) == 70
    rhs = defaultdict(Q)
    square_part = defaultdict(Q)
    assert len(d["monomial_orbits"]) == 9 and len(d["weighted_squares"]) == 7
    for term in d["monomial_orbits"]:
        e, weight = tuple(term["exponents"]), Q(term["weight"])
        assert len(e) == 5 and min(e) >= 0 and sum(e) == 4 and weight > 0
        for exponent in {rotated(e, k) for k in range(4)}:
            rhs[exponent] += weight
    for term in d["weighted_squares"]:
        beta, pair = tuple(term["beta"]), term["pair"]
        weight, divisor = Q(term["weight"]), Q(term["positive_divisor"])
        i, j = pair
        assert len(beta) == 5 and min(beta) >= 0 and sum(beta) == 2
        assert 0 <= i < j < 5 and weight > 0 and divisor > 0
        for k in range(4):
            for a, b, sign in ((i, i, 1), (j, j, 1), (i, j, -2)):
                e = list(beta)
                e[a] += 1
                e[b] += 1
                rhs[rotated(e, k)] += sign * weight / divisor
                square_part[rotated(e, k)] += sign * weight / divisor
    assert all(polynomial[e] == rhs[e] for e in polynomial.keys() | rhs.keys())
    assert all(polynomial[e] == polynomial[rotated(e, 1)] for e in list(polynomial))
    assert sum(y[j] * target[j] for j in range(5)) == Q(d["target_dot"]) == -1
    assert y[4] > 0
    W = sum(y[j] * z[j] / q[j] for j in range(4))
    assert W + 2 * y[4] < 0 and W - 4 * y[4] < 0
    S = sum(z[j] / q[j] for j in range(4))
    assert S == Q(198657, 2048) and W + 2 * y[4] == -(S + 2)
    a_star = y[4] / (6 * y[4] + S + 2)
    assert a_star == Q(1407681347597528885155966496600023131609572758980608,
                       33132512370557308595142303156224745698125646601404895)
    assert Q(1, 24) < a_star < Q(1, 23)
    assert a_star * W + (1 - 4 * a_star) * y[4] == 0
    raw4 = [z[j] / q[j] for j in range(4)]
    p4 = [v / sum(raw4) for v in raw4]
    assert sum(y[j] * p4[j] for j in range(4)) < 0
    uniform5 = [Q(1, 5) * z[j] / q[j] for j in range(5)]
    uniform5 = [v / sum(uniform5) for v in uniform5]
    assert sum(y[j] * uniform5[j] for j in range(5)) < 0
    # A constructive interior-cone strictification for qualitative robustness:
    # y+1/2 adds 2*product(L_i), whose every coefficient is positive.
    assert min(product_denominator.values()) > 0
    assert sum((y[j] + Q(1, 2)) * target[j] for j in range(5)) == Q(-1, 2)
    ceil_y = [-((-v.numerator) // v.denominator) for v in y]
    assert ceil_y == [7, 184767, 5, -19, 6]
    assert all(0 < Q(a) - b < 1 for a, b in zip(ceil_y, y))
    ceil_polynomial = defaultdict(Q)
    for columns in product(range(5), repeat=4):
        e, coefficient = [0] * 5, Q(1)
        for row, column in enumerate(columns):
            e[(column - row) % 4 if column < 4 else 4] += 1
            coefficient *= Z[column]
        ceil_polynomial[tuple(e)] += coefficient * sum(ceil_y[j] for j in columns)
    assert all(ceil_polynomial[e] - square_part[e] > 0 for e in polynomial)
    ceil_target = sum(Q(ceil_y[j]) * target[j] for j in range(5))
    assert ceil_target == Q(-108097, 202753)
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape": "arbitrary positive m-by-5", "period": 4,
              "profile": list(map(str, q)), "arithmetic": "Unbounded exact Fraction direct625 expansion",
              "four_factor_choices": choices, "coefficient_equalities": 70,
              "positive_monomial_orbit_weights": 9, "positive_weighted_square_weights": 7,
              "quartic_coefficients": {"positive": sum(v > 0 for v in polynomial.values()),
                                       "zero": sum(v == 0 for v in polynomial.values()),
                                       "negative": sum(v < 0 for v in polynomial.values())},
              "target_dot": "-1", "marginal_strip": "1/6<=a<1/4; includes uniform five columns",
              "exact_marginal_threshold": str(a_star),
              "stronger_marginal_interval": "a_star<=a<1/4; in particular1/23<=a<1/4",
              "threshold_comparisons_and_zero_target_exact": True,
              "fresh_uniform_four_target_negative": True, "uniform_six_fixed_pair_merge": "Analytic bridge audited separately",
              "optional_half_ones_strictification_target": "-1/2",
              "all_denominator_product_coefficients_positive": True,
              "alternate_integer_separator": ceil_y,
              "alternate_integer_separator_target": str(ceil_target),
              "integer_separator_residual_monomial_coefficients_strictly_positive": 70,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "source_search": {k: d[k] for k in ("started_utc", "stopped_utc", "solver", "variables", "assertions")},
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (packet, ROOT / "code/5columns/square_profile_8_7_0_4/check.py", Path(__file__))},
              "scope": "Exact alternate-profile polynomial exclusion and stated marginal/size corollaries after analytic actual-phase bridge; specialized Lean binding pending. No generic period-four/convergence theorem."}
    (DEST / "AGENT4_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
