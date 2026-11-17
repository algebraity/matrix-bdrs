"""One exact constructive QF_LRA request; emission performs zero solver checks.

The immutable mathematical packet specifies a sufficient tropical family.
A solver answer here is not an algorithm counterexample or convergence proof.
"""
import argparse
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import time

import z3

ROOT = Path(__file__).resolve().parents[3]
MATH_MANIFEST = ROOT / "results/3x3/biased_tropical_six_witness/SOURCE_MANIFEST.json"
MATH_PIN = "38e7bbe16b34a27af5c8a3006659cc7d422e69dd19f5257a740aeb3f41ee2e09"


def utc():
    return datetime.now(timezone.utc).isoformat()


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def check_packet():
    assert digest(MATH_MANIFEST) == MATH_PIN
    packet = json.loads(MATH_MANIFEST.read_text())
    for name, pin in packet["files"].items():
        assert digest(ROOT / name) == pin, name
    return packet


def build(timeout_ms):
    zero = z3.RealVal(0)
    a = [[z3.Real(f"a_{i}_{j}") if j < 2 else zero for j in range(3)] for i in range(3)]
    rho = [z3.Real(f"rho_{i}") for i in range(3)]
    gamma = [z3.Real(f"gamma_{j}") for j in range(3)]
    q = [[z3.Real(f"q_{t}_{j}") if t != 1 and j < 2 else zero
          for j in range(3)] for t in range(6)]
    m = [[z3.Real(f"m_{t}_{i}") for i in range(3)] for t in range(6)]
    d = [[z3.Real(f"d_{t}_{j}") for j in range(3)] for t in range(6)]
    H = [[[z3.Bool(f"H_{t}_{i}_{h}") for h in range(3)] for i in range(3)] for t in range(6)]
    O = [[[z3.Bool(f"O_{t}_{j}_{i}") for i in range(3)] for j in range(3)] for t in range(6)]
    z = [[2*q[t][j]-q[(t-1) % 6][j] for j in range(3)] for t in range(6)]
    real_vars = ([a[i][j] for i in range(3) for j in range(2)] + rho + gamma
                 + [q[t][j] for t in range(6) if t != 1 for j in range(2)]
                 + [m[t][i] for t in range(6) for i in range(3)]
                 + [d[t][j] for t in range(6) for j in range(3)])
    bool_vars = [item for array in (H, O) for rows in array for row in rows for item in row]
    assert len(real_vars) == 58 and len(bool_vars) == 108
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=timeout_ms)
    labels = []

    def add(group, formula):
        labels.append(group)
        solver.add(formula)

    for value in rho + gamma:
        add("normalization", value <= 0)
    add("normalization", z3.Or([value == 0 for value in rho]))
    add("normalization", z3.Or([value == 0 for value in gamma]))
    for t in range(6):
        for i in range(3):
            add("branch_group", z3.Or(H[t][i]))
            for h in range(3):
                winner = a[i][h] + z[t][h]
                conditions = [m[t][i] == winner]
                conditions += [winner >= a[i][k] + z[t][k] + 1
                               for k in range(3) if k != h]
                add("branch_implication", z3.Implies(H[t][i][h], z3.And(conditions)))
        for j in range(3):
            add("branch_group", z3.Or(O[t][j]))
            for i in range(3):
                winner = m[t][i] - a[i][j] - rho[i]
                conditions = [d[t][j] == gamma[j] + winner]
                conditions += [winner + 1 <= m[t][k] - a[k][j] - rho[k]
                               for k in range(3) if k != i]
                add("branch_implication", z3.Implies(O[t][j][i], z3.And(conditions)))
        for j in range(2):
            add("recurrence", q[(t+1) % 6][j] == d[t][j] - d[t][2])
    for s in range(6):
        for t in range(s+1, 6):
            add("separation", z3.Or([q[s][j]-q[t][j] >= 1 for j in range(2)]
                                    + [q[t][j]-q[s][j] >= 1 for j in range(2)]))
    leading = z3.Sum([a[i][i] for i in range(3)])
    for perm in permutations(range(3)):
        if perm != (0, 1, 2):
            add("rank", leading >= z3.Sum([a[i][perm[i]] for i in range(3)]) + 1)
    for t in (0, 1):
        add("flat", z3.Or([
            z3.And([z3.Or([z3.And(O[t][j][i], H[t][i][h]) for i in range(3)])
                    for j in range(3)]) for h in range(3)]))
    expected = {"normalization": 8, "branch_group": 36, "branch_implication": 108,
                "recurrence": 12, "separation": 15, "rank": 5, "flat": 2}
    assert dict(Counter(labels)) == expected
    assert len(solver.assertions()) == 186
    text = f"(set-logic QF_LRA)\n(set-option :timeout {timeout_ms})\n" + solver.to_smt2()
    return solver, text.encode(), dict(a=a, rho=rho, gamma=gamma, q=q, m=m, d=d, H=H, O=O), expected


def rational_value(model, expression):
    value = model.eval(expression, model_completion=True)
    assert z3.is_rational_value(value), str(value)
    result = Fraction(value.numerator_as_long(), value.denominator_as_long())
    return str(result)


def model_payload(model, arrays):
    def walk(value):
        if isinstance(value, list):
            return [walk(item) for item in value]
        result = model.eval(value, model_completion=True)
        if value.sort().kind() == z3.Z3_BOOL_SORT:
            assert z3.is_true(result) or z3.is_false(result)
            return z3.is_true(result)
        return rational_value(model, value)
    return {"schema_version": 1, **{key: walk(value) for key, value in arrays.items()},
            "scope": "Unverified exact tropical SAT model; independently replay all physical clauses before use."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-dir", type=Path, required=True)
    parser.add_argument("--timeout-ms", type=int, default=3600000)
    parser.add_argument("--solve", action="store_true")
    parser.add_argument("--expected-input-sha256")
    parser.add_argument("--query-manifest", type=Path)
    parser.add_argument("--query-manifest-sha256")
    args = parser.parse_args()
    assert args.timeout_ms > 0
    out = args.output_dir.resolve()
    assert out.is_relative_to((ROOT / ".work").resolve()), "Raw traces belong under ignored .work"
    packet = check_packet()
    solver, input_bytes, arrays, groups = build(args.timeout_ms)
    input_pin = sha256(input_bytes).hexdigest()
    input_path = out / "initial.smt2"
    emit_path = out / "emit.json"
    metadata = {"schema_version": 1, "recorded_utc": utc(), "logic": "QF_LRA",
                "real_variables": 58, "boolean_selectors": 108, "assertions": 186,
                "assertion_groups": groups, "timeout_ms": args.timeout_ms,
                "solver": "Z3", "solver_version": z3.get_version_string(),
                "query_sha256": input_pin, "builder_sha256": digest(Path(__file__)),
                "mathematical_manifest_sha256": MATH_PIN,
                "mathematical_source_hashes": packet["files"], "solver_checks": 0,
                "scope": "One constructive separated strict period-six tropical sufficient family; not universal convergence or an actual positive-matrix counterexample."}
    if not args.solve:
        assert not out.exists(), "Preserve prior emission/runtime artifacts"
        out.mkdir(parents=True)
        input_path.write_bytes(input_bytes)
        emit_path.write_text(json.dumps(metadata, indent=2) + "\n")
        print(json.dumps({"stage": "EMITTED; zero solver checks", **metadata}), flush=True)
        return
    assert args.expected_input_sha256 and args.query_manifest and args.query_manifest_sha256
    assert input_pin == args.expected_input_sha256 == digest(input_path)
    frozen = json.loads(args.query_manifest.read_text())
    assert digest(args.query_manifest) == args.query_manifest_sha256
    for name, pin in frozen["files"].items():
        assert digest(ROOT / name) == pin, name
    emitted = json.loads(emit_path.read_text())
    for key in ("logic", "real_variables", "boolean_selectors", "assertions",
                "assertion_groups", "timeout_ms", "solver_version", "query_sha256",
                "builder_sha256", "mathematical_manifest_sha256", "mathematical_source_hashes"):
        assert emitted[key] == metadata[key], key
    assert not (out / "result.json").exists() and not (out / "witness.json").exists()
    started = utc()
    runtime = {"status": "LIVE; one owned solver check", "started_utc": started,
               "solver_checks": 1, "query_sha256": input_pin,
               "timeout_ms": args.timeout_ms, "solver_version": z3.get_version_string()}
    with (out / "runtime.json").open("x") as stream:
        stream.write(json.dumps(runtime, indent=2) + "\n")
    print(json.dumps(runtime), flush=True)
    begin = time.monotonic()
    result = solver.check()
    elapsed = time.monotonic() - begin
    verdict = str(result)
    report = {"verdict": verdict, "started_utc": started, "stopped_utc": utc(),
              "elapsed_seconds_diagnostic_only": elapsed, "solver_checks": 1,
              "solver": "Z3", "solver_version": z3.get_version_string(),
              "query_sha256": input_pin, "query_manifest_sha256": args.query_manifest_sha256,
              "real_variables": 58, "boolean_selectors": 108, "assertions": 186,
              "reason_unknown": solver.reason_unknown() if result == z3.unknown else None,
              "statistics_diagnostic_only": str(solver.statistics()),
              "scope": metadata["scope"],
              "proof_status": "No UNSAT proof emitted or checked; an UNSAT verdict is unverified and limited to this sufficient family."}
    if result == z3.sat:
        witness = model_payload(solver.model(), arrays)
        witness["query_sha256"] = input_pin
        witness["solver_version"] = z3.get_version_string()
        (out / "witness.json").write_text(json.dumps(witness, indent=2) + "\n")
        report["witness"] = str(out / "witness.json")
        report["proof_status"] = "Exact rational SAT model exported; independent replay and finite-L/original certification still required."
    (out / "result.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report), flush=True)


if __name__ == "__main__":
    main()
