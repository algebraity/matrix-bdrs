#!/usr/bin/env python3
"""Exact identity and orbit-count checks for the candidate C5 center criterion."""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/cyclic_quintic_center_reduction"


def plus(*polys):
    out = defaultdict(int)
    for poly in polys:
        for m, c in poly.items():
            out[m] += c
    return {m: c for m, c in out.items() if c}


def scale(c, poly):
    return {m: c * a for m, a in poly.items() if c * a}


def times(left, right):
    out = defaultdict(int)
    for m, a in left.items():
        for n, b in right.items():
            out[tuple(i + j for i, j in zip(m, n))] += a * b
    return {m: c for m, c in out.items() if c}


def power(poly, n):
    result = {(0,) * len(next(iter(poly))): 1}
    for _ in range(n):
        result = times(result, poly)
    return result


def variables(n):
    return [{tuple(int(j == i) for j in range(n)): 1} for i in range(n)]


def product(polys):
    result = {(0,) * len(next(iter(polys[0]))): 1}
    for poly in polys:
        result = times(result, poly)
    return result


def compositions(total, n):
    if n == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for rest in compositions(total - first, n - 1):
                yield (first,) + rest


def rotate(m):
    return (m[4],) + m[:4] + m[5:]


def counts(n):
    powers = set(compositions(5, n))
    unseen = powers.copy()
    orbits = []
    while unseen:
        current = min(unseen)
        orbit = set()
        for _ in range(5):
            orbit.add(current)
            current = rotate(current)
        assert current in orbit
        unseen -= orbit
        orbits.append(len(orbit))
    return powers, orbits


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write", action="store_true")
    args = ap.parse_args()
    started = datetime.now(timezone.utc).isoformat(timespec="microseconds")
    x = variables(4)
    S, u, v = plus(*x), plus(x[0], x[2]), plus(x[1], x[3])
    lhs = plus(power(S, 4), scale(-256, product(x)))
    rhs = plus(times(power(plus(u, scale(-1, v)), 2), plus(power(S, 2), scale(4, times(u, v)))),
               scale(16, times(power(v, 2), power(plus(x[0], scale(-1, x[2])), 2))),
               scale(64, times(times(x[0], x[2]), power(plus(x[1], scale(-1, x[3])), 2))))
    assert lhs == rhs
    x = variables(8)
    A, B, S = plus(*x[:4]), plus(*x[4:]), plus(*x)
    F, G = product(x[:4]), product(x[4:])
    lhs = plus(power(S, 8), scale(-(8 ** 8), times(F, G)))
    rhs = plus(
        product([power(plus(A, scale(-1, B)), 2), plus(power(S, 2), scale(4, times(A, B))),
                 plus(power(S, 4), scale(16, times(power(A, 2), power(B, 2))))]),
        scale(256, times(plus(power(A, 4), scale(-256, F)), power(B, 4))),
        scale(65536, times(F, plus(power(B, 4), scale(-256, G)))))
    assert lhs == rhs
    x = variables(5)
    S, F = plus(*x), product(x)
    mean = scale(Q(1, 5), S)
    lhs = plus(power(scale(8, mean), 8), scale(-(8 ** 8), times(F, power(mean, 3))))
    rhs = scale(8 ** 8, times(power(mean, 3), plus(power(mean, 5), scale(-1, F))))
    assert lhs == rhs
    pure, pure_orbits = counts(5)
    fixed, fixed_orbits = counts(6)
    assert len(pure) == 126 and len(pure_orbits) == 26
    assert pure_orbits.count(1) == 1 and pure_orbits.count(5) == 25
    assert len(fixed) == 252 and len(fixed_orbits) == 52
    assert fixed_orbits.count(1) == 2 and fixed_orbits.count(5) == 50
    for m in pure:
        degrees = [0] * 5
        current = m
        for _ in range(5):
            degrees = [i + j for i, j in zip(degrees, current)]
            current = rotate(current)
        assert degrees == [5] * 5
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(timespec="microseconds"),
        "columns": [5, 6], "period": 5, "solver": "none; exact identity and finite orbit checks",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction", "python": platform.python_version(),
        "interval_precision": "not used", "four_term_identity": True, "eight_term_identity": True,
        "mean_padding_identity": True, "pure_quintic_monomials": len(pure),
        "pure_C5_orbits": len(pure_orbits), "fixed_column_quintic_monomials": len(fixed),
        "fixed_column_C5_orbits": len(fixed_orbits), "all_monomial_rotation_products_checked": True,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Finite algebra/counts PASS; complete analytic proof handed off, independent audit and Lean pending",
        "scope": "Candidate separator criterion; no literal query, exclusion or periodic matrix",
    }
    if args.write:
        (DEST / "exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
