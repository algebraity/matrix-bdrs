#!/usr/bin/env python3
"""Exact fixed-model rank, distinct directions and optional contrast bounds.

This uses Agent4's integer Bareiss determinant, with no search or production
checker imports. Root existence and dynamical stability are separate.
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
    parser.add_argument("--certificate-sha", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    assert sha(args.certificate) == args.certificate_sha
    packet = json.loads(args.certificate.read_text())
    K = [list(map(Q, row)) for row in packet["kernel"]]
    r, c = map(lambda key: list(map(Q, packet[key])), ("row_marginals", "column_marginals"))
    m, n = packet["shape"]
    assert len(K) == len(r) == m and len(c) == n
    assert all(len(row) == n and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    rank = min(m, n)
    scales = [lcm(*(x.denominator for x in row[:rank])) for row in K[:rank]]
    integers = [[int(x * scale) for x in row[:rank]] for row, scale in zip(K[:rank], scales)]
    det = helper.bareiss(integers)
    assert det != 0
    witnesses = []
    for i in range(m):
        for k in range(i):
            j = next((j for j in range(1, n) if K[i][j] * K[k][0] != K[k][j] * K[i][0]), None)
            assert j is not None
            witnesses.append([i, k, 0, j])
    maximum, attainer, count = Q(1), None, 0
    for i in range(m):
        for k in range(i):
            for j in range(n):
                for h in range(j):
                    ratio = K[i][j] * K[k][h] / (K[i][h] * K[k][j])
                    for value, pair in ((ratio, [i, k, j, h]), (1 / ratio, [i, k, h, j])):
                        count += 1
                        if value > maximum:
                            maximum, attainer = value, pair
    exponent = max(0, maximum.numerator.bit_length() - maximum.denominator.bit_length())
    while maximum >= 2**exponent:
        exponent += 1
    assert maximum < 2**exponent
    result = {"status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [m, n], "period": packet["period"],
        "certificate_sha256": sha(args.certificate), "checker_sha256": sha(Path(__file__)),
        "bareiss_helper_sha256": sha(HELPER), "full_matrix_rank": rank,
        "pairwise_nonproportional_rows": len(witnesses), "row_minor_witnesses": witnesses,
        "column_marginals": list(map(str, c)), "positive_probability_marginals": True,
        "integer_minor_row_scales": list(map(str, scales)), "integer_minor_determinant": str(det),
        "crossratio_values_checked": count, "exact_maximum_crossratio": str(maximum),
        "maximum_crossratio_attainer": attainer, "strict_crossratio_power2_upper": exponent,
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Exact Fraction cross products and integer row-scaled Bareiss determinant",
        "scope": "Fixed matrix properties, preserved by positive column recentering; root existence, old-root identity and stability separate"}
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({key: result[key] for key in ("status", "started_utc", "stopped_utc", "shape",
          "full_matrix_rank", "pairwise_nonproportional_rows", "strict_crossratio_power2_upper")}))


if __name__ == "__main__":
    main()
