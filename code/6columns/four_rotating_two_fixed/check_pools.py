#!/usr/bin/env python3
"""Independently replay exact finite-pool primal/Farkas certificates.

No solver or search response code is imported. This verifies ONLY the
sampled rows at each fixed direction, never all positive matrices.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import platform
import sys


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def response(block, z):
    d, entries = block[:2]
    assert d in (1, 2, 4) and len(entries) == d+1
    if len(block) == 3:
        assert block[2] == "rational"
        seed = list(map(Q, entries))
    else:
        seed = [Q(2)**e for e in entries]
    assert min(seed)>0
    value = [Q(0)]*5
    for i in range(d):
        row = [seed[(j-i)%d]*z[j] for j in range(4)]
        row.append(seed[-1]*(z[4]+z[5]))
        total = sum(row)
        for j in range(5):
            value[j] += row[j]/(d*total)
    assert sum(value) == 1
    return value


def check(path):
    started = utc()
    raw = path.read_bytes()
    records = [json.loads(line) for line in raw.decode().splitlines() if line.strip()]
    counts, block_counts = {}, []
    unsat_checked = primal_checked = rows_checked = 0
    for record in records:
        if record.get("event") != "query":
            continue
        qexp = record["q_exponents"]
        assert len(qexp) == 6 and qexp[4:] == [0, 0]
        q = [Q(2)**e for e in qexp]
        d = [q[(j+1)%4] for j in range(4)]+q[4:]
        e = [q[(j+2)%4] for j in range(4)]+q[4:]
        z = [a*a/b for a, b in zip(d, e)]
        alpha = sum(z[j]/q[j] for j in range(6))/6
        p = [z[j]/(6*alpha*q[j]) for j in range(6)]
        target = p[:4]+[p[4]+p[5]]
        assert target == [Q(v) for v in record["projected_target"]]
        result = record["solver"]
        status = result["status"]
        counts[status] = counts.get(status, 0)+1
        blocks = record["blocks"]
        block_counts.append(len(blocks))
        if status == "unsat":
            y = list(map(Q, result["separator"]))
            assert len(y) == 5 and sum(a*b for a, b in zip(y, target)) < 0
            for block in blocks:
                column = response(block, z)
                assert sum(a*b for a, b in zip(y, column)) >= 0
                rows_checked += block[0]
            unsat_checked += 1
        elif status == "sat":
            support = result["support"]
            weights = list(map(Q, result["weights"]))
            assert min(weights)>0 and sum(weights) == 1
            columns = [response(blocks[i], z) for i in support]
            assert all(sum(w*column[j] for w, column in zip(weights, columns)) == target[j]
                       for j in range(5))
            primal_checked += 1
    return {
        "started_utc": started, "stopped_utc": utc(), "trace": str(path),
        "trace_sha256": hashlib.sha256(raw).hexdigest(), "queries": len(block_counts),
        "statuses": counts, "exact_farkas_certificates_checked": unsat_checked,
        "exact_interpolation_candidates_checked": primal_checked,
        "minimum_pool_blocks": min(block_counts), "maximum_pool_blocks": max(block_counts),
        "expanded_rows_in_farkas_checks": rows_checked,
        "search_started_utc": records[0]["time_utc"],
        "search_stopped_utc": records[-1].get("time_utc"),
        "search_arithmetic": records[0]["arithmetic"],
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("traces", nargs="+", type=Path)
    ap.add_argument("--output", type=Path)
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    checks = []
    for path in args.traces:
        result = check(path)
        checks.append(result)
        print(json.dumps(result), flush=True)
    summary = {
        "columns": 6, "period": 4, "permutation": [3, 0, 1, 2, 4, 5],
        "column_marginals": "uniform 1/6", "python": platform.python_version(),
        "replay_arithmetic": "unbounded exact rational; no solver",
        "replay_solver_variables": 0, "replay_solver_assertions": 0,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "checks": checks, "verification": "PASS",
        "scope": "Fixed finite pools only; no global period/column-count conclusion",
    }
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(summary, indent=2)+"\n")


if __name__ == "__main__":
    main()
