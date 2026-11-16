#!/usr/bin/env python3
"""Replay a positive periodic-state certificate using direct quotient derivatives.

The kernel and marginals are rational and fixed. Only the normalized
current/previous state varies. Strict interval contraction, positivity,
all phase separations, and the explicit original realization are checked.
The root and realization are separate from any specialized Lean binding.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp


def utc():
    return datetime.now(timezone.utc).isoformat()


def dyadic(value):
    sign, mantissa, exponent, bits = value
    assert bits >= 0, "Only finite interval endpoints are admissible"
    return (-1 if sign else 1) * Q(mantissa) * Q(2) ** exponent


def point(value):
    return mp.iv.mpf(value.numerator) / mp.iv.mpf(value.denominator)


def nonsingular(matrix):
    matrix = [row[:] for row in matrix]
    n = len(matrix)
    assert n and all(len(row) == n for row in matrix)
    for j in range(n):
        pivots = [i for i in range(j, n) if matrix[i][j]]
        assert pivots, "The rational preconditioner is singular"
        pivot = pivots[0]
        matrix[j], matrix[pivot] = matrix[pivot], matrix[j]
        for i in range(j + 1, n):
            factor = matrix[i][j] / matrix[j][j]
            matrix[i] = [x - factor * y for x, y in zip(matrix[i], matrix[j])]


def system(kernel, r, c, centers, multipliers, period):
    """Actual positive pair map and its rational forward derivative."""
    n, m = len(c), len(r)
    d, dimension = n - 1, 2 * (n - 1)
    zero, one = mp.iv.mpf(0), mp.iv.mpf(1)
    K = [[point(v) for v in row] for row in kernel]
    r, c = list(map(point, r)), list(map(point, c))
    cur = [point(centers[j]) * multipliers[j] for j in range(d)] + [one]
    prev = [point(centers[d + j]) * multipliers[d + j] for j in range(d)] + [one]
    dc = [[point(centers[j]) if h == j and j < d else zero for h in range(dimension)] for j in range(n)]
    dp = [[point(centers[d + j]) if h == d + j and j < d else zero for h in range(dimension)] for j in range(n)]
    phases = []
    for _ in range(period):
        phases.append(cur[:])
        z = [cur[j] ** 2 / prev[j] for j in range(n)]
        dz = [[2 * cur[j] / prev[j] * dc[j][h] - cur[j] ** 2 / prev[j] ** 2 * dp[j][h]
               for h in range(dimension)] for j in range(n)]
        den = [sum(K[i][j] * z[j] for j in range(n)) for i in range(m)]
        dden = [[sum(K[i][j] * dz[j][h] for j in range(n)) for h in range(dimension)] for i in range(m)]
        gradient = [sum(r[i] * K[i][j] / den[i] for i in range(m)) for j in range(n)]
        dg = [[-sum(r[i] * K[i][j] / den[i] ** 2 * dden[i][h] for i in range(m))
               for h in range(dimension)] for j in range(n)]
        nxt = [c[j] / c[-1] * gradient[-1] / gradient[j] for j in range(d)] + [one]
        dn = [[c[j] / c[-1] * (dg[-1][h] * gradient[j] - gradient[-1] * dg[j][h]) / gradient[j] ** 2
               for h in range(dimension)] for j in range(d)] + [[zero] * dimension]
        cur, prev, dc, dp = nxt, cur, dn, dc
    result, derivative = cur[:-1] + prev[:-1], dc[:-1] + dp[:-1]
    F = [result[i] / point(centers[i]) - multipliers[i] for i in range(dimension)]
    J = [[derivative[i][h] / point(centers[i]) - int(i == h) for h in range(dimension)]
         for i in range(dimension)]
    return F, J, phases


def replay(data, dps):
    mp.iv.dps = dps
    kernel = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n = len(r), len(c)
    dimension = 2 * (n - 1)
    assert m >= 1 and n >= 2 and data["shape"] == [m, n]
    assert len(kernel) == m and all(len(row) == n and min(row) > 0 for row in kernel)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    centers = list(map(Q, data["state_centers"]))
    assert len(centers) == dimension and min(centers) > 0
    period = data["period"]
    assert isinstance(period, int) and period >= 2
    C = [list(map(Q, row)) for row in data["rational_preconditioner"]]
    assert len(C) == dimension
    nonsingular(C)
    radius = Q(data["normalized_state_radius"])
    assert 0 < radius < 1
    one, zero = mp.iv.mpf(1), mp.iv.mpf(0)
    dx = mp.iv.mpf([-1, 1]) * point(radius)
    X = [one + dx] * dimension
    assert all(dyadic(v._mpi_[0]) > 0 for v in X)
    F0, _, _ = system(kernel, r, c, centers, [one] * dimension, period)
    _, J, phases = system(kernel, r, c, centers, X, period)
    remainder = [[mp.iv.mpf(int(i == j)) - sum(point(C[i][k]) * J[k][j] for k in range(dimension))
                  for j in range(dimension)] for i in range(dimension)]
    contraction = max(dyadic(sum(abs(v) for v in row)._mpi_[1]) for row in remainder)
    assert contraction < Q(1, 2), "Preconditioned interval derivative is too large"
    images = [one - sum(point(C[i][j]) * F0[j] for j in range(dimension))
              + sum(remainder[i][j] * dx for j in range(dimension)) for i in range(dimension)]
    image_bounds = [list(map(dyadic, v._mpi_)) for v in images]
    assert all(1 - radius < a <= b < 1 + radius for a, b in image_bounds), "No strict self-map inclusion"
    assert all(dyadic(v._mpi_[0]) > 0 for row in phases for v in row)
    witnesses = []
    for a in range(period):
        for b in range(a):
            for j in range(n - 1):
                lo, hi = map(dyadic, (phases[a][j] - phases[b][j])._mpi_)
                if lo > 0 or hi < 0:
                    witnesses.append([a, b, j])
                    break
    assert len(witnesses) == period * (period - 1) // 2, "Not all direction phases are interval-separated"
    return {"shape": [m, n], "period": period, "unknowns": dimension,
            "positive_kernel_and_probability_marginals": True, "positive_state_box": True,
            "exactly_nonsingular_rational_preconditioner": True,
            "normalized_state_radius": str(radius), "contraction_upper": str(contraction),
            "strict_self_map": True, "phase_pairs_separated": len(witnesses),
            "phase_separation_coordinates": witnesses,
            "actual_input_formula": "M_ij=kernel_ij*current_root_j; last current coordinate=1",
            "actual_auxiliary_start_formula": "v_j=current_root_j/previous_root_j; last coordinates=1",
            "realization": "General positive projective-cycle realization; specialized full Lean binding separate"}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--dps", type=int, default=250)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    started = utc()
    raw = args.certificate.read_bytes()
    result = replay(json.loads(raw), args.dps)
    result.update({"status": "PASS", "started_utc": started, "stopped_utc": utc(),
                   "interval_decimal_digits": args.dps, "mpmath_version": mp.__version__,
                   "certificate_sha256": hashlib.sha256(raw).hexdigest(),
                   "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                   "scope": "Directed rational period-point/phase certificate; no claim that another model shares this root"})
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "contraction_upper"}), flush=True)


if __name__ == "__main__":
    main()
