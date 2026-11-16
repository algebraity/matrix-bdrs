#!/usr/bin/env python3
"""Exact finite matrix audit for fixed positive periodic-state packets.

Uses rational elimination for rank and an independent complete signed
minor expansion; it does not import numerical or interval code.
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
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n = len(r), len(c)
    assert data["shape"] == [m, n] and m > 0 and n >= 2
    assert len(K) == m and all(len(row) == n and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    echelon, basis_rows, pivot_columns = [], [], []
    for index, original in enumerate(K):
        row = original[:]
        for base, pivot in zip(echelon, pivot_columns):
            scalar = row[pivot]
            row = [x - scalar * y for x, y in zip(row, base)]
        available = [j for j, x in enumerate(row) if x]
        if available:
            pivot = available[0]
            divisor = row[pivot]
            echelon.append([x / divisor for x in row])
            basis_rows.append(index)
            pivot_columns.append(pivot)
    rank = len(echelon)
    assert rank <= 6, "This complete minor replay intentionally covers only small ranks"
    determinant = Q(0)
    for sigma in permutations(range(rank)):
        parity = sum(sigma[i] > sigma[j] for i in range(rank) for j in range(i + 1, rank))
        term = Q((-1) ** parity)
        for i in range(rank):
            term *= K[basis_rows[i]][pivot_columns[sigma[i]]]
        determinant += term
    assert determinant != 0
    witnesses = []
    for i in range(m):
        for j in range(i):
            minors = [(a, K[i][0] * K[j][a] - K[i][a] * K[j][0]) for a in range(1, n)]
            valid = [(a, v) for a, v in minors if v]
            assert valid, "Two input rows are proportional"
            a, value = valid[0]
            witnesses.append({"rows": [i, j], "columns": [0, a], "sign": 1 if value > 0 else -1})
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [m, n], "exact_rank": rank, "minor_rows": basis_rows,
        "minor_columns": pivot_columns, "nonzero_rank_minor": str(determinant),
        "nonproportional_row_pairs": len(witnesses), "row_pair_witnesses": witnesses,
        "positive_probability_marginals": True,
        "uniform_column_marginals": c == [Q(1, n)] * n,
        "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "arithmetic": "Exact Fraction elimination and independent complete signed minor expansion",
        "scope": "Fixed K rank and row distinctions; positive unknown-root column scaling preserves both. No root existence or stability claim",
    }
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "shape", "exact_rank", "nonproportional_row_pairs", "certificate_sha256", "checker_sha256")}))


if __name__ == "__main__":
    main()
