#!/usr/bin/env python3
"""Exact rational padding/envelope checks for the all-m>=18 family.

No numerical search: append fixed positive proper-orbit blocks to the
compact18 model and check the unchanged Jacobian and residual margins.
The general root-existence and original-cycle theorems are separate.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location("rational_root", ROOT / "code/mx6/seed_parameter_six_cycle/rational_newton.py")
root = importlib.util.module_from_spec(spec)
spec.loader.exec_module(root)


def padding(rows):
    if rows == 0:
        return []
    if rows == 1:
        return [[Q(1)]]
    seeds = [[Q(1), Q(2), Q(4)]] if rows % 2 else []
    remaining = rows - 3 if rows % 2 else rows
    seeds += [[Q(1), 1 + Q(1, i + 2)] for i in range(remaining // 2)]
    assert sum(map(len, seeds)) == rows
    return seeds


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write-packets", action="store_true")
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    started = root.utc()
    source = ROOT / "results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json"
    data = json.loads(source.read_text())
    root.verify(data)
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights, q = [list(map(Q, data[key])) for key in ("weight_centers", "q")]
    assert len(seeds) == 3 and all(len(seed) == 6 for seed in seeds)
    assert sum(weights) < Q(3, 2)
    radius, N, delta = [Q(data[key]) for key in ("normalized_parameter_radius", "preconditioner_norm_bound",
                                               "center_displacement_bound")]
    total_added_mass = Q(1, 10 ** 40)
    new_delta = delta + N * total_added_mass
    assert new_delta < radius / 4 and sum(weights) + total_added_mass < 2
    bounds = [[(v, v) for v in seed] for seed in seeds]
    for kind, b, h in data["controls"]:
        if kind == "seed":
            v = seeds[b][h]
            bounds[b][h] = (v * (1 - radius), v * (1 + radius))
    rows = [[s[(j - i) % 6] for j in range(6)] for s in bounds for i in range(6)]
    crossratio_bound = Q(1)
    for j in range(6):
        for h in range(j):
            ratios = [(row[j][0] / row[h][1], row[j][1] / row[h][0]) for row in rows]
            assert min(hi for lo, hi in ratios) < Q(1, 4)
            assert max(lo for lo, hi in ratios) > 4
            crossratio_bound = max(crossratio_bound, max(hi for lo, hi in ratios) / min(lo for lo, hi in ratios))
    assert crossratio_bound < Q(2) ** 69
    oldF, oldJ = root.center_system(seeds, weights, q, data["controls"])
    cases = []
    for m in (30, 42, 44, 48):
        added = padding(m - 18)
        mass = total_added_mass / len(added)
        new_seeds, new_weights = seeds + added, weights + [mass] * len(added)
        F, J = root.center_system(new_seeds, new_weights, q, data["controls"])
        assert J == oldJ
        E = [a - b for a, b in zip(F, oldF)]
        assert min(E) > 0 and sum(E) == total_added_mass
        packet = dict(data)
        packet.update({"seed_centers": new_seeds, "weight_centers": new_weights,
                       "center_displacement_bound": new_delta,
                       "source_compact18_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
                       "total_added_mass": total_added_mass,
                       "construction": "Distinct proper-orbit padding of compact18; same six free controls"})
        check = root.verify(root.encode(packet))
        if args.write_packets:
            out = ROOT / f"results/{m}x6/proper_block_extension"
            out.mkdir(parents=True, exist_ok=True)
            (out / "rational_newton_certificate.json").write_text(json.dumps(root.encode(packet), indent=2) + "\n")
        cases.append(check)
    print(json.dumps({"status": "PASS", "started_utc": started, "stopped_utc": root.utc(),
                      "arithmetic": "Unbounded exact Fraction; no interval or floating point",
                      "added_total_mass": str(total_added_mass),
                      "all_added_row_ratios_between": ["1/4", "4"],
                      "all_m_crossratio_upper": "2^69", "old_column_envelopes_contain_added_rows": True,
                      "concrete_cases": cases,
                      "scope": "Finite premises and explicit padding packets; generic analytic/Lean existence coverage separate"}), flush=True)


if __name__ == "__main__":
    main()
