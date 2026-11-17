"""Emit a target recipe or check one frozen exact adaptive-cover candidate."""

import argparse
from datetime import datetime, timezone
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import time

from certificate import (COORDINATE_ORDER, COVER_METHOD, METHOD, InvalidRecipe,
                         Recipe, check_cover)
from interval_graph import GRAPH_VERSION

ROOT = Path(__file__).resolve().parents[3]
MATH_MANIFEST = ROOT / "results/general/finite_iterate_convergence_certificate/MATH_SOURCE_MANIFEST.json"
MATH_PIN = "270cb082072d4b66cb90cc75d2bb32187080cc3e0c738b7e7f87deda3226fd01"


def utc():
    return datetime.now(timezone.utc).isoformat()


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def verify_packet(path, expected):
    if digest(path) != expected:
        raise InvalidRecipe("source manifest hash mismatch")
    packet = json.loads(path.read_text())
    for name, expected_hash in packet["files"].items():
        target = (ROOT / name).resolve()
        if not target.is_relative_to(ROOT) or digest(target) != expected_hash:
            raise InvalidRecipe(f"source pin mismatch: {name}")
    return packet


def verify_implementation_packet(path, expected):
    packet = verify_packet(path, expected)
    required = {"code/general/finite_iterate_convergence_certificate/" + name
                for name in ("dyadic.py", "interval_graph.py", "certificate.py", "run_candidate.py")}
    required.add("results/general/finite_iterate_convergence_certificate/MATH_SOURCE_MANIFEST.json")
    if not required <= set(packet["files"]):
        raise InvalidRecipe("implementation manifest omits required code/math inputs")


def work_directory(path):
    result = path.resolve()
    if not result.is_relative_to((ROOT / ".work").resolve()):
        raise InvalidRecipe("raw candidate artifacts belong under .work")
    return result


def reject_noninteger_number(value):
    raise InvalidRecipe(f"noninteger JSON number is forbidden: {value}")


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise InvalidRecipe(f"duplicate JSON key: {key}")
        result[key] = value
    return result


def load_recipe(path):
    payload = json.loads(path.read_bytes(), parse_float=reject_noninteger_number,
                         parse_constant=reject_noninteger_number,
                         object_pairs_hook=unique_object)
    return payload, Recipe.from_payload(payload)


def target_payload(steps, bits, delta_exponent, max_depth):
    if type(delta_exponent) is not int or delta_exponent < 1:
        raise InvalidRecipe("delta exponent must be a positive integer")
    delta = Fraction(1, 1 << delta_exponent)
    base = [[Fraction(1), Fraction(11, 2), Fraction(10)],
            [Fraction(11, 2), Fraction(11, 2), Fraction(11, 2)],
            [Fraction(10), Fraction(11, 2), Fraction(1)]]
    kernel = [[[str(value), str(value + delta if i == j else value)]
               for j, value in enumerate(row)] for i, row in enumerate(base)]
    return {"schema_version": 1, "method": METHOD, "expression_graph": GRAPH_VERSION,
            "cover_method": COVER_METHOD, "coordinate_order": COORDINATE_ORDER,
            "shape": [3, 3], "anchor": 2, "precision_bits": bits,
            "iterate_length": steps, "max_depth": max_depth, "contraction": "1/2",
            "kernel_bounds": kernel, "row_weight_bounds": [["1", "1"] for _ in range(3)],
            "column_weight_bounds": [["1", "1"] for _ in range(3)],
            "profile_bounds": [["1/10", "10"], ["2/11", "20/11"], ["1", "1"]]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    emit = sub.add_parser("emit")
    emit.add_argument("--output-dir", type=Path, required=True)
    emit.add_argument("--iterate-length", type=int, required=True)
    emit.add_argument("--precision-bits", type=int, default=128)
    emit.add_argument("--delta-exponent", type=int, default=32)
    emit.add_argument("--max-depth", type=int, default=56)
    run = sub.add_parser("check")
    run.add_argument("--spec", type=Path, required=True)
    run.add_argument("--expected-spec-sha256", required=True)
    run.add_argument("--source-manifest", type=Path, required=True)
    run.add_argument("--expected-source-manifest-sha256", required=True)
    run.add_argument("--output-dir", type=Path, required=True)
    run.add_argument("--node-budget", type=int, default=50000)
    run.add_argument("--time-budget-seconds", type=int, default=1800)
    args = parser.parse_args()
    verify_packet(MATH_MANIFEST, MATH_PIN)
    out = work_directory(args.output_dir)

    if args.command == "emit":
        payload = target_payload(args.iterate_length, args.precision_bits,
                                 args.delta_exponent, args.max_depth)
        Recipe.from_payload(payload)  # Exact source/ratio validation; zero interval evaluations.
        if out.exists():
            raise InvalidRecipe("preserve existing candidate artifacts")
        out.mkdir(parents=True)
        spec = out / "spec.json"
        spec.write_text(json.dumps(payload, indent=2) + "\n")
        meta = {"stage": "EMITTED ONLY; zero cell evaluations", "recorded_utc": utc(),
                "spec_sha256": digest(spec), "mathematical_manifest_sha256": MATH_PIN,
                "delta": str(Fraction(1, 1 << args.delta_exponent)),
                "builder_sha256": digest(Path(__file__)), "actual_certificate": False}
        (out / "emit.json").write_text(json.dumps(meta, indent=2) + "\n")
        print(json.dumps(meta), flush=True)
        return 0

    verify_implementation_packet(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input recipe hash mismatch")
    _, recipe = load_recipe(args.spec)
    if args.node_budget < 1 or args.time_budget_seconds < 1:
        raise InvalidRecipe("operational budgets must be positive integers")
    out.mkdir(parents=True, exist_ok=True)
    if (out / "result.json").exists():
        raise InvalidRecipe("preserve existing terminal result")
    started = utc()
    initial = {"status": "LIVE", "started_utc": started,
               "spec_sha256": args.expected_spec_sha256,
               "source_manifest_sha256": args.expected_source_manifest_sha256,
               "iterate_length": recipe.iterate_length, "precision_bits": recipe.bits,
               "maximum_depth": recipe.max_depth, "node_budget": args.node_budget,
               "time_budget_seconds": args.time_budget_seconds}
    with (out / "runtime.json").open("x") as stream:
        stream.write(json.dumps(initial, indent=2) + "\n")
    print(json.dumps(initial), flush=True)
    last_progress = time.monotonic()

    def progress(value):
        nonlocal last_progress
        current = time.monotonic()
        if current - last_progress >= 30:
            value = {"stage": "PROGRESS; no global conclusion", **value}
            (out / "progress.json").write_text(json.dumps(value, indent=2) + "\n")
            print(json.dumps(value), flush=True)
            last_progress = current

    result = check_cover(recipe, args.node_budget, args.time_budget_seconds, progress)
    # A changed source/spec invalidates promotion even if the in-memory computation finished.
    verify_packet(MATH_MANIFEST, MATH_PIN)
    verify_implementation_packet(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input changed during execution")
    result.update({"started_utc": started, "stopped_utc": utc(),
                   "spec_sha256": args.expected_spec_sha256,
                   "source_manifest_sha256": args.expected_source_manifest_sha256,
                   "mathematical_manifest_sha256": MATH_PIN, "shape": [recipe.m, recipe.n],
                   "anchor": recipe.anchor, "iterate_length": recipe.iterate_length,
                   "precision_bits": recipe.bits, "maximum_depth": recipe.max_depth,
                   "node_budget": args.node_budget, "time_budget_seconds": args.time_budget_seconds,
                   "all_source_and_input_pins_held_after_execution": True,
                   "solver_invoked": False,
                   "independent_replay_completed": False,
                   "scope": "Exact adaptive interval cover only; independent replay and physical Lean client are separate required gates. INCONCLUSIVE does not imply nonconvergence.",
                   "complete_physical_Lean_client": False})
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
    (out / "runtime.json").write_text(json.dumps({**initial, "status": "TERMINAL",
                                                "verdict": result["status"],
                                                "stopped_utc": result["stopped_utc"]}, indent=2) + "\n")
    print(json.dumps(result), flush=True)
    return 0 if result["status"] == "PASS" else 2


if __name__ == "__main__":
    try:
        exit_code = main()
    except InvalidRecipe as error:
        print(json.dumps({"status": "INVALID", "recorded_utc": utc(),
                          "reason": str(error), "actual_certificate": False}), flush=True)
        exit_code = 1
    raise SystemExit(exit_code)
