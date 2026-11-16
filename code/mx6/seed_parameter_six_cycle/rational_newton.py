#!/usr/bin/env python3
"""Exact rational center checks for a compact Newton existence certificate.

The analytic Hessian bound and Banach implication are documented separately.
This script checks their finite rational premises, not a Lean theorem.
"""
import argparse
from datetime import datetime, timezone
from decimal import Decimal, localcontext
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys


def utc():
    return datetime.now(timezone.utc).isoformat()


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, list):
        return [encode(v) for v in value]
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    return value


def rounded(value):
    with localcontext() as context:
        context.prec = 40
        return Q(str(Decimal(value.numerator) / Decimal(value.denominator)))


def center_system(seeds, weights, q, controls):
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    ratios = [z[j] / q[j] for j in range(6)]
    p = [v / sum(ratios) for v in ratios]
    columns, derivatives = [], []
    for b, seed in enumerate(seeds):
        size = len(seed)
        raw = [[seed[(j - i) % size] * z[j] for j in range(6)] for i in range(size)]
        totals = list(map(sum, raw))
        columns.append([sum(raw[i][j] / totals[i] for i in range(size)) / size for j in range(6)])
        partial = {}
        for h in range(1, size):
            draw = [[seed[h] * z[j] if (j - i) % size == h else Q(0)
                     for j in range(6)] for i in range(size)]
            dtotals = list(map(sum, draw))
            partial[h] = [sum((draw[i][j] * totals[i] - raw[i][j] * dtotals[i]) / totals[i] ** 2
                              for i in range(size)) / size for j in range(6)]
        derivatives.append(partial)
    F0 = [sum(w * col[j] for w, col in zip(weights, columns)) - p[j] for j in range(6)]
    J0 = [[weights[b] * (columns[b][j] if kind == "weight" else derivatives[b][h][j])
           for kind, b, h in controls] for j in range(6)]
    return F0, J0


def verify(data):
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights, q = [list(map(Q, data[key])) for key in ("weight_centers", "q")]
    controls = data["controls"]
    C = [list(map(Q, row)) for row in data["rational_preconditioner"]]
    assert len(q) == 6 and len(seeds) == len(weights)
    assert all(len(seed) in (1, 2, 3, 6) for seed in seeds)
    assert len(C) == 6 and all(len(row) == 6 for row in C)
    assert len(controls) == 6 == len(set(map(tuple, controls)))
    assert min(weights) > 0 and sum(weights) <= 2
    assert all(v > 0 for seed in seeds for v in seed) and min(q) > 0
    for kind, block, index in controls:
        assert 0 <= block < len(seeds)
        assert (kind == "weight" and index == 0) or (kind == "seed" and 0 < index < len(seeds[block]))
    F0, J0 = center_system(seeds, weights, q, controls)
    Cnorm = max(sum(map(abs, row)) for row in C)
    defect = max(sum(abs(Q(i == j) - sum(C[i][k] * J0[k][j] for k in range(6)))
                     for j in range(6)) for i in range(6))
    displacement = max(abs(sum(C[i][j] * F0[j] for j in range(6))) for i in range(6))
    N, S, delta, radius = [Q(data[key]) for key in ("preconditioner_norm_bound", "center_jacobian_error_bound",
                                                  "center_displacement_bound", "normalized_parameter_radius")]
    assert Cnorm <= N and defect < S and displacement < delta
    assert 0 < radius <= Q(1, 2)
    assert data["entrywise_hessian_bound"] == 64
    contraction = S + 36 * 64 * N * radius
    assert contraction < Q(1, 2) and delta < radius / 4
    # Center defect<1 implies CJ0 and therefore C are nonsingular.
    assert defect < 1
    assert all(q != q[h:] + q[:h] for h in range(1, 6))
    seed_bounds = [[(value, value) for value in seed] for seed in seeds]
    for kind, block, index in controls:
        if kind == "seed":
            value = seeds[block][index]
            seed_bounds[block][index] = (value * (1 - radius), value * (1 + radius))
    rows = [[seed[(j - i) % len(seed)] for j in range(6)]
            for seed in seed_bounds for i in range(len(seed))]
    separated = 0
    for i, row in enumerate(rows):
        for other in rows[:i]:
            for j in range(1, 6):
                lower = row[j][0] * other[0][0] - row[0][1] * other[j][1]
                upper = row[j][1] * other[0][1] - row[0][0] * other[j][0]
                if lower > 0 or upper < 0:
                    separated += 1
                    break
    assert separated == len(rows) * (len(rows) - 1) // 2
    return {"shape": [len(rows), 6], "row_pairs_separated": separated,
            "rational_center_checks": "PASS", "contraction_less_one_half": True,
            "center_displacement_less_radius_quarter": True,
            "scope": "Exact rational finite premises; analytic Hessian/Banach theorem and full Lean binding separate"}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("certificate", type=Path)
    ap.add_argument("--generate", type=Path, help="Create a compact rational certificate from an interval certificate")
    ap.add_argument("--export-center-data", type=Path,
                    help="Export exact F0, J0 and C arrays for formal replay")
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    started = utc()
    source = json.loads(args.certificate.read_text())
    if args.generate:
        data = {"seed_centers": [[rounded(Q(v)) for v in seed] for seed in source["seed_centers"]],
                "weight_centers": [rounded(Q(v)) for v in source["weight_centers"]],
                "q": [rounded(Q(v)) for v in source["q"]], "controls": source["controls"],
                "rational_preconditioner": [[rounded(Q(v)) for v in row] for row in source["rational_preconditioner"]],
                "preconditioner_norm_bound": Q(2 ** 25), "center_jacobian_error_bound": Q(1, 10 ** 30),
                "center_displacement_bound": Q(1, 10 ** 30), "normalized_parameter_radius": Q(1, 10 ** 20),
                "entrywise_hessian_bound": 64, "center_decimal_significant_digits": 40,
                "source_interval_certificate_sha256": hashlib.sha256(args.certificate.read_bytes()).hexdigest()}
        result = verify(data)
        data.update({"generated_utc": utc(), "verification": result})
        args.generate.write_text(json.dumps(encode(data), indent=2) + "\n")
    else:
        result = verify(source)
    if args.export_center_data:
        assert not args.generate, "Export from a saved rational certificate"
        seeds = [list(map(Q, seed)) for seed in source["seed_centers"]]
        weights, q = [list(map(Q, source[key])) for key in ("weight_centers", "q")]
        F0, J0 = center_system(seeds, weights, q, source["controls"])
        arrays = {"certificate_sha256": hashlib.sha256(args.certificate.read_bytes()).hexdigest(),
                  "source_script_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  "generated_utc": utc(), "normalized_control_center": [1] * 6,
                  "F0": F0, "J0": J0, "C": source["rational_preconditioner"],
                  "controls": source["controls"],
                  "arithmetic": "Exact normalized Python Fraction arrays; formal identity verification separate"}
        args.export_center_data.write_text(json.dumps(encode(arrays), indent=2) + "\n")
    result.update({"started_utc": started, "stopped_utc": utc(),
                   "arithmetic": "Unbounded exact Python Fraction; no interval or floating-point premise"})
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
