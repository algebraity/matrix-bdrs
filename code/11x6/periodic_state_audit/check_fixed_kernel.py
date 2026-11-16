#!/usr/bin/env python3
"""Exact fixed-kernel rank and distinct-row audit for eleven-by-six roots."""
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
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    assert data["shape"] == [11, 6] and len(K) == len(r) == 11
    assert all(len(row) == 6 and min(row) > 0 for row in K)
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1, 6)] * 6
    determinant = Q(0)
    for sigma in permutations(range(6)):
        sign = (-1) ** sum(sigma[i] > sigma[j] for i in range(6) for j in range(i + 1, 6))
        term = Q(sign)
        for i in range(6):
            term *= K[i][sigma[i]]
        determinant += term
    assert determinant != 0
    witnesses = []
    for i in range(11):
        for j in range(i):
            minor = K[i][0] * K[j][1] - K[i][1] * K[j][0]
            assert minor != 0
            witnesses.append({"rows": [i, j], "columns": [0, 1],
                              "minor_sign": 1 if minor > 0 else -1})
    assert len(witnesses) == 55
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [11, 6], "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "positive_probability_marginals": True, "uniform_column_marginals": True,
        "exact_rank": 6, "six_by_six_minor": str(determinant),
        "rank_method": "Complete720-term Leibniz determinant of first six kernel rows",
        "nonproportional_row_pairs": 55, "row_pair_witnesses": witnesses,
        "arithmetic": "Unbounded exact Fraction operations",
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "scope": "Fixed positive rational K; rank and all row distinctions survive the actual unknown-root positive column scaling. No rational actual M/start, old-root identity or stability claim",
    }
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "certificate_sha256", "checker_sha256", "exact_rank", "nonproportional_row_pairs")}))


if __name__ == "__main__":
    main()
