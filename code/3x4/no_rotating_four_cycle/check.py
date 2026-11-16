#!/usr/bin/env python3
"""Exact finite algebra for the three-row rotating-four obstruction.

Uses complete integer polynomial dictionaries, without symbolic-library
or solver imports. Fixed rational controls do not replace the universal
case proof of the strict inequality.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/3x4/no_rotating_four_cycle"


def constant(c, n):
    return {(0,) * n: c} if c else {}


def variable(j, n):
    return {tuple(int(i == j) for i in range(n)): 1}


def add(a, b, scale=1):
    out = a.copy()
    for exponent, value in b.items():
        out[exponent] = out.get(exponent, 0) + scale * value
    return {e: c for e, c in out.items() if c}


def mul(a, b):
    out = {}
    for e, c in a.items():
        for f, d in b.items():
            exponent = tuple(i + j for i, j in zip(e, f))
            out[exponent] = out.get(exponent, 0) + c * d
    return {e: c for e, c in out.items() if c}


def scale(a, c):
    return {e: c * d for e, d in a.items() if c * d}


def square(a):
    return mul(a, a)


def main():
    started = datetime.now(timezone.utc).isoformat()
    one = [1] * 4
    e, f, alt = [1, 0, -1, 0], [0, 1, 0, -1], [1, -1, 1, -1]
    rotate = lambda v: v[-1:] + v[:-1]
    assert rotate(e) == f and rotate(f) == [-v for v in e]
    assert rotate(alt) == [-v for v in alt]
    basis, norms = [one, e, f, alt], [4, 2, 2, 4]
    gram = [[sum(x * y for x, y in zip(a, b)) for b in basis] for a in basis]
    assert gram == [[norms[i] if i == j else 0 for j in range(4)] for i in range(4)]

    A, B, C = [variable(i, 3) for i in range(3)]
    h = [add(A, B), add(A, C), add(A, B, -1), add(A, C, -1)]
    twoA = scale(A, 2)
    reciprocal_errors = [add(mul(v, add(twoA, v, -1)), add(square(A), square(B), -1), -1) for v in h]
    assert reciprocal_errors == [{}, add(square(B), square(C), -1), {}, add(square(B), square(C), -1)]
    xnumerator = add(mul(h[2], square(h[3])), mul(h[0], square(h[1])), -1)
    xexpected = scale(add(mul(B, add(square(A), square(C))), scale(mul(square(A), C), 2)), -2)
    ynumerator = add(mul(h[3], square(h[0])), mul(h[1], square(h[2])), -1)
    yexpected = scale(add(scale(mul(square(A), B), 2), mul(C, add(square(A), square(B))), -1), 2)
    assert xnumerator == xexpected and ynumerator == yexpected
    assert square(mul(h[1], h[3])) == square(add(square(A), square(C), -1))
    assert square(mul(h[0], h[2])) == square(add(square(A), square(B), -1))

    x, y = variable(0, 2), variable(1, 2)
    unit = constant(1, 2)
    x2, y2, xy = square(x), square(y), mul(x, y)
    dx, dy = square(add(unit, x2, -1)), square(add(unit, y2, -1))
    Xnum = scale(add(mul(x, add(unit, y2)), scale(y, 2)), -1)
    Ynum = add(scale(x, 2), mul(y, add(unit, x2)), -1)
    cross = add(mul(mul(x, Ynum), dy), mul(mul(y, Xnum), dx), -1)
    left1 = add(scale(x2, 2), mul(xy, add(unit, x2)), -1)
    left2 = add(scale(y2, 2), mul(xy, add(unit, y2)))
    assert cross == add(mul(left1, dy), mul(left2, dx))
    leading = add(scale(mul(x2, dy), 2), scale(mul(y2, dx), 2))
    bracket = add(mul(add(unit, y2), dx), mul(add(unit, x2), dy), -1)
    assert cross == add(leading, mul(xy, bracket))
    positive_factor = add(add(add(constant(3, 2), x2, -1), y2, -1), mul(x2, y2), -1)
    assert bracket == mul(add(y2, x2, -1), positive_factor)
    assert add(left1, mul(x2, add(unit, x2, -1)), -1) == mul(add(x2, xy, -1), add(unit, x2))
    assert add(left2, mul(y2, add(unit, y2, -1)), -1) == mul(add(y2, xy), add(unit, y2))

    monotone_left = add(mul(add(unit, x), square(add(unit, y, -1))), mul(add(unit, y), square(add(unit, x, -1))), -1)
    monotone_right = mul(add(x, y, -1), add(add(add(constant(3, 2), x, -1), y, -1), xy, -1))
    assert monotone_left == monotone_right

    controls = []
    for b, c in ((Q(1, 2), Q(1, 3)), (Q(1, 3), Q(1, 2)), (Q(1, 2), Q(-1, 3)),
                 (Q(1, 3), Q(-1, 2)), (Q(0), Q(1, 2)), (Q(1, 2), Q(0))):
        hh = [1 + b, 1 + c, 1 - b, 1 - c]
        z = [hh[(j + 2) % 4] / hh[(j + 1) % 4]**2 for j in range(4)]
        X, Y = (z[0] - z[2]) / 2, (z[1] - z[3]) / 2
        F = b * Y - c * X
        assert F > 0
        h1, z1 = [b, c, -b, -c], [X, Y, -X, -Y]
        pairing = sum(a * d for a, d in zip(h1, rotate(z1)))
        assert pairing == -2 * F < 0
        controls.append({"B_over_A": str(b), "C_over_A": str(c), "F": str(F), "oriented_pairing": str(pairing)})
    L = list(map(Q, [Q(3, 2), Q(3, 2), Q(1, 2), Q(1, 2)]))
    reciprocal = [1 / v for v in L]
    assert L[0] + L[2] == L[1] + L[3]
    assert reciprocal[0] + reciprocal[2] == reciprocal[1] + reciprocal[3]
    assert reciprocal == [Q(4, 3) * (2 - v) for v in L]

    files = [Path(__file__), ROOT / "proofs/3x4/no_rotating_four_cycle/PROOF.md"]
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [3, 4], "period": 4,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "arithmetic": "Unbounded integer polynomial dictionaries and exact Fraction controls",
              "gram_entries_checked": 16, "full_input_difference_polynomials": True,
              "reciprocal_affine_polynomials": True, "orientation_and_sign_rearrangements": True,
              "nonconstant_reciprocal_four_sample_control": True, "rational_controls": controls,
              "hashes": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in files},
              "scope": "Finite identities supporting the universal analytic proof; rational controls do not certify a sign region or a cycle"}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
