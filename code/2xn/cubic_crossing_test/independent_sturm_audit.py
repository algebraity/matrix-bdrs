#!/usr/bin/env python3
"""Exact positive odd-root counts independently calibrate the cubic branch test."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def derivative(p):
    return trim([i * value for i, value in enumerate(p)][1:])


def division(a, b):
    a, b = trim(a), trim(b)
    assert b
    quotient = [F(0)] * max(0, len(a) - len(b) + 1)
    while len(a) >= len(b):
        shift = len(a) - len(b)
        value = a[-1] / b[-1]
        quotient[shift] = value
        for i, bv in enumerate(b):
            a[i + shift] -= value * bv
        a = trim(a)
    return trim(quotient), a


def exact_division(a, b):
    q, remainder = division(a, b)
    assert not remainder
    return q


def gcd(a, b):
    while b:
        _, remainder = division(a, b)
        a, b = b, remainder
    return [v / a[-1] for v in a]


def multiply(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, av in enumerate(a):
        for j, bv in enumerate(b):
            out[i + j] += av * bv
    return trim(out)


def odd_part(p):
    c = gcd(p, derivative(p))
    w = exact_division(p, c)
    out, multiplicity = [F(1)], 1
    while len(w) > 1:
        y = gcd(w, c)
        factor = exact_division(w, y)
        if multiplicity % 2:
            out = multiply(out, factor)
        w, c = y, exact_division(c, y)
        multiplicity += 1
    return out


def changes(values):
    signs = [1 if value > 0 else -1 for value in values if value]
    return sum(a != b for a, b in zip(signs, signs[1:]))


def positive_odd_roots(p):
    p = trim(p)
    if len(p) < 2:
        return 0
    odd = odd_part(p)
    if len(odd) < 2:
        return 0
    sequence = [odd, derivative(odd)]
    while sequence[-1]:
        _, remainder = division(sequence[-2], sequence[-1])
        if not remainder:
            break
        sequence.append([-value for value in remainder])
    at_zero = [next(value for value in poly if value) for poly in sequence]
    at_infinity = [poly[-1] for poly in sequence]
    count = changes(at_zero) - changes(at_infinity)
    assert 0 <= count <= 3
    return count


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    target = Path('code/2xn/cubic_crossing_test/check.py')
    spec = importlib.util.spec_from_file_location('cubic_test_a4', target)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    distribution, count = {}, 0
    for coefficients in product(range(-3, 4), repeat=4):
        p = list(map(F, coefficients))
        roots = positive_odd_roots(p)
        assert module.crosses(p) == (roots > 0), coefficients
        distribution[str(roots)] = distribution.get(str(roots), 0) + 1
        count += 1
    result = dict(status='PASS', started_utc=start, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  coefficient_box=[-3, 3], polynomials=count,
                  positive_odd_root_count_distribution=distribution,
                  method='Exact Fraction Euclidean square-free multiplicities and Sturm variations at 0+ and infinity',
                  checker_sha256=hashlib.sha256(target.read_bytes()).hexdigest(),
                  auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  solver_checks_run=0,
                  scope='Independent finite calibration of the analytic cubic crossing classification; no periodic witness or universal convergence claim.')
    assert not args.output.exists()
    args.output.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
