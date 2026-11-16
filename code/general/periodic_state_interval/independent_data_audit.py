#!/usr/bin/env python3
"""Exact full-rank/distinct-row packet and emitted-candidate audit.

This finite arithmetic checker is separate from root/phase existence.
A failed rank witness does not exclude a valid lower-rank cycle.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from math import lcm
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
HELPER = ROOT / "code/12x5/periodic_state_certificate/independent_data_audit.py"
spec = importlib.util.spec_from_file_location("agent4_bareiss", HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    parser.add_argument("trace", type=Path)
    parser.add_argument("--driver-sha", required=True)
    parser.add_argument("--certificate-sha", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    assert sha(args.certificate) == args.certificate_sha
    data = json.loads(args.certificate.read_text())
    assert sha(args.trace) == data["source_sha256"]
    records = [json.loads(line) for line in args.trace.read_bytes().splitlines()]
    header = records[0]
    assert header["checker_sha256"] == args.driver_sha
    assert records[-1]["event"] == "stop" and Q(records[-1]["parameter_reached"]) == 1
    progress = next(x for x in reversed(records) if x["event"] == "progress")
    assert Q(progress["parameter"]) == 1 and len(progress["log_variables"]) == header["variables"]
    for key in ("physical_log_column_gap", "actual_removed_probability_total"):
        if key in progress:
            assert Q(progress[key]) == 0
    candidate = next(x for x in records if x["event"] == "approximate_candidate")
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n = len(r), len(c)
    assert data["shape"] == candidate["shape"] == [m, n] and data["period"] == candidate["period"]
    assert len(K) == m and n >= 2 and min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    assert all(len(row) == n and min(row) > 0 for row in K)
    assert K == [list(map(Q, row)) for row in candidate["kernel"]]
    assert r == list(map(Q, candidate["row_marginals"])) and c == list(map(Q, candidate["column_marginals"]))
    assert len(data["state_centers"]) == 2 * (n - 1) and min(map(Q, data["state_centers"])) > 0
    for key in ("current", "previous"):
        v = list(map(Q, candidate[key]))
        assert len(v) == n and min(v) > 0 and v[-1] == 1
    witnesses = []
    for i in range(m):
        for k in range(i):
            j = next((j for j in range(1, n) if K[i][j] * K[k][0] != K[k][j] * K[i][0]), None)
            assert j is not None
            witnesses.append([i, k, 0, j])
    rank = min(m, n)
    minor = [row[:rank] for row in K[:rank]]
    scales = [lcm(*(x.denominator for x in row)) for row in minor]
    integers = [[int(x * scale) for x in row] for row, scale in zip(minor, scales)]
    assert all(Q(a, scale) == x for row, scale, original in zip(integers, scales, minor) for a, x in zip(row, original))
    determinant = helper.bareiss(integers)
    assert determinant != 0
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [m, n], "period": data["period"],
              "certificate_sha256": sha(args.certificate), "trace_sha256": sha(args.trace),
              "runtime_sha256": header["checker_sha256"], "model_sha256": header.get("model_sha256"),
              "candidate_exact_fixed_data_and_anchor_match": True,
              "row_probabilities_positive": True, "column_probabilities": list(map(str, c)),
              "full_matrix_rank": rank, "pairwise_nonproportional_rows": len(witnesses), "row_minor_witnesses": witnesses,
              "integer_minor_rows": list(range(rank)), "integer_minor_columns": list(range(rank)),
              "integer_row_scales": list(map(str, scales)), "integer_minor_determinant": str(determinant),
              "arithmetic": "Exact Fraction binding and integer row-scaled Bareiss determinant",
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in (Path(__file__), HELPER)},
              "scope": "Full-rank/distinct-row fixed-data provenance only; true root/phase/original realization separately audited; no stability transfer"}
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc", "shape", "full_matrix_rank", "pairwise_nonproportional_rows")}))


if __name__ == "__main__":
    main()
