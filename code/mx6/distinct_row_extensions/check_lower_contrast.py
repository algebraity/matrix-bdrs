#!/usr/bin/env python3
"""Exact finite padding premises for the separate lower-contrast18 family.

The source interval derivative/image enclosure is independently replayed by
code/mx6/seed_parameter_six_cycle/check.py. This checks the rational margins
and row-ratio conditions needed to append arbitrary fixed proper orbits.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def main():
    started = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    path = root / "results/18x6/lower_crossratio_six_cycle/interval_certificate.json"
    data = json.loads(path.read_text())
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    assert len(seeds) == 3 and all(len(seed) == 6 for seed in seeds)
    radius, mass = Q(data["normalized_parameter_radius"]), Q(1, 10**100)
    assert radius == Q(1, 10**30)
    C = [list(map(Q, row)) for row in data["rational_preconditioner"]]
    norm = max(sum(map(abs, row)) for row in C)
    image = max(abs(Q(v) - 1) for pair in data["krawczyk_image"] for v in pair)
    assert norm < 2**30 and image < radius / 2
    assert Q(data["contraction_upper"]) < Q(1, 2)
    assert image + norm * mass < radius
    bounds = [[(v, v) for v in seed] for seed in seeds]
    for kind, block, index in data["controls"]:
        if kind == "seed":
            v = seeds[block][index]
            bounds[block][index] = (v * (1-radius), v * (1+radius))
    rows = [[seed[(j-s) % 6] for j in range(6)] for seed in bounds for s in range(6)]
    assert all(0 < lo <= hi for row in rows for lo, hi in row)
    for i, row in enumerate(rows):
        for other in rows[:i]:
            assert any(row[j][0]*other[0][0] > row[0][1]*other[j][1]
                       or row[j][1]*other[0][1] < row[0][0]*other[j][0]
                       for j in range(1, 6))
    contrast = Q(1)
    for j in range(6):
        for h in range(j):
            ratios = [(row[j][0]/row[h][1], row[j][1]/row[h][0]) for row in rows]
            assert min(hi for lo, hi in ratios) < Q(1, 4)
            assert max(lo for lo, hi in ratios) > 4
            contrast = max(contrast, max(hi for lo, hi in ratios)/min(lo for lo, hi in ratios))
    assert contrast < 2**66
    print(json.dumps({"status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "source_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        "arithmetic": "Unbounded exact Fraction; no interval or floating point",
        "source_shape": [18, 6], "extension_shapes": "Every m>=18, six columns",
        "total_added_mass": "1e-100", "source_image_radius_less_than": "radius/2",
        "preconditioner_norm_less_than": "2^30", "all_old_row_pairs_separated": 153,
        "old_ratio_ranges_contain": ["1/4", "4"], "crossratio_less_than": "2^66",
        "scope": "Finite padding premises; source interval enclosure and generic analytic root/valid-start proofs separate"}))


if __name__ == "__main__":
    main()
