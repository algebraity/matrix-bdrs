#!/usr/bin/env python3
"""Exact rational cross-ratio envelope over a normalized seed box."""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("certificate", type=Path)
    ap.add_argument("--upper-power", type=int, required=True)
    ap.add_argument("--output", type=Path)
    args = ap.parse_args()
    data = json.loads(args.certificate.read_text())
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    radius = Q(data["normalized_parameter_radius"])
    assert 0 < radius < 1
    bounds = [[(v, v) for v in seed] for seed in seeds]
    for kind, block, h in data["controls"]:
        if kind == "seed":
            v = seeds[block][h]
            bounds[block][h] = (v * (1 - radius), v * (1 + radius))
    rows = [[seed[(j - i) % len(seed)] for j in range(6)]
            for seed in bounds for i in range(len(seed))]
    assert all(lo > 0 for row in rows for lo, hi in row)
    global_upper, enclosures = Q(1), []
    for j in range(6):
        for h in range(j):
            ratios = [(row[j][0] / row[h][1], row[j][1] / row[h][0]) for row in rows]
            lower, upper = min(lo for lo, hi in ratios), max(hi for lo, hi in ratios)
            global_upper = max(global_upper, upper / lower)
            enclosures.append({"columns": [j, h], "row_ratio_lower": str(lower), "row_ratio_upper": str(upper)})
    assert global_upper < Q(2) ** args.upper_power
    result = {"status": "PASS", "shape": [len(rows), 6], "arithmetic": "Exact Fraction inequalities",
              "certificate_sha256": hashlib.sha256(args.certificate.read_bytes()).hexdigest(),
              "upper_power_of_two": args.upper_power, "global_upper_rational": str(global_upper),
              "column_pair_enclosures": enclosures,
              "scope": "Uniform seed-box cross-ratio bound; actual positive column factors cancel; root existence separate"}
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({key: result[key] for key in ("status", "shape", "arithmetic", "upper_power_of_two", "scope")}))


if __name__ == "__main__":
    main()
