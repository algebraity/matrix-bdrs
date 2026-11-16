#!/usr/bin/env python3
"""Certify a rotating six-cycle parameter root with directed intervals.

Six well-conditioned positive seed/mass parameters vary near rational
centers; all remaining parameters are fixed rationals. A rational
preconditioner and an interval Krawczyk inclusion certify a unique root.
The original matrix/start formulas are the standard rotating construction.
Full Lean verification of the new interval binding is separate.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

from reduce_cycle import invert
from rotating_search import encode, rotate, setup, utc


def dyadic(value):
    sign, mantissa, exponent, _ = value
    return (-1 if sign else 1) * Q(mantissa) * Q(2) ** exponent


def as_number(ctx, q):
    return ctx.mpf(q.numerator) / ctx.mpf(q.denominator)


def block_response(seed, z):
    d = len(seed)
    posteriors = []
    for i in range(d):
        row = [seed[(j - i) % d] * z[j] for j in range(6)]
        total = sum(row)
        posteriors.append([v / total for v in row])
    B = [sum(row[j] for row in posteriors) / d for j in range(6)]
    derivative = [[sum(row[j] * ((1 if (j - i) % d == h else 0)
                                 - sum(row[l] for l in range(6) if (l - i) % d == h))
                       for i, row in enumerate(posteriors)) / d
                   for h in range(d)] for j in range(6)]
    return B, derivative


def evaluate(ctx, seeds, weights, z, p, controls, t):
    seed_values = [[as_number(ctx, q) for q in seed] for seed in seeds]
    masses = [as_number(ctx, q) for q in weights]
    for variable, multiplier in zip(controls, t):
        kind, block, index = variable
        if kind == "seed":
            seed_values[block][index] *= multiplier
        else:
            masses[block] *= multiplier
    columns, derivatives = [], []
    for seed in seed_values:
        B, derivative = block_response(seed, [as_number(ctx, q) for q in z])
        columns.append(B)
        derivatives.append(derivative)
    F = [sum(w * B[j] for w, B in zip(masses, columns)) - as_number(ctx, p[j]) for j in range(6)]
    J = [[None] * len(controls) for _ in range(6)]
    for h, (kind, block, index) in enumerate(controls):
        for j in range(6):
            if kind == "weight":
                J[j][h] = as_number(ctx, weights[block]) * columns[block][j]
            else:
                J[j][h] = masses[block] * derivatives[block][j][index] / t[h]
    return F, J, seed_values, masses


def select_controls(seeds, weights, z, p):
    choices = [("weight", b, 0) for b in range(len(seeds))]
    choices += [("seed", b, h) for b, seed in enumerate(seeds) for h in range(1, len(seed))]
    _, J, _, _ = evaluate(mp.mp, seeds, weights, z, p, choices, [mp.mpf(1)] * len(choices))
    vectors = [[J[j][h] / as_number(mp.mp, p[j]) for j in range(6)] for h in range(len(choices))]
    selected, orthogonal = [], []
    for _ in range(6):
        candidates = []
        for h, v in enumerate(vectors):
            if h in selected:
                continue
            remainder = v[:]
            for _ in range(2):
                for u in orthogonal:
                    coefficient = sum(x * y for x, y in zip(remainder, u))
                    remainder = [x - coefficient * y for x, y in zip(remainder, u)]
            norm2 = sum(x * x for x in remainder)
            candidates.append((norm2, h, remainder))
        norm2, h, remainder = max(candidates)
        assert norm2 > mp.mpf("1e-150"), "No well-resolved rank-six parameter interface"
        selected.append(h)
        orthogonal.append([v / mp.sqrt(norm2) for v in remainder])
    return [choices[h] for h in selected]


def certify(seeds, weights, q, digits):
    assert len(q) == 6 and min(q) > 0
    assert all(rotate(q, h) != q for h in range(1, 6))
    z, alpha, p = setup(q)
    controls = select_controls(seeds, weights, z, p)
    _, J0, _, _ = evaluate(mp.mp, seeds, weights, z, p, controls, [mp.mpf(1)] * 6)
    approximate_inverse = mp.inverse(mp.matrix(J0))
    C = [[Q(mp.nstr(approximate_inverse[i, j], digits - 30)) for j in range(6)] for i in range(6)]
    invert(C)  # Exact rational nonsingularity, needed for CF=0 => F=0.
    Ci = [[as_number(mp.iv, value) for value in row] for row in C]
    F0, _, _, _ = evaluate(mp.iv, seeds, weights, z, p, controls, [mp.iv.mpf(1)] * 6)
    found = None
    for exponent in (30, 40, 50, 60, 70, 80, 90):
        radius = Q(1, 10 ** exponent)
        X = [mp.iv.mpf(["0." + "9" * exponent, "1." + "0" * (exponent - 1) + "1"])] * 6
        _, J, seed_box, mass_box = evaluate(mp.iv, seeds, weights, z, p, controls, X)
        remainder = [[mp.iv.mpf(int(i == j)) - sum(Ci[i][k] * J[k][j] for k in range(6))
                      for j in range(6)] for i in range(6)]
        contraction = max(dyadic(sum(abs(v) for v in row)._mpi_[1]) for row in remainder)
        image = []
        centered_box = mp.iv.mpf([f"-1e-{exponent}", f"1e-{exponent}"])
        for i in range(6):
            image.append(1 - sum(Ci[i][j] * F0[j] for j in range(6))
                         + sum(remainder[i][j] * centered_box for j in range(6)))
        intervals = [[dyadic(v._mpi_[0]), dyadic(v._mpi_[1])] for v in image]
        inside = all(1 - radius < lo <= hi < 1 + radius for lo, hi in intervals)
        if inside and contraction < Q(1, 2):
            found = radius, intervals, contraction, seed_box, mass_box
            break
    assert found is not None, "No strict Krawczyk inclusion at tested radii"
    radius, intervals, contraction, seed_box, mass_box = found
    assert all(dyadic(v._mpi_[0]) > 0 for seed in seed_box for v in seed)
    assert all(dyadic(v._mpi_[0]) > 0 for v in mass_box)
    rows = [[seed[(j - i) % len(seed)] for j in range(6)] for seed in seed_box for i in range(len(seed))]
    separated = 0
    for i, row in enumerate(rows):
        for other in rows[:i]:
            for j in range(1, 6):
                difference = row[j] * other[0] - row[0] * other[j]
                lo, hi = map(dyadic, difference._mpi_)
                if lo > 0 or hi < 0:
                    separated += 1
                    break
    d, e = rotate(q, -1), rotate(q, -2)
    return {"shape": [len(rows), 6], "period": 6, "seed_centers": seeds,
            "weight_centers": weights, "q": q, "z": z,
            "target": p, "alpha": alpha, "controls": [list(v) for v in controls],
            "normalized_parameter_center": [1] * 6, "normalized_parameter_radius": radius,
            "rational_preconditioner": C, "krawczyk_image": intervals,
            "contraction_upper": contraction, "strict_interior": True,
            "positive_seed_and_mass_boxes": True, "preconditioner_exactly_nonsingular": True,
            "row_pair_count": len(rows) * (len(rows) - 1) // 2,
            "row_pairs_certifiably_nonproportional": separated,
            "all_rows_nonproportional": separated == len(rows) * (len(rows) - 1) // 2,
            "initial_column_factor": d, "initial_v": [a / b for a, b in zip(d, e)],
            "column_marginals": [Q(1, 6)] * 6,
            "row_marginal_formula": "r_(block,shift)=root_block_weight/block_length",
            "matrix_formula": "M_(block,shift),j=root_seed_block[(j-shift)%block_length]*initial_column_factor[j]",
            "root_system": "sum_block root_weight*orbit_response(root_seed,z)=target",
            "scope": "Certified parameter root and analytic valid-start rotating-cycle binding; full Lean interval binding separate"}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("candidate", type=Path)
    ap.add_argument("--rows", type=int, choices=[18, 30, 42, 44, 48], required=True)
    ap.add_argument("--dps", type=int, default=200)
    ap.add_argument("--out", type=Path, required=True)
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    mp.mp.dps = mp.iv.dps = args.dps
    started = utc()
    records = [json.loads(line) for line in args.candidate.read_text().splitlines()]
    data = next(row for row in records if row.get("event") == "approximate_candidate")
    seeds = [list(map(Q, seed)) for seed in data["seed_values"]]
    weights = list(map(Q, data["weights"]))
    base_rows = sum(map(len, seeds))
    additions = {30: [], 42: [[0, 1, 2, 3, 4, 5], [0, 1, 4, 9, 16, 25]],
                 44: [[0, 1, 2, 3, 4, 5], [0, 1, 4, 9, 16, 25], [0, 1]],
                 48: [[0, 1, 2, 3, 4, 5], [0, 1, 4, 9, 16, 25], [0, 2, 0, 3, 1, 4]]}
    if args.rows == base_rows:
        extra_seeds = []
    else:
        assert base_rows == 30 and args.rows in additions
        extra_seeds = additions[args.rows]
    for exponents in extra_seeds:
        seeds.append([Q(2) ** e for e in exponents])
        weights.append(Q(1, 10 ** 180))
    q = list(map(Q, data["q_values"])) if "q_values" in data else [Q(2) ** e for e in data["q_exponents"]]
    certificate = certify(seeds, weights, q, args.dps)
    if "q_exponents" in data:
        certificate["q_exponents"] = data["q_exponents"]
    assert certificate["shape"] == [args.rows, 6]
    certificate.update({"started_utc": started, "stopped_utc": utc(),
                        "mpmath_version": mp.__version__, "interval_decimal_digits": args.dps,
                        "source_sha256": hashlib.sha256(args.candidate.read_bytes()).hexdigest(),
                        "verification": "Directed-interval Krawczyk PASS; formal semantic binding pending"})
    args.out.mkdir(parents=True, exist_ok=True)
    (args.out / "interval_certificate.json").write_text(json.dumps(encode(certificate), indent=2) + "\n")
    print(json.dumps({k: encode(certificate[k]) for k in ("shape", "period", "started_utc", "stopped_utc",
                                                       "normalized_parameter_radius", "contraction_upper",
                                                       "all_rows_nonproportional", "verification")}), flush=True)


if __name__ == "__main__":
    main()
