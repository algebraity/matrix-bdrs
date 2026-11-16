#!/usr/bin/env python3
"""Exact compressed uniform-row replication of the optimized24 six-cycle.

The row count is enormous, so represent identical input rows by their
positive integer multiplicities. Every column sum below includes those
multiplicities, giving the exact original update on the expanded matrix.
No expanded matrix, solver or floating-point value is used.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from math import lcm
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT/"results/24x6/reduced_crossratio_six_cycle/witness.json"
SOURCE_SHA = "9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211"
DEST = ROOT/"results/mx6/explicit_uniform_replication"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def rotate(vector, k):
    return [vector[(j-k)%6] for j in range(6)]


def dot(left, right):
    return sum((a*b for a, b in zip(left, right)), Q(0))


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return [encode(v) for v in value]
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    started = utc()
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA
    data = json.loads(raw)
    seeds = [[Q(2)**e for e in seed] for seed in data["seed_exponents"]]
    masses = list(map(Q, data["w"]))
    labels = [(h, i) for h, seed in enumerate(seeds) for i in range(len(seed))]
    K = [[seeds[h][(j-i)%len(seeds[h])] for j in range(6)] for h, i in labels]
    r = [masses[h]/len(seeds[h]) for h, i in labels]
    assert len(K) == 24 and min(r)>0 and sum(r) == 1
    N = lcm(*(value.denominator for value in r))
    copies = [N*value for value in r]
    assert all(value.denominator == 1 and value > 0 for value in copies)
    copies = [int(value) for value in copies]
    assert sum(copies) == N and N%6 != 0
    q, z = [Q(v) for v in data["q"]], [Q(v) for v in data["z"]]
    alpha = Q(data["alpha"])
    d, e = rotate(q, -1), rotate(q, -2)
    start = [a/b for a, b in zip(d, e)]
    assert start == list(map(Q, data["initial_v"]))
    assert z == [a*a/b for a, b in zip(d, e)]
    M = [[K[i][j]*d[j] for j in range(6)] for i in range(24)]
    assert all(v.denominator == 1 and v > 0 for row in M for v in row)
    assert all(any(M[i][j]*M[h][0] != M[h][j]*M[i][0] for j in range(1, 6))
               for i in range(24) for h in range(i))
    c = [Q(1, 6)]*6
    old_phases = []
    for k in range(6):
        zk, qk = rotate(z, k), rotate(q, k)
        denominator = [dot(row, zk) for row in K]
        Y = [[alpha*r[i]*K[i][j]*qk[j]/denominator[i] for j in range(6)]
             for i in range(24)]
        assert all(sum(row[j] for row in Y) == c[j] for j in range(6))
        old_phases.append(Y)
    assert all(old_phases[k] != old_phases[h] for k in range(6) for h in range(k))
    # Each X row is ONE actual expanded row; copies multiplies column sums.
    X, v = M, start
    phases = []
    for k in range(8):
        u = [Q(1, N)/dot(row, v) for row in X]
        v = [c[j]/sum(copies[i]*X[i][j]*u[i] for i in range(24)) for j in range(6)]
        X = [[u[i]*X[i][j]*v[j] for j in range(6)] for i in range(24)]
        assert all(copies[i]*X[i][j] == old_phases[k%6][i][j]
                   for i in range(24) for j in range(6))
        assert v == [alpha**(k+1)*a/b for a, b in zip(rotate(q, k), rotate(q, k-1))]
        if k < 6:
            phases.append(X)
        elif k == 6:
            assert X == phases[0]
    assert all(phases[k] != phases[h] for k in range(6) for h in range(k))
    maximum = max(M[i][j]*M[h][b]/(M[i][b]*M[h][j])
                  for i in range(24) for h in range(24) for j in range(6) for b in range(6))
    assert maximum == 2**64
    witness = encode({
        "matrix_size": [N, 6], "period": 6, "row_count_mod6": N%6,
        "source_sha256": SOURCE_SHA, "source": str(SOURCE.relative_to(ROOT)),
        "uniform_row_marginal": Q(1, N), "column_marginals": c,
        "input_group_rows": [[int(v) for v in row] for row in M],
        "input_group_multiplicities": copies,
        "compressed_input_definition": "For each group i, repeat input_group_rows[i] exactly input_group_multiplicities[i] times.",
        "initial_v": start, "q": q, "alpha": alpha,
        "distinct_input_row_directions": 24, "largest_crossratio": 2**64,
        "row_count_formula": "lcm of the denominators of all24 source row marginals",
        "expanded_matrix_materialized": False,
    })
    summary = {
        "started_utc": started, "stopped_utc": utc(), "period": 6,
        "row_count": str(N), "row_count_decimal_digits": len(str(N)),
        "row_count_mod6": N%6, "original_steps_checked": 8,
        "all_six_distinct_actual_matrix_phases": "PASS",
        "expanded_uniform_marginals": "PASS", "positive_integer_input": "PASS",
        "same_rational_original_start": "PASS", "largest_crossratio_exponent": 64,
        "solver": "none; exact compressed original updates", "solver_variables": 0,
        "solver_assertions": 0, "arithmetic": "unbounded rational/integer",
        "interval_precision": "not used", "python": platform.python_version(),
        "source_sha256": SOURCE_SHA,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Exact compressed original-algorithm checks; specialized Lean binding pending",
    }
    if args.write:
        DEST.mkdir(parents=True, exist_ok=True)
        (DEST/"witness.json").write_text(json.dumps(witness, indent=2)+"\n")
        (DEST/"exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
    elif (DEST/"witness.json").exists():
        assert json.loads((DEST/"witness.json").read_text()) == witness
    print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
