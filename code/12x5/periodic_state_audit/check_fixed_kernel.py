#!/usr/bin/env python3
"""Independent exact fixed-kernel rank/row/contrast audit for 12x5 packets.

The determinant is computed by all 120 signed permutations, independently
of the search and interval replay implementations. Positive unknown-root
column scaling preserves every certified rank, row minor and cross-ratio.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import permutations
import json
from pathlib import Path
import sys


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    raw = args.certificate.read_bytes()
    data = json.loads(raw)
    K = [list(map(Q, row)) for row in data["kernel"]]
    r = list(map(Q, data["row_marginals"]))
    c = list(map(Q, data["column_marginals"]))
    assert data["shape"] == [12, 5] and len(K) == len(r) == 12
    assert all(len(row) == 5 and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and len(c) == 5
    assert sum(r) == sum(c) == 1
    determinant = Q(0)
    for sigma in permutations(range(5)):
        sign = (-1) ** sum(sigma[i] > sigma[j] for i in range(5) for j in range(i + 1, 5))
        term = Q(sign)
        for i in range(5):
            term *= K[i][sigma[i]]
        determinant += term
    assert determinant != 0
    row_pairs = []
    for i in range(12):
        for j in range(i):
            minor = K[i][0] * K[j][1] - K[i][1] * K[j][0]
            assert minor != 0
            row_pairs.append({"rows": [i, j], "columns": [0, 1],
                              "minor_sign": 1 if minor > 0 else -1})
    assert len(row_pairs) == 66
    max_contrast = Q(1)
    attainer = None
    for a in range(5):
        for b in range(a):
            ratios = [K[i][a] / K[i][b] for i in range(12)]
            hi = max(range(12), key=lambda i: ratios[i])
            lo = min(range(12), key=lambda i: ratios[i])
            contrast = ratios[hi] / ratios[lo]
            if contrast > max_contrast:
                max_contrast = contrast
                attainer = {"high_row": hi, "low_row": lo, "columns": [a, b]}
    power = max(0, max_contrast.numerator.bit_length() - max_contrast.denominator.bit_length())
    while Q(2) ** power <= max_contrast:
        power += 1
    assert max_contrast < Q(2) ** power
    assert power == 0 or Q(2) ** (power - 1) <= max_contrast
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [12, 5], "positive_probability_marginals": True,
        "column_marginals": list(map(str, c)), "exact_rank": 5,
        "rank_method": "Nonzero first-five-row determinant from all120 signed products",
        "five_by_five_minor": str(determinant),
        "nonproportional_row_pairs": 66, "row_pair_witnesses": row_pairs,
        "maximum_crossratio": str(max_contrast),
        "strict_crossratio_power_of_two_bound": power,
        "crossratio_attainer": attainer,
        "arithmetic": "Unbounded exact Fraction arithmetic",
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "scope": "Fixed rational K; all properties survive positive root-dependent column scaling. No unknown-root substitution, stability or rational actual-input/start claim",
    }
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ["status", "started_utc", "stopped_utc",
                     "certificate_sha256", "exact_rank", "nonproportional_row_pairs",
                     "strict_crossratio_power_of_two_bound", "checker_sha256"]}))


if __name__ == "__main__":
    main()
