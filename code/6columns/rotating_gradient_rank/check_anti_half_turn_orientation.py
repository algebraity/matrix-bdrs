#!/usr/bin/env python3
"""Exact coefficient proof of the anti-half-turn six-point skew inequality.

No solver, floating-point or symbolic-library dependency. The four sorted
gap branches are homogeneous integer polynomials. --write freezes their
complete coefficients; the default independently reconstructs and checks
the frozen packet. This is not a search for a BDRS counterexample.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/6columns/rotating_gradient_rank"
PACKET = OUT / "anti_half_turn_orientation_certificate.json"
REPLAY = OUT / "ANTI_HALF_TURN_ORIENTATION_EXACT_CHECK.json"
N = 4


def add(*polynomials):
    out = {}
    for polynomial in polynomials:
        for exponent, value in polynomial.items():
            out[exponent] = out.get(exponent, 0) + value
    return {e: c for e, c in out.items() if c}


def scale(polynomial, scalar):
    return {e: scalar * c for e, c in polynomial.items() if scalar * c}


def mul(left, right):
    out = {}
    for e, c in left.items():
        for f, d in right.items():
            exponent = tuple(a + b for a, b in zip(e, f))
            out[exponent] = out.get(exponent, 0) + c * d
    return {e: c for e, c in out.items() if c}


def product(polynomials):
    out = {(0,) * N: 1}
    for polynomial in polynomials:
        out = mul(out, polynomial)
    return out


def square(polynomial):
    return mul(polynomial, polynomial)


def variables():
    return [{tuple(int(i == j) for i in range(N)): 1} for j in range(N)]


def numerator(A, cycle):
    """N = -(C/2) product_s (A^2-s^2)^2."""
    A2 = square(A)
    denominators = [square(add(A2, scale(square(s), -1))) for s in cycle]
    terms = []
    for j, s in enumerate(cycle):
        t = cycle[(j + 1) % 3]
        difference = add(t, scale(s, -1))
        response = add(mul(t, add(A2, square(s))), scale(mul(A2, s), 2))
        terms.append(scale(product([difference, response,
                                    denominators[(j + 1) % 3],
                                    denominators[(j + 2) % 3]]), -1))
    return add(*terms)


def actual_identity():
    A, a, b, c = variables()
    h = [add(A, a), add(A, scale(b, -1)), add(A, c),
         add(A, scale(a, -1)), add(A, b), add(A, scale(c, -1))]
    actual_terms = []
    for j in range(6):
        actual_terms.append(product([
            add(h[(j + 1) % 6], scale(h[(j - 1) % 6], -1)),
            h[(j + 2) % 6],
            product(square(h[k]) for k in range(6) if k != (j + 1) % 6)]))
    assert add(*actual_terms) == scale(numerator(A, [a, b, c]), -2)


def complete_packet():
    actual_identity()
    base, outer_gap, first_gap, second_gap = variables()
    branches = {}
    for outside_order in ("left_ge_right", "right_ge_left"):
        if outside_order == "left_ge_right":
            left, right = add(base, outer_gap), base
        else:
            left, right = base, add(base, outer_gap)
        A = add(left, first_gap, second_gap, right)
        lo = add(left, scale(first_gap, -1), scale(second_gap, -1), scale(right, -1))
        mid = add(left, first_gap, scale(second_gap, -1), scale(right, -1))
        hi = add(left, first_gap, second_gap, scale(right, -1))
        for orientation, cycle in (("increasing", [lo, mid, hi]),
                                   ("decreasing", [lo, hi, mid])):
            raw = numerator(A, cycle)
            assert all(sum(e) == 12 and c > 0 and c % 2048 == 0
                       for e, c in raw.items())
            normalized = {e: c // 2048 for e, c in raw.items()}
            assert len(normalized) == 294 and min(normalized.values()) == 1
            assert normalized[(10, 0, 2, 0)] == 2
            assert normalized[(10, 0, 0, 2)] == 2
            branches[outside_order + "/" + orientation] = [
                {"exponent": list(e), "coefficient": normalized[e]}
                for e in sorted(normalized)]
    return {
        "schema": "anti-half-turn-skew-sorted-gaps-v1",
        "normalization": 2048,
        "variables": ["positive_base", "nonnegative_outer_gap",
                      "nonnegative_first_gap", "nonnegative_second_gap"],
        "degree": 12,
        "raw_actual_skew_numerator_is_minus_twice_N": True,
        "strict_anchors": [{"exponent": [10, 0, 2, 0], "coefficient": 2},
                           {"exponent": [10, 0, 0, 2], "coefficient": 2}],
        "branches": branches,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    packet = complete_packet()
    if args.write:
        OUT.mkdir(parents=True, exist_ok=True)
        PACKET.write_text(json.dumps(packet, indent=2) + "\n")
    else:
        assert json.loads(PACKET.read_text()) == packet
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": "six positive coordinates with constant opposite sums",
        "period": 6, "solver": None, "solver_variables": 0,
        "solver_assertions": 0,
        "arithmetic": "Unbounded integer complete polynomial dictionaries",
        "branches": 4, "coefficients_per_branch": 294,
        "minimum_normalized_coefficient": 1,
        "strict_gap_square_anchors": True,
        "full_actual_skew_identity": True,
        "hashes": {
            str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in (Path(__file__), PACKET)},
        "scope": "Exact finite algebra for the universal analytic skew inequality; no periodic matrix witness or numerical search",
    }
    REPLAY.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
