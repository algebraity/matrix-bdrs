"""Emit or check one authenticated complete signed terminal-entry cover."""

import argparse
import json
from pathlib import Path
import time

from certificate import InvalidRecipe
from entry_certificate import METHOD, EntryRecipe, check_entry_cover
from run_candidate import (ROOT, digest, reject_noninteger_number, unique_object,
                           utc, verify_packet, work_directory)
from run_signed_candidate import target_payload as signed_target_payload
from signed_graph import GRAPH_VERSION

MATH_MANIFEST = ROOT / "results/general/finite_iterate_convergence_certificate/SIGNED_ENTRY_MATH_SOURCE_MANIFEST.json"
MATH_PIN = "4c9efe3b19ddbba481234554227a5b92e17c64837bfc5519181716fc1bbf2252"


def target_payload(steps, bits, delta_exponent, max_depth):
    # Reuse source-data construction only. The old return length is discarded.
    source = signed_target_payload(1, bits, delta_exponent, max_depth)
    payload = {key: value for key, value in source.items()
               if key not in {"iterate_length", "contraction"}}
    payload.update(method=METHOD, max_entry_steps=steps,
                   terminal_interval=["10000/10001", "10001/10000"],
                   local_delta_cap="1/32768")
    return payload


def verify_entry_sources(path, pin):
    packet = verify_packet(path, pin)
    prefix = "code/general/finite_iterate_convergence_certificate/"
    required = {prefix + name for name in (
        "dyadic.py", "interval_graph.py", "certificate.py", "run_candidate.py",
        "signed_graph.py", "signed_certificate.py", "run_signed_candidate.py",
        "entry_certificate.py", "run_entry_candidate.py")}
    required.add(str(MATH_MANIFEST.relative_to(ROOT)))
    if not required <= set(packet["files"]):
        raise InvalidRecipe("entry implementation manifest omits code/math dependencies")
    if packet["files"][str(MATH_MANIFEST.relative_to(ROOT))] != MATH_PIN:
        raise InvalidRecipe("entry implementation pins different mathematical sources")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    emit = sub.add_parser("emit")
    emit.add_argument("--output-dir", type=Path, required=True)
    emit.add_argument("--max-entry-steps", type=int, default=128)
    emit.add_argument("--precision-bits", type=int, default=128)
    emit.add_argument("--delta-exponent", type=int, default=24)
    emit.add_argument("--max-depth", type=int, default=48)
    run = sub.add_parser("check")
    run.add_argument("--spec", type=Path, required=True)
    run.add_argument("--expected-spec-sha256", required=True)
    run.add_argument("--source-manifest", type=Path, required=True)
    run.add_argument("--expected-source-manifest-sha256", required=True)
    run.add_argument("--output-dir", type=Path, required=True)
    run.add_argument("--node-budget", type=int, default=100000)
    run.add_argument("--time-budget-seconds", type=int, default=600)
    args = parser.parse_args()
    verify_packet(MATH_MANIFEST, MATH_PIN)
    out = work_directory(args.output_dir)
    if args.command == "emit":
        payload = target_payload(args.max_entry_steps, args.precision_bits,
                                 args.delta_exponent, args.max_depth)
        EntryRecipe.from_payload(payload)
        if out.exists():
            raise InvalidRecipe("preserve existing candidate artifacts")
        out.mkdir(parents=True)
        spec = out / "spec.json"
        spec.write_text(json.dumps(payload, indent=2) + "\n")
        meta = {"stage": "EMITTED ONLY; zero cell/state evaluations", "recorded_utc": utc(),
                "spec_sha256": digest(spec), "mathematical_manifest_sha256": MATH_PIN,
                "max_entry_steps": args.max_entry_steps, "delta": payload["delta"],
                "builder_sha256": digest(Path(__file__)), "actual_global_certificate": False}
        (out / "emit.json").write_text(json.dumps(meta, indent=2) + "\n")
        print(json.dumps(meta), flush=True)
        return 0

    verify_entry_sources(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input recipe hash mismatch")
    payload = json.loads(args.spec.read_bytes(), parse_float=reject_noninteger_number,
                         parse_constant=reject_noninteger_number, object_pairs_hook=unique_object)
    recipe = EntryRecipe.from_payload(payload)
    if args.node_budget < 1 or args.time_budget_seconds < 1:
        raise InvalidRecipe("operational budgets must be positive")
    out.mkdir(parents=True, exist_ok=True)
    if (out / "result.json").exists():
        raise InvalidRecipe("preserve existing terminal result")
    started = utc()
    initial = {"status": "LIVE", "started_utc": started, "shape": [3, 3],
               "method": METHOD, "expression_graph": GRAPH_VERSION,
               "spec_sha256": args.expected_spec_sha256,
               "source_manifest_sha256": args.expected_source_manifest_sha256,
               "delta": str(recipe.source.delta), "max_entry_steps": recipe.max_entry_steps,
               "precision_bits": recipe.source.bits, "maximum_depth": recipe.source.max_depth,
               "node_budget": args.node_budget, "time_budget_seconds": args.time_budget_seconds}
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

    result = check_entry_cover(recipe, args.node_budget, args.time_budget_seconds, progress)
    verify_packet(MATH_MANIFEST, MATH_PIN)
    verify_entry_sources(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input changed during execution")
    result.update({**initial, **result, "stopped_utc": utc(),
                   "mathematical_manifest_sha256": MATH_PIN,
                   "all_source_and_input_pins_held_after_execution": True,
                   "solver_invoked": False, "independent_replay_completed": False,
                   "complete_physical_Lean_client": False,
                   "scope": "Exact entire signed finite-entry cover into proved SAME-parameter basin. Independent replay and physical Lean client are separate. INCONCLUSIVE has no nonconvergence implication."})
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
                          "reason": str(error), "actual_global_certificate": False}), flush=True)
        exit_code = 1
    raise SystemExit(exit_code)
