#!/usr/bin/env python3
"""Check a chart-ball basin using interval Taylor models with integer rounding."""

import argparse
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import cache, cached_property
from hashlib import sha256
from math import ceil
import json
from itertools import product

from check_basin import CASE, exact_posteriors, invert_rational, matmul, model_data, root_phase_errors

UNIT = 2**80
WEIGHT_ERROR = 64
PHASES = 22
ROOT_TOLERANCE = Q(1, 10**65)
BASIS = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]


def up(n, d=UNIT):
    return -(-n // d)


def compact(terms):
    result = defaultdict(int)
    for powers, coefficient in terms:
        result[powers] += coefficient
    return dict(result)


@cache
def orthant_signs(powers):
    return tuple((-1)**sum(p*n for p, n in zip(powers, flips, strict=True))
                 for flips in product((False, True), repeat=4))


def orthant_mass(poly):
    return max(0, *(max(positive, negative) for positive, negative in (
        (sum(max(0, c*orthant_signs(p)[o]) for p, c in poly.items()),
         sum(max(0, -c*orthant_signs(p)[o]) for p, c in poly.items()))
        for o in range(16))))


@cache
def product_powers(p, q):
    powers = tuple(a+b for a, b in zip(p, q))
    return powers


@dataclass
class Model:
    poly: dict
    error: int = 0

    @cached_property
    def mass(self):
        return sum(map(abs, self.poly.values()))

    @cached_property
    def homogeneous(self):
        parts = defaultdict(list)
        for powers, coefficient in self.poly.items():
            parts[sum(powers)].append((powers, coefficient))
        return [(degree, terms, sum(abs(c) for _, c in terms)) for degree, terms in parts.items()]

    @property
    def cap(self):
        return self.mass + self.error

    def __add__(self, other):
        return Model(compact((*self.poly.items(), *other.poly.items())), self.error + other.error)

    def __neg__(self):
        return Model({p: -c for p, c in self.poly.items()}, self.error)

    def __sub__(self, other):
        return self + -other

    def scale(self, n, d, slack=0):
        return Model({p: n*c//d for p, c in self.poly.items()},
                     up(abs(n)*self.error, d) + len(self.poly) + up(slack*self.cap))

    def mul(self, other, degree):
        low = defaultdict(int)
        high = 0
        for d, terms, mass in self.homogeneous:
            for e, other_terms, other_mass in other.homogeneous:
                if d+e > degree:
                    high += mass*other_mass
                else:
                    for p, c in terms:
                        for q, v in other_terms:
                            low[product_powers(p, q)] += c*v
        return Model({p: c//UNIT for p, c in low.items()},
                     up(self.error*other.cap + self.mass*other.error + high) + len(low))

    def divide(self, other, degree):
        """Enclose self/(1+other), using that the numerator starts in degree two."""
        if other.cap >= UNIT:
            raise ArithmeticError("denominator interval contains zero")
        total = term = self
        for _ in range(degree-2):
            term = -term.mul(other, degree)
            total = total + term
        remainder = up(self.cap*other.cap**(degree-1), UNIT**(degree-2)*(UNIT-other.cap))
        return Model(total.poly, total.error + remainder)


def linear_combination(coefficients, models, slack=0):
    result = Model({})
    for c, model in zip(coefficients, models, strict=True):
        result = result + model.scale(c.numerator, c.denominator, slack)
    return result


class Basin:
    def __init__(self, packet, chart, periods):
        self.chart = chart
        self.inverse = invert_rational(chart)
        self.steps = model_data(packet)*periods
        scale = packet["dyadic_scale"]
        self.p = [[[Q(v, scale) for v in row] for row in t]
                  for t in packet["dyadic_row_posterior_numerators"]]*periods
        self.w = [[[Q(v, scale) for v in row] for row in t]
                  for t in packet["dyadic_column_posterior_numerators"]]*periods
        end = len(self.steps)
        identity = [[Q(i == j) for j in range(4)] for i in range(4)]
        self.segments = {}
        self.chart_tails = []
        for t in range(end+1):
            product = identity
            self.segments[t, t] = identity
            for s in range(t, end):
                product = matmul(self.steps[s], product)
                self.segments[t, s+1] = product
            self.chart_tails.append(matmul(self.inverse, product))

    @staticmethod
    def transport(matrices, defects):
        return [sum(ceil(sum(abs(a)*u for a, u in zip(m[i], v, strict=True)))
                    for m, v in zip(matrices, defects, strict=True)) for i in range(4)]

    def contraction(self, radius, degree, record=False):
        poly = [Model({p: int(c*radius*UNIT//1) for p, c in zip(BASIS, row, strict=True)})
                for row in self.chart]
        polynomials = [poly]
        errors = []
        defects = [[25]*4]
        for t, (p, w, b) in enumerate(zip(self.p, self.w, self.steps, strict=True)):
            err = self.transport([self.segments[s, t] for s in range(t+1)], defects)
            errors.append(err)
            x = [Model(a.poly, e) for a, e in zip(poly, err, strict=True)]
            if max(a.cap for a in x) >= UNIT//5:
                return None
            zero = Model({})
            a, prev = x[:2], x[2:]
            diff = [u-v for u, v in zip(a, prev, strict=True)]
            linear_raw = [u.scale(2, 1)-v for u, v in zip(a, prev, strict=True)] + [zero]
            quad_raw = [d.mul(d, degree).divide(v, degree)
                        for d, v in zip(diff, prev, strict=True)] + [zero]
            linear_den = [linear_combination(row, linear_raw, WEIGHT_ERROR) for row in p]
            quad_den = [linear_combination(row, quad_raw, WEIGHT_ERROR) for row in p]
            den = [u+v for u, v in zip(linear_den, quad_den, strict=True)]
            beta = [u.mul(u, degree).divide(u, degree)-v for u, v in zip(den, quad_den, strict=True)]
            inv_den = [v-u for u, v in zip(linear_den, beta, strict=True)]
            out = []
            for j in range(2):
                weights = [row[j] for row in w]
                difference = [row[2]-row[j] for row in w]
                z = linear_combination(weights, inv_den, WEIGHT_ERROR)
                y = linear_combination(difference, inv_den, 2*WEIGHT_ERROR)
                nonlinear = linear_combination(difference, beta, 2*WEIGHT_ERROR) - y.mul(z, degree).divide(z, degree)
                out.append(linear_combination(b[j], poly) + nonlinear)
            linear_slack = up(256*WEIGHT_ERROR*max(a.cap for a in x))
            defects.append([a.error+linear_slack for a in out]+[0, 0])
            poly = [Model(a.poly) for a in out]+poly[:2]
            polynomials.append(poly)
        terminal = [linear_combination(row, poly) for row in self.inverse]
        chart_error = self.transport(self.chart_tails, defects)
        terminal_error = self.transport([self.segments[s, len(self.steps)] for s in range(len(self.steps)+1)],
                                        defects)
        if max(a.mass + v for a, v in zip(poly, terminal_error, strict=True)) >= UNIT//5:
            return None
        bound = max(orthant_mass(a.poly)+a.error+e+200
                    for a, e in zip(terminal, chart_error, strict=True))
        if record:
            return bound, polynomials, errors+[terminal_error], defects, chart_error
        return Q(bound, UNIT)/radius


def check_reference(certificate, packet, basin):
    """Enclose the exact shooting root and its reweighted probabilities."""
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert packet[key] == certificate[key]
    assert all(e <= ROOT_TOLERANCE for row in root_phase_errors(certificate, packet, 175) for e in row)
    for t, (p, w, _) in enumerate(exact_posteriors(packet)):
        assert all(abs(p[i][j]-basin.p[t][i][j])+48*ROOT_TOLERANCE <= Q(WEIGHT_ERROR, UNIT)
                   for i in range(4) for j in range(3))
        assert all(abs(w[i][j]-basin.w[t][i][j])+96*ROOT_TOLERANCE <= Q(WEIGHT_ERROR, UNIT)
                   for i in range(4) for j in range(3))
    assert max(sum(map(abs, row)) for row in basin.chart) <= 4
    assert max(sum(map(abs, row)) for row in basin.inverse) <= 76
    assert 4 + 8*ROOT_TOLERANCE*UNIT <= 25
    assert 76*ROOT_TOLERANCE*UNIT <= 200


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--degree", type=int, default=9)
    parser.add_argument("--periods", type=int, default=2)
    parser.add_argument("--radius", type=Q, default=Q(1, 100))
    parser.add_argument("--search", action="store_true")
    args = parser.parse_args()
    assert 2 <= args.degree <= 12 and args.periods > 0 and 0 < args.radius <= 1
    packet = json.loads((CASE/"shooting.json").read_bytes())
    verified = json.loads((CASE/"verified.json").read_bytes())
    certificate = (CASE/"certificate.json").read_bytes()
    digest = sha256(certificate).hexdigest()
    assert digest == packet["source_state_certificate_sha256"] == verified["certificate_sha256"]
    chart = [list(map(Q, row)) for row in verified["similarity_basis"]]
    basin = Basin(packet, chart, args.periods)
    check_reference(json.loads(certificate), packet, basin)

    def check(radius):
        try:
            return basin.contraction(radius, args.degree)
        except ArithmeticError:
            return None

    radius = args.radius
    if args.search:
        denominator = 10**6
        lo, hi = 0, max(100, int(args.radius*denominator))
        target = Q(999999999, 10**9)
        while (bound := check(Q(hi, denominator))) is not None and bound < target:
            lo, hi = hi, 2*hi
        while hi-lo > 1:
            mid = (lo+hi)//2
            bound = check(Q(mid, denominator))
            if bound is not None and bound < target:
                lo = mid
            else:
                hi = mid
        radius = Q(lo, denominator)
    bound = check(radius)
    assert bound is not None and bound < 1
    print(json.dumps({
        "status": "PASS",
        "certificate_sha256": digest,
        "coordinates": "x = T^(-1) (projective pair / rational shooting phase center), current first",
        "chart": verified["similarity_basis"],
        "periods": args.periods,
        "steps_per_return": PHASES*args.periods,
        "degree": args.degree,
        "certified_closed_ball_infinity_radius": str(radius),
        "radial_contraction_upper": str(Q(ceil(bound*10**9), 10**9)),
    }, indent=2))


if __name__ == "__main__":
    main()
