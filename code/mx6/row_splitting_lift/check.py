#!/usr/bin/env python3
"""Exact positive row-splitting lifts of the frozen ORIGINAL24x6 cycle.

Creates mathematical witness JSON only when absent; later runs require exact
equality with that frozen data and independently replay eight original updates.
These are inherited cycles under row splitting, not new primitive examples.
"""
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
BASE_PATH = ROOT / "results/24x6/rotating_six_cycle/witness.json"


def utc():
    return datetime.now(timezone.utc).isoformat()


def update(matrix, r, c, v):
    u = [ri / sum(a * b for a, b in zip(row, v)) for row, ri in zip(matrix, r)]
    col = [cj / sum(row[j] * ui for row, ui in zip(matrix, u)) for j, cj in enumerate(c)]
    return [[ui * a * col[j] for j, a in enumerate(row)] for row, ui in zip(matrix, u)], col


def positive_state(matrix, v):
    return all(a > 0 for row in matrix for a in row) and all(a > 0 for a in v)


def main():
    started = utc()
    sizes = list(map(int, sys.argv[1:])) or [30, 42, 44, 48]
    base_raw = BASE_PATH.read_bytes()
    base = json.loads(base_raw)
    assert base["matrix_size"] == [24, 6] and base["period"] == 6
    base_hash = hashlib.sha256(base_raw).hexdigest()
    seeds = base["seed_exponents"]
    factors = list(map(Q, base["initial_column_factor"]))
    base_matrix = [[Q(2) ** seeds[block][(j - shift) % len(seeds[block])] * factors[j]
                    for j in range(6)] for block, shift in base["row_blocks"]]
    base_r, c, initial_v = [list(map(Q, base[key])) for key in ("r", "c", "initial_v")]
    assert len(base_matrix) == 24 and sum(base_r) == sum(c) == 1
    base_states = [(base_matrix, initial_v)]
    for _ in range(8):
        base_states.append(update(base_states[-1][0], base_r, c, base_states[-1][1]))
    assert base_states[1][0] == base_states[7][0]
    assert base_states[2][0] == base_states[8][0]
    assert len({tuple(tuple(row) for row in state[0]) for state in base_states[1:7]}) == 6

    for m in sizes:
        assert m >= 24
        shape_started = utc()
        row_map = list(range(24)) + [0] * (m - 24)
        count = Counter(row_map)
        matrix = [base_matrix[g][:] for g in row_map]
        r = [base_r[g] / count[g] for g in row_map]
        assert sum(r) == sum(c) == 1 and all(x > 0 for x in r + c)
        assert all(sum(r[i] for i, g in enumerate(row_map) if g == l) == base_r[l] for l in range(24))
        projective_rows = {tuple(a / row[0] for a in row) for row in matrix}
        assert len(projective_rows) == 24
        crossratio = max(max(row[j] / row[h] for row in matrix) /
                         min(row[j] / row[h] for row in matrix) for j in range(6) for h in range(6))
        assert crossratio == Q(2) ** 68
        witness = {
            "matrix_size": [m, 6], "period": 6,
            "classification": "positive row-splitting lift; not a primitive counterexample",
            "base_witness": "results/24x6/rotating_six_cycle/witness.json",
            "base_sha256": base_hash,
            "row_map": row_map, "fiber_counts": [count[l] for l in range(24)],
            "input_matrix": [[str(a) for a in row] for row in matrix],
            "r": list(map(str, r)), "c": list(map(str, c)), "initial_v": list(map(str, initial_v)),
            "formula": "M[i,j]=M24[g(i),j]; r[i]=r24[g(i)]/fiber_count[g(i)]; same c,v",
            "row_map_formula": "g(i)=i for i<24; g(i)=0 otherwise",
        }
        directory = ROOT / f"results/{m}x6/row_split_from_24"
        directory.mkdir(parents=True, exist_ok=True)
        target = directory / "witness.json"
        if target.exists():
            assert json.loads(target.read_text()) == witness, f"frozen data mismatch: {target}"
        else:
            target.write_text(json.dumps(witness, indent=2) + "\n")
        # Read the saved data back; replay the literal original-algorithm input.
        saved = json.loads(target.read_text())
        matrix = [list(map(Q, row)) for row in saved["input_matrix"]]
        r, c_saved, v = [list(map(Q, saved[key])) for key in ("r", "c", "initial_v")]
        assert c_saved == c and positive_state(matrix, v)
        phases = []
        for step in range(1, 9):
            matrix, v = update(matrix, r, c, v)
            assert positive_state(matrix, v)
            reference, base_v = base_states[step]
            assert v == base_v
            assert all(matrix[i][j] == r[i] / base_r[g] * reference[g][j]
                       for i, g in enumerate(row_map) for j in range(6))
            assert all(sum(matrix[i][j] for i in range(m)) == c[j] for j in range(6))
            phases.append(matrix)
        assert phases[0] == phases[6] and phases[1] == phases[7]
        assert len({tuple(tuple(row) for row in phase) for phase in phases[:6]}) == 6
        report = {
            "status": "PASS: exact six distinct matrix phases and eight original updates",
            "started_utc": shape_started, "stopped_utc": utc(), "matrix_size": [m, 6], "period": 6,
            "classification": witness["classification"], "arithmetic": "fractions.Fraction, unbounded integers",
            "python": sys.version.split()[0], "solver": None, "solver_variables": 0, "solver_assertions": 0,
            "interval_precision": "not used; exact algebraic lift and local Lean theorem",
            "positive_probability_marginals": True, "valid_original_start": True,
            "all_eight_states_positive": True, "auxiliary_matches_base": True,
            "matrix_lift_matches_base": True, "six_distinct_matrix_phases": True,
            "distinct_proportional_row_classes": len(projective_rows), "exact_max_crossratio": str(crossratio),
            "witness_sha256": hashlib.sha256(target.read_bytes()).hexdigest(), "base_sha256": base_hash,
        }
        (directory / "exact_check.json").write_text(json.dumps(report, indent=2) + "\n")
        with (directory / "VERIFICATION_EVENTS.md").open("a") as f:
            f.write(f"- {report['started_utc']} to {report['stopped_utc']}: PASS exact8 original updates, "
                    "six distinct phases, positive probability marginals, unchanged auxiliary start and exact row lift.\n")
        print(json.dumps({key: report[key] for key in ("matrix_size", "status", "started_utc", "stopped_utc", "witness_sha256")}))
    print(json.dumps({"family_started_utc": started, "family_stopped_utc": utc(), "sizes": sizes}))


if __name__ == "__main__":
    main()
