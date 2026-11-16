#!/usr/bin/env python3
"""Exact candidate/packet binding and integer rank/row-direction audit.

No production numerical module is imported. Integer row scaling and
fraction-free Bareiss elimination complement the rational rank checks.
The interval root and phase witnesses are replayed separately.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
from math import lcm
from pathlib import Path
import hashlib
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
RUNTIME = "30bd76245e7b08cb804726e07c7534e15aee5467312d07831eb72fb9a6358ee3"
MODEL = "df4f94fcf0b303f9326ab1f9ff86418bae18abab9fa20744482e14bd041698f1"
BASE = "c315427fb9f7b9a590a15c52623bfe7ed716541409c0b77b8bd283b3d1b18833"
CERTS = {
    "uniform_column_six_cycle": "5b62680cf3ee741a3dc7f6ee309f63b3120498500b0431ed7f3fffaa07954a7f",
    "weighted_column_six_cycle": "b92fa32d8b32ed86c180405e70aea50441861055db3f4acc58922c052f4e4fba",
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def bareiss(matrix):
    a = [row[:] for row in matrix]
    previous, sign = 1, 1
    for k in range(len(a) - 1):
        if not a[k][k]:
            i = next((i for i in range(k + 1, len(a)) if a[i][k]), None)
            if i is None:
                return 0
            a[k], a[i] = a[i], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, len(a)):
            for j in range(k + 1, len(a)):
                value = pivot * a[i][j] - a[i][k] * a[k][j]
                assert value % previous == 0
                a[i][j] = value // previous
            a[i][k] = 0
        previous = pivot
    return sign * a[-1][-1]


def main():
    sys.set_int_max_str_digits(0)
    all_cases = []
    for name, expected in CERTS.items():
        started = datetime.now(timezone.utc).isoformat()
        folder = ROOT / "results/12x5" / name
        path = folder / "interval_certificate.json"
        assert sha(path) == expected
        packet = json.loads(path.read_text())
        uniform = name.startswith("uniform")
        trace = ROOT / ".work/orbits" / ("merge12x6-column4-flexible-kernel-" + ("uniform5" if uniform else "weighted5") + ".jsonl")
        raw = trace.read_bytes()
        assert hashlib.sha256(raw).hexdigest() == packet["source_sha256"]
        records = [json.loads(line) for line in raw.splitlines()]
        header = records[0]
        assert header["checker_sha256"] == RUNTIME and header["model_sha256"] == MODEL
        assert header["base_evaluator_sha256"] == BASE
        assert header["variables"] == 69 and header["equations"] == 10
        assert header["merge_pair"] == [4, 5]
        assert header["uniform_five_column_endpoint"] == uniform
        assert records[-1]["event"] == "stop" and Q(records[-1]["parameter_reached"]) == 1
        final = next(row for row in reversed(records) if row["event"] == "progress")
        assert Q(final["parameter"]) == 1 and Q(final["physical_log_column_gap"]) == 0
        assert len(final["log_variables"]) == 69
        candidates = [row for row in records if row["event"] == "approximate_candidate"]
        assert len(candidates) == 1
        candidate = candidates[0]
        assert candidate["shape"] == packet["shape"] == [12, 5]
        assert candidate["period"] == packet["period"] == 6
        for key in ("kernel", "row_marginals", "column_marginals"):
            assert candidate[key] == packet[key]
        K = [list(map(Q, row)) for row in packet["kernel"]]
        r, c = list(map(Q, packet["row_marginals"])), list(map(Q, packet["column_marginals"]))
        assert all(len(row) == 5 and min(row) > 0 and sum(row) == 1 for row in K)
        assert min(r) > 0 and sum(r) == sum(c) == 1 and len(set(r)) > 1
        assert c == ([Q(1, 5)] * 5 if uniform else [Q(1, 6)] * 4 + [Q(1, 3)])
        for key in ("current", "previous"):
            state = list(map(Q, candidate[key]))
            assert len(state) == 5 and min(state) > 0 and state[-1] == 1
        assert len(packet["state_centers"]) == 8 and min(map(Q, packet["state_centers"])) > 0
        witnesses = []
        for i in range(12):
            for k in range(i):
                j = next((j for j in range(1, 5) if K[i][j] * K[k][0] != K[k][j] * K[i][0]), None)
                assert j is not None
                witnesses.append([i, k, 0, j])
        assert len(witnesses) == 66
        scales = [lcm(*(x.denominator for x in row)) for row in K[:5]]
        integer_minor = [[int(x * scale) for x in row] for row, scale in zip(K[:5], scales)]
        assert all(Q(a, scale) == x for integers, scale, row in zip(integer_minor, scales, K[:5]) for a, x in zip(integers, row))
        det = bareiss(integer_minor)
        assert det != 0
        result = {"status": "PASS", "started_utc": started,
                  "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [12, 5], "period": 6,
                  "arithmetic": "Exact Fraction data and integer row-scaled fraction-free Bareiss determinant",
                  "solver": None, "solver_variables": 0, "solver_assertions": 0,
                  "certificate_sha256": expected, "trace_sha256": packet["source_sha256"],
                  "candidate_exact_kernel_and_marginals_match": True,
                  "runtime_sha256": RUNTIME, "model_sha256": MODEL,
                  "endpoint_parameter_one_and_physical_column_gap_zero": True,
                  "fixed_row_probabilities_positive_nonuniform": True,
                  "column_probabilities": list(map(str, c)),
                  "normalized_current_previous_candidate_lengths": [5, 5],
                  "unknown_root_coordinate_count": 8,
                  "pairwise_nonproportional_rows": 66, "row_minor_witnesses": witnesses,
                  "full_column_rank": 5, "nonzero_integer_minor_rows": [0, 1, 2, 3, 4],
                  "integer_minor_determinant": str(det), "integer_row_scales": list(map(str, scales)),
                  "checker_sha256": sha(Path(__file__)),
                  "scope": "Exact fixed-data/provenance, row and rank properties; interval root/current-phase separation and original realization audited separately. No stability or equality with older roots."}
        (folder / "AGENT4_EXACT_DATA_CHECK.json").write_text(json.dumps(result, indent=2) + "\n")
        all_cases.append({k: result[k] for k in ("status", "started_utc", "stopped_utc", "certificate_sha256", "pairwise_nonproportional_rows", "full_column_rank")})
    print(json.dumps(all_cases))


if __name__ == "__main__":
    main()
