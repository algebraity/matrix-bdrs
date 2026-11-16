#!/usr/bin/env python3
"""Exact compressed uniform-row counts for compact real-root models.

No expanded huge matrix or unknown real trajectory is evaluated. The
universal original-update identity is proved in the accompanying text.
Old optimized integer packets are read only and hash-guarded.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from math import gcd, lcm
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/mxn/compact_uniform_replication"
SOURCES = {
    "8x6": "a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9",
    "9x6": "9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba",
    "12x5": "00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e",
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    proof = ROOT / "proofs/mxn/compact_uniform_replication/PROOF.md"
    old = ROOT / "results/mx6/explicit_uniform_replication/witness.json"
    assert sha(old) == "00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b"
    records = []
    for shape, expected in SOURCES.items():
        folder = ROOT / "results" / shape / "compact_state_six_cycle"
        path, rounding_path = folder / "shooting_packet.json", folder / "AGENT4_ROUNDING512_PACKET.json"
        assert sha(path) == expected
        data, rounding = json.loads(path.read_text()), json.loads(rounding_path.read_text())
        m, n = data["shape"]
        assert data["period"] == 6
        r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
        K = [list(map(Q, row)) for row in data["kernel"]]
        assert len(r) == len(K) == m and min(r) > 0 and sum(r) == 1
        assert c == [Q(1, n)] * n and all(len(row) == n and min(row) > 0 for row in K)
        N = lcm(*(value.denominator for value in r))
        counts = [int(N * value) for value in r]
        assert min(counts) > 0 and sum(counts) == N
        assert all(Q(a, N) == value for a, value in zip(counts, r))
        assert rounding["row_probability_denominator"] == N
        assert rounding["row_probability_numerators"] == counts
        assert rounding["shooting_packet_sha256"] == expected
        assert str(N) in proof.read_text()
        records.append({
            "source_shape": [m, n], "expanded_shape": [str(N), n], "period": 6,
            "shooting_packet_sha256": expected,
            "state_packet_sha256": data["source_state_certificate_sha256"],
            "independent_rounding_packet_sha256": sha(rounding_path),
            "expanded_row_count": str(N), "decimal_digits": len(str(N)),
            "N_mod_column_count": N % n, "N_mod_six": N % 6,
            "gcd_N_column_count": gcd(N, n), "row_multiplicities": list(map(str, counts)),
            "uniform_row_mass": str(Q(1, N)), "uniform_column_mass": str(Q(1, n)),
            "physical_kernel_representatives": data["kernel"],
            "source_row_marginals": data["row_marginals"],
            "actual_representative_formula": "M_ij=K_ij*x^0_j, with the proved source real shooting root",
            "actual_start_formula": "v^-1_j=x^0_j/x^5_j, copied without change",
            "time_zero_expansion": "repeat actual representative row i exactly k_i times",
            "updated_matrix_expansion": "X'^t_(i,a),j=X^t_ij/k_i for every t>=1",
            "actual_input_entries_claimed_integer": False,
            "actual_start_claimed_rational": False,
        })
    packet = {"schema": "compact-real-root-uniform-replication-v1", "sources": records,
        "scope": "Exact uniform row/column counts and compressed real-root input definitions; original update/least-period conclusions use the complete analytic row-copy proof and proved source roots"}
    OUT.mkdir(parents=True, exist_ok=True)
    witness = OUT / "witness.json"
    if args.write:
        assert not witness.exists()
        witness.write_text(json.dumps(packet, indent=2) + "\n")
    else:
        assert json.loads(witness.read_text()) == packet
    assert sha(old) == "00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b"
    result = {"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "period": 6,
        "source_shapes": [record["source_shape"] for record in records],
        "expanded_shapes": [record["expanded_shape"] for record in records],
        "all_counts_positive_and_exact": True, "all_totals_equal_N": True,
        "both_marginals_uniform": True, "checker_sha256": sha(Path(__file__)),
        "witness_sha256": sha(witness), "proof_sha256": sha(proof),
        "old_integer_uniform_packet_unchanged": sha(old),
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Unbounded exact Fraction/LCM/integer counts; no matrix expansion or real-root trajectory",
        "scope": "Compressed finite data audit; underlying source root and universal original-row-update proof are separate; no integer actual input or rational-start claim"}
    (OUT / "exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
