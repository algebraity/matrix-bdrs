#!/usr/bin/env python3
"""Standalone replay of a six-parameter rotating-cycle interval certificate.

This uses the raw quotient rule rather than the generator's posterior
covariance derivative. No numerical candidate stream or solver is needed.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp


def utc():
    return datetime.now(timezone.utc).isoformat()


def dyadic(value):
    sign, mantissa, exponent, _ = value
    return (-1 if sign else 1) * Q(mantissa) * Q(2) ** exponent


def iv(q):
    return mp.iv.mpf(q.numerator) / mp.iv.mpf(q.denominator)


def nonsingular(matrix):
    matrix = [row[:] for row in matrix]
    for j in range(6):
        pivot = next(i for i in range(j, 6) if matrix[i][j])
        matrix[j], matrix[pivot] = matrix[pivot], matrix[j]
        for i in range(j + 1, 6):
            factor = matrix[i][j] / matrix[j][j]
            matrix[i] = [x - factor * y for x, y in zip(matrix[i], matrix[j])]
    assert all(matrix[j][j] != 0 for j in range(6))


def system(seeds, weights, z, target, controls, normalized):
    actual_seed = [[iv(v) for v in seed] for seed in seeds]
    actual_weight = [iv(v) for v in weights]
    for (kind, b, h), value in zip(controls, normalized):
        if kind == "seed":
            actual_seed[b][h] *= value
        else:
            actual_weight[b] *= value
    columns, partials = [], []
    for b, seed in enumerate(actual_seed):
        d = len(seed)
        raw = [[seed[(j - i) % d] * iv(z[j]) for j in range(6)] for i in range(d)]
        L = [sum(row) for row in raw]
        columns.append([sum(raw[i][j] / L[i] for i in range(d)) / d for j in range(6)])
        derivative = {}
        for h in range(1, d):
            draw = [[iv(seeds[b][h] * z[j]) if (j - i) % d == h else mp.iv.mpf(0)
                     for j in range(6)] for i in range(d)]
            dL = [sum(row) for row in draw]
            derivative[h] = [sum((draw[i][j] * L[i] - raw[i][j] * dL[i]) / L[i] ** 2
                                 for i in range(d)) / d for j in range(6)]
        partials.append(derivative)
    F = [sum(w * B[j] for w, B in zip(actual_weight, columns)) - iv(target[j]) for j in range(6)]
    J = [[None] * 6 for _ in range(6)]
    for h, (kind, b, index) in enumerate(controls):
        for j in range(6):
            J[j][h] = (iv(weights[b]) * columns[b][j] if kind == "weight"
                       else actual_weight[b] * partials[b][index][j])
    return F, J, actual_seed, actual_weight


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("certificate", type=Path)
    ap.add_argument("--dps", type=int, default=200)
    ap.add_argument("--output", type=Path)
    args = ap.parse_args()
    started = utc()
    data = json.loads(args.certificate.read_text())
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights = list(map(Q, data["weight_centers"]))
    assert all(v > 0 for seed in seeds for v in seed) and min(weights) > 0
    assert all(6 % len(seed) == 0 and seed[0] == 1 for seed in seeds)
    assert len(seeds) == len(weights) and sum(map(len, seeds)) == data["shape"][0]
    q = list(map(Q, data["q"]))
    assert min(q) > 0
    if "q_exponents" in data:
        assert q == [Q(2) ** e for e in data["q_exponents"]]
    assert len(q) == 6 and all(q != q[h:] + q[:h] for h in range(1, 6))
    d, e = q[1:] + q[:1], q[2:] + q[:2]
    z = [a * a / b for a, b in zip(d, e)]
    ratios = [a / b for a, b in zip(z, q)]
    target = [v / sum(ratios) for v in ratios]
    assert list(map(Q, data["z"])) == z and list(map(Q, data["target"])) == target
    assert Q(data["alpha"]) == sum(ratios) / 6
    assert list(map(Q, data["initial_column_factor"])) == d
    assert list(map(Q, data["initial_v"])) == [a / b for a, b in zip(d, e)]
    assert list(map(Q, data["column_marginals"])) == [Q(1, 6)] * 6
    controls = data["controls"]
    assert len(controls) == len(set(map(tuple, controls))) == 6
    for kind, b, h in controls:
        assert 0 <= b < len(seeds)
        assert (kind == "weight" and h == 0) or (kind == "seed" and 1 <= h < len(seeds[b]))
    C = [list(map(Q, row)) for row in data["rational_preconditioner"]]
    assert len(C) == 6 and all(len(row) == 6 for row in C)
    nonsingular(C)
    radius = Q(data["normalized_parameter_radius"])
    exponent = len(str(radius.denominator)) - 1
    assert radius == Q(1, 10 ** exponent) and exponent > 0
    mp.iv.dps = args.dps
    X = [mp.iv.mpf(["0." + "9" * exponent, "1." + "0" * (exponent - 1) + "1"])] * 6
    F0, _, _, _ = system(seeds, weights, z, target, controls, [mp.iv.mpf(1)] * 6)
    _, J, seed_box, mass_box = system(seeds, weights, z, target, controls, X)
    assert all(dyadic(v._mpi_[0]) > 0 for seed in seed_box for v in seed)
    assert all(dyadic(v._mpi_[0]) > 0 for v in mass_box)
    remainder = [[mp.iv.mpf(int(i == j)) - sum(iv(C[i][k]) * J[k][j] for k in range(6))
                  for j in range(6)] for i in range(6)]
    contraction = max(dyadic(sum(abs(v) for v in row)._mpi_[1]) for row in remainder)
    assert contraction < Q(1, 2)
    dx = mp.iv.mpf([f"-1e-{exponent}", f"1e-{exponent}"])
    for i in range(6):
        K = 1 - sum(iv(C[i][j]) * F0[j] for j in range(6)) + sum(remainder[i][j] * dx for j in range(6))
        lo, hi = map(dyadic, K._mpi_)
        assert 1 - radius < lo <= hi < 1 + radius
    rows = [[seed[(j - i) % len(seed)] for j in range(6)] for seed in seed_box for i in range(len(seed))]
    separated = 0
    for i, row in enumerate(rows):
        for other in rows[:i]:
            for j in range(1, 6):
                lo, hi = map(dyadic, (row[j] * other[0] - row[0] * other[j])._mpi_)
                if lo > 0 or hi < 0:
                    separated += 1
                    break
    assert separated == len(rows) * (len(rows) - 1) // 2
    result = {"status": "PASS: independently replayed strict Krawczyk inclusion and distinct row directions",
              "shape": data["shape"], "period": 6, "started_utc": started, "stopped_utc": utc(),
              "mpmath_version": mp.__version__, "interval_decimal_digits": args.dps,
              "unknowns": 6, "row_pairs_separated": separated, "contraction_less_than_one_half": True,
              "certificate_sha256": hashlib.sha256(args.certificate.read_bytes()).hexdigest(),
              "scope": "Certified rotating-parameter root; analytic original-start binding and full Lean coverage separate"}
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
