#!/usr/bin/env python3
"""Exact eleven-row packet/trace binding with independent Bareiss minors."""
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
spec = importlib.util.spec_from_file_location("agent4_integer_minor_helper", HELPER)
minor_helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(minor_helper)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    sys.set_int_max_str_digits(0)
    cases = {
        "remove_small_block_row_six_cycle": "38b5d808418ac8d87e9668477e28228a7c57c515d087a17dae5ba4d5feb86849",
        "remove_large_block_row_six_cycle": "67bafdfcd98c43b543b8b8aeebe3b057cd31eddb5c26d1c9176c52f959538194",
    }
    summaries = []
    for name, expected in cases.items():
        started = datetime.now(timezone.utc).isoformat()
        folder = ROOT / "results/11x6" / name
        path = folder / "interval_certificate.json"
        assert sha(path) == expected
        packet = json.loads(path.read_text())
        traces = [ROOT / ".work/orbits" / f"remove12-flexible-remove{i}.jsonl" for i in (0, 6)]
        trace = next(p for p in traces if sha(p) == packet["source_sha256"])
        records = [json.loads(line) for line in trace.read_bytes().splitlines()]
        header = records[0]
        assert header["checker_sha256"] == "f01b3b8d8f470b86fb8dab81eea0bb5163c9e5ae5d35d881859c0f82d9d5a029"
        assert header["model_sha256"] == "5ccd48cdcff5e843ddda89bc054c53ead170e0feef21250a1c0316f9d0658cc8"
        assert header["source_shape"] == [12, 6] and header["endpoint_shape"] == [11, 6]
        assert len(header["retained_rows"]) == 11 and len(set(header["retained_rows"])) == 11
        assert len(header["removed_rows"]) == 1 and header["variables"] == 75 and header["equations"] == 10
        assert records[-1]["event"] == "stop" and Q(records[-1]["parameter_reached"]) == 1
        final = next(row for row in reversed(records) if row["event"] == "progress")
        assert Q(final["parameter"]) == 1 and Q(final["actual_removed_probability_total"]) == 0
        candidate = next(row for row in records if row["event"] == "approximate_candidate")
        assert candidate["shape"] == packet["shape"] == [11, 6]
        assert candidate["period"] == packet["period"] == 6
        for key in ("kernel", "row_marginals", "column_marginals"):
            assert candidate[key] == packet[key]
        K = [list(map(Q, row)) for row in packet["kernel"]]
        r, c = list(map(Q, packet["row_marginals"])), list(map(Q, packet["column_marginals"]))
        assert all(len(row) == 6 and min(row) > 0 and sum(row) == 1 for row in K)
        assert min(r) > 0 and sum(r) == 1 and len(set(r)) > 1 and c == [Q(1, 6)] * 6
        for key in ("current", "previous"):
            values = list(map(Q, candidate[key]))
            assert len(values) == 6 and min(values) > 0 and values[-1] == 1
        assert len(packet["state_centers"]) == 10 and min(map(Q, packet["state_centers"])) > 0
        witnesses = []
        for i in range(11):
            for k in range(i):
                j = next((j for j in range(1, 6) if K[i][j] * K[k][0] != K[k][j] * K[i][0]), None)
                assert j is not None
                witnesses.append([i, k, 0, j])
        assert len(witnesses) == 55
        scales = [lcm(*(x.denominator for x in row)) for row in K[:6]]
        integers = [[int(x * scale) for x in row] for row, scale in zip(K[:6], scales)]
        assert all(Q(a, scale) == x for row, scale, original in zip(integers, scales, K[:6]) for a, x in zip(row, original))
        determinant = minor_helper.bareiss(integers)
        assert determinant != 0
        result = {"status": "PASS", "started_utc": started,
                  "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [11, 6], "period": 6,
                  "arithmetic": "Exact Fraction binding and integer row-scaled fraction-free Bareiss determinant",
                  "certificate_sha256": expected, "trace_sha256": sha(trace), "retained_rows": header["retained_rows"],
                  "removed_rows": header["removed_rows"], "endpoint_actual_discarded_probability": "0",
                  "candidate_exact_fixed_data_match": True, "normalized_candidate_current_previous": True,
                  "row_probabilities_positive_nonuniform": True, "column_probabilities_uniform_one_sixth": True,
                  "pairwise_nonproportional_rows": 55, "row_minor_witnesses": witnesses, "full_column_rank": 6,
                  "integer_minor_rows": list(range(6)), "integer_row_scales": list(map(str, scales)),
                  "integer_minor_determinant": str(determinant),
                  "hashes": {str(p.relative_to(ROOT)): sha(p) for p in (Path(__file__), HELPER)},
                  "solver": None, "solver_variables": 0, "solver_assertions": 0,
                  "scope": "Fixed-data/source/row/rank audit; directed root and generic original-start binding audited separately; no older-root or stability transfer"}
        (folder / "AGENT4_EXACT_DATA_CHECK.json").write_text(json.dumps(result, indent=2) + "\n")
        summaries.append({k: result[k] for k in ("status", "started_utc", "stopped_utc", "certificate_sha256", "full_column_rank", "pairwise_nonproportional_rows")})
    print(json.dumps(summaries))


if __name__ == "__main__":
    main()
