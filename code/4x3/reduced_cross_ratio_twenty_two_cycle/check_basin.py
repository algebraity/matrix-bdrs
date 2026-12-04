#!/usr/bin/env python3
"""Enclose the return derivative on a chart ball and locate a distinct return root."""

import argparse
from fractions import Fraction as Q
from hashlib import sha256
import json
from math import ceil
from pathlib import Path
import sys

import mpmath as mp

WORKSPACE = Path(__file__).resolve().parents[3]
REPO = WORKSPACE
CASE = WORKSPACE / "results/4x3/reduced_cross_ratio_twenty_two_cycle/stronger_attraction"
sys.path.insert(0, str(REPO / "code/general/periodic_state_interval"))
sys.path.insert(0, str(REPO / "code/5x4/continuation_six_cycle"))
from check import dyadic, point, replay, system
from generate_shooting_lean import invert_rational, matmul


def upper(x):
    return dyadic(x._mpi_[1])


def interval_matrix(a):
    return mp.iv.matrix([[point(x) for x in row] for row in a])


def row_norms(a):
    return [upper(sum(map(abs, row))) for row in a.tolist()]


def neighborhood(r):
    return 1 + mp.iv.mpf([-1, 1]) * point(r)


def meet(enclosures):
    return mp.iv.mpf([max(v.a for v in enclosures), min(v.b for v in enclosures)])


def derivative(p, w, a, width):
    """Relative-coordinate Jacobian of one phase, with exact posterior centers."""
    coordinates = [neighborhood(x) for x in width]
    cur, prev = coordinates[:2] + [mp.iv.mpf(1)], coordinates[2:] + [mp.iv.mpf(1)]
    z = [u**2/v for u, v in zip(cur, prev)]
    dz = [[2*cur[j]/prev[j] if h == j else -cur[j]**2/prev[j]**2 if h == j+2 else 0
           for h in range(4)] for j in range(2)] + [[0, 0, 0, 0]]
    den = [sum(p[i][j]*z[j] for j in range(3)) for i in range(4)]
    dden = [[sum(p[i][j]*dz[j][h] for j in range(3)) for h in range(4)] for i in range(4)]
    mix = [sum(w[i][j]/den[i] for i in range(4)) for j in range(3)]
    dmix = [[-sum(w[i][j]*dden[i][h]/den[i]**2 for i in range(4))
             for h in range(4)] for j in range(3)]

    # The odds representation keeps nearly deterministic posteriors narrow.
    row = [[1/(1+sum(p[i][k]*z[k]/(p[i][h]*z[h]) for k in range(3) if k != h))
            for h in range(2)] for i in range(4)]
    col = [[1/(1+sum(w[k][j]*den[i]/(w[i][j]*den[k]) for k in range(4) if k != i))
            for i in range(4)] for j in range(3)]
    rows = []
    for j in range(2):
        ratio = meet([mix[2]/mix[j]] + [
            1 + sum((w[i][2]-w[i][j])*(1/den[i]-1/den[pivot])
                    for i in range(4) if i != pivot)/mix[j]
            for pivot in range(4)])
        moments = [meet([sum((col[j][i]-col[2][i])*(row[i][h]-row[pivot][h])
                             for i in range(4) if i != pivot) for pivot in range(4)])
                   for h in range(2)]
        relative = [a[j]*ratio*2*moments[h]/cur[h] for h in range(2)] + [
            -a[j]*ratio*moments[h]/prev[h] for h in range(2)]
        quotient = [a[j]*(dmix[2][h]/mix[j]-mix[2]*dmix[j][h]/mix[j]**2) for h in range(4)]
        rows.append([meet([x, y]) for x, y in zip(relative, quotient, strict=True)])
    return mp.iv.matrix(rows + [[1, 0, 0, 0], [0, 1, 0, 0]])


def model_data(packet):
    scale = packet["dyadic_scale"]
    result = []
    for p, w in zip(packet["dyadic_row_posterior_numerators"],
                    packet["dyadic_column_posterior_numerators"], strict=True):
        moment = [[sum(Q((wi[j]-wi[2])*pi[h], scale**2)
                       for pi, wi in zip(p, w, strict=True))
                   for h in range(2)] for j in range(2)]
        result.append([[2*x for x in row] + [-x for x in row] for row in moment] +
                      [[Q(1), Q(0), Q(0), Q(0)], [Q(0), Q(1), Q(0), Q(0)]])
    return result


def root_phase_errors(certificate, packet, dps):
    tight = dict(certificate, normalized_state_radius=str(Q(1, 10**110)))
    replay(tight, dps)
    k = [list(map(Q, row)) for row in tight["kernel"]]
    r, c, centers = (list(map(Q, tight[key])) for key in
                     ("row_marginals", "column_marginals", "state_centers"))
    _, _, phases = system(k, r, c, centers, [neighborhood(Q(tight["normalized_state_radius"]))]*4, 22)
    reference = [list(map(Q, row)) for row in packet["phase_centers"]]
    return [
        [upper(abs(a/point(b)-1)) for a, b in zip(phases[t][:2]+phases[t-1][:2],
                                                  reference[t][:2]+reference[t-1][:2])]
        for t in range(22)
    ]


def exact_posteriors(packet):
    kernel = [list(map(Q, row)) for row in packet["kernel"]]
    rows, cols = (list(map(Q, packet[field])) for field in ("row_marginals", "column_marginals"))
    phases = [list(map(Q, row)) for row in packet["phase_centers"]]
    for t, cur in enumerate(phases):
        z = [u*u/v for u, v in zip(cur, phases[t-1], strict=True)]
        terms = [[k*x for k, x in zip(row, z, strict=True)] for row in kernel]
        p = [[v/sum(row) for v in row] for row in terms]
        contributions = [[r*v for v in row] for r, row in zip(rows, p, strict=True)]
        totals = list(map(sum, zip(*contributions, strict=True)))
        w = [[v/h for v, h in zip(row, totals, strict=True)] for row in contributions]
        a = [cols[j]*z[j]*totals[2]/(cols[2]*totals[j]*phases[(t+1)%22][j]) for j in range(2)]
        yield p, w, a


class Basin:
    def __init__(self, packet, chart, origins):
        self.chart = chart
        self.inverse = invert_rational(chart)
        self.origins = origins
        self.steps = model_data(packet)
        self.exact_probabilities = [
            ([[point(x) for x in row] for row in p],
             [[point(x) for x in row] for row in w], [point(x) for x in ratio])
            for p, w, ratio in exact_posteriors(packet)
        ]
        self.prefixes = [chart]
        for step in self.steps:
            self.prefixes.append(matmul(step, self.prefixes[-1]))
        eye = [[Q(i == j) for j in range(4)] for i in range(4)]
        self.segments = {}
        for start in range(1, 23):
            product = eye
            self.segments[start, start] = interval_matrix(product)
            for end in range(start+1, 23):
                product = matmul(self.steps[end-1], product)
                self.segments[start, end] = interval_matrix(product)
            self.segments[start, "chart"] = interval_matrix(matmul(self.inverse, product))

    def contraction(self, radius):
        # Telescoping expands each error against an exact suffix. Keeping the exact
        # prefix separate retains the cancellations in successive steps.
        error_terms = []
        prefix = interval_matrix(self.chart)
        for t, (step, exact) in enumerate(zip(self.steps, self.exact_probabilities, strict=True)):
            tube = [e + radius*n for e, n in zip(self.origins[t], row_norms(prefix), strict=True)]
            if max(tube) >= Q(1, 10):
                return None
            local_error = derivative(*exact, tube) - interval_matrix(step)
            error_terms.append(local_error * prefix)
            prefix = interval_matrix(self.prefixes[t+1]) + sum(
                (self.segments[k+1, t+1] * term for k, term in enumerate(error_terms)),
                mp.iv.zeros(4),
            )
        return max(row_norms(interval_matrix(matmul(self.inverse, self.prefixes[-1])) + sum(
            (self.segments[k+1, "chart"] * term for k, term in enumerate(error_terms)),
            mp.iv.zeros(4),
        )))


def boundary_distance(certificate, other, packet, inverse, dps):
    replay(other, dps)
    for key in ("kernel", "row_marginals", "column_marginals", "period"):
        assert certificate[key] == other[key]
    center, outside = ([point(Q(x)) for x in model["state_centers"]]
                       for model in (certificate, other))
    inside_radius = neighborhood(Q(certificate["normalized_state_radius"]))
    outside_radius = neighborhood(Q(other["normalized_state_radius"]))
    k = [list(map(Q, row)) for row in certificate["kernel"]]
    r, c, centers = (list(map(Q, certificate[key])) for key in
                     ("row_marginals", "column_marginals", "state_centers"))
    _, _, phases = system(k, r, c, centers, [inside_radius]*4, 22)
    for t in range(22):
        pair = phases[t][:2]+phases[t-1][:2]
        assert any(0 not in v*outside_radius-u for u, v in zip(pair, outside, strict=True))
    phases = packet["phase_centers"]
    scale = [point(Q(x)) for x in phases[0][:2]+phases[-1][:2]]
    d = interval_matrix(inverse) * mp.iv.matrix([
        (b*outside_radius-a*inside_radius)/s
        for a, b, s in zip(center, outside, scale, strict=True)
    ])
    distances = [abs(x) for x in d]
    lower = max(dyadic(x._mpi_[0]) for x in distances)
    assert lower > 0
    return lower, max(map(upper, distances))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--radius", type=Q, default=Q(51859, 5000000000))
    parser.add_argument("--search", action="store_true")
    parser.add_argument("--other-root", type=Path, default=CASE / "other_return_root.json")
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    raw = (CASE / "certificate.json").read_bytes()
    certificate = json.loads(raw)
    packet = json.loads((CASE / "shooting.json").read_text())
    verified = json.loads((CASE / "verified.json").read_text())
    digest = sha256(raw).hexdigest()
    assert verified["certificate_sha256"] == packet["source_state_certificate_sha256"] == digest
    for field in ("kernel", "row_marginals", "column_marginals"):
        assert packet[field] == certificate[field]
    dps = 175
    origins = root_phase_errors(certificate, packet, dps)
    chart = [list(map(Q, row)) for row in verified["similarity_basis"]]
    basin = Basin(packet, chart, origins)
    radius = args.radius
    if args.search:
        lower, higher = 0, 10000
        denominator = 10**10
        target = Q(999999999, 10**9)
        while (cap := basin.contraction(Q(higher, denominator))) is not None and cap < target:
            lower, higher = higher, 2*higher
        while higher-lower > 1:
            middle = (lower+higher)//2
            contraction = basin.contraction(Q(middle, denominator))
            if contraction is not None and contraction < target:
                lower = middle
            else:
                higher = middle
        radius = Q(lower, denominator)
    assert radius > 0
    derivative_bound = basin.contraction(radius)
    assert derivative_bound is not None and derivative_bound < 1
    bound = Q(ceil(derivative_bound*10**9), 10**9)
    assert bound < 1
    result = {
        "status": "PASS", "certificate_sha256": digest,
        "coordinates": "x = T^(-1) (projective pair / rational shooting phase center), current first",
        "chart": verified["similarity_basis"],
        "certified_closed_ball_infinity_radius": str(radius),
        "return_lipschitz_upper": str(bound),
        "interval_decimal_digits": dps,
    }
    if args.other_root is not None:
        other_raw = args.other_root.read_bytes()
        distance = boundary_distance(certificate, json.loads(other_raw), packet, basin.inverse, dps)
        lower, higher = distance
        result["other_return_root_sha256"] = sha256(other_raw).hexdigest()
        result["other_root_distance_lower"] = str(Q(lower*10**9 // 1,10**9))
        result["other_root_distance_upper"] = str(Q(ceil(higher*10**9),10**9))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
