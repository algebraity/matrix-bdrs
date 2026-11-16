#!/usr/bin/env python3
"""Check the exact arithmetic part of the fixed-period amplitude proof."""
from datetime import datetime, timezone
from fractions import Fraction as Q
from math import comb
import json
from pathlib import Path
import platform


def shift(coeffs, shift_by):
    out = [0] * len(coeffs)
    for degree, coefficient in enumerate(coeffs):
        for power in range(degree + 1):
            out[power] += coefficient * comb(degree, power) * shift_by ** (degree - power)
    return out


def multiply(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, av in enumerate(a):
        for j, bv in enumerate(b):
            out[i + j] += av * bv
    return out


def subtract(a, b):
    out = [0] * max(len(a), len(b))
    for i, av in enumerate(a):
        out[i] += av
    for i, bv in enumerate(b):
        out[i] -= bv
    return out


def exp_tail(x):
    # The analytic proof establishes exp(x)-1 <= this rational expression.
    return x + x*x/(2*(1-x/3))


certificate_path = Path(__file__).resolve().parents[3] / "results/general/small_periodic_orbits/certificate.json"
certificate = json.loads(certificate_path.read_text())

exponent_polynomial = [256, -512, 0, 0, 7]
exponent_shift = shift(exponent_polynomial, 4)
assert exponent_shift == certificate["exponent_polynomial_at_p_eq_4_plus_t"]
assert exponent_shift[0] == 0 and all(c > 0 for c in exponent_shift[1:])

left = multiply([0, 0, 3969], [-16, 0, 2])
right = multiply(multiply([-16, 32], [-16, 32]), [64, 0, 1])
gap_shift = shift(subtract(left, right), 4)
assert gap_shift == certificate["gap_polynomial_at_p_eq_4_plus_t"]
assert all(c > 0 for c in gap_shift)

ratio_bound = exp_tail(Q(7, 27))/Q(7, 27)
assert ratio_bound == Q(169, 148) < Q(8, 7)
assert 33**2 > 13**2 * 5
assert exp_tail(Q(1, 5)) == Q(31, 140) < Q(2, 9)
assert exp_tail(Q(11, 72)) == Q(4873, 29520) < Q(1, 6)
assert 4*Q(1, 144) == Q(1, 36)
assert 4*Q(1, 192) == Q(1, 48)

print(json.dumps({
    "status": "PASS",
    "utc": datetime.now(timezone.utc).isoformat(),
    "python": platform.python_version(),
    "arithmetic": "unbounded integers and fractions.Fraction",
    "scope": "exact polynomial/rational part only; analytic norm and transform links remain separately audited",
    "exponent_shift": exponent_shift,
    "gap_shift": gap_shift,
}, sort_keys=True))
