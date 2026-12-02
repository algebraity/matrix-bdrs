"""Emit or check one source-frozen signed-chart all-history candidate."""

import argparse
from fractions import Fraction
import json
from pathlib import Path
import time

from certificate import InvalidRecipe
from run_candidate import (ROOT, digest, reject_noninteger_number, unique_object,
                           utc, verify_packet, work_directory)
from signed_certificate import (CHART, COORDINATE_ORDER, COVER_METHOD, METHOD,
                                TARGETS, SignedRecipe, check_signed_cover)
from signed_graph import GRAPH_VERSION

MATH_MANIFEST = ROOT / "results/general/finite_iterate_convergence_certificate/SIGNED_CENTERED_MATH_SOURCE_MANIFEST.json"
MATH_PIN = "05cc76af9eeafdf1c28391e807476d0dea1f9e1067becf6a58e670934867fc35"


def target_payload(steps, bits, delta_exponent, max_depth):
    if type(delta_exponent) is not int or delta_exponent < 1:
        raise InvalidRecipe("positive delta exponent required")
    delta = Fraction(1, 1 << delta_exponent)
    return {"schema_version": 1, "method": METHOD, "expression_graph": GRAPH_VERSION,
            "cover_method": COVER_METHOD, "coordinate_order": COORDINATE_ORDER,
            "shape": [3, 3], "anchor": 2, "chart": CHART, "physical_targets": TARGETS,
            "precision_bits": bits, "iterate_length": steps, "max_depth": max_depth,
            "contraction": "1/2", "delta": str(delta),
            "parameter_bounds": [["0", str(delta)] for _ in range(3)],
            "state_bounds": [["1/10", "10"], [str(-delta), str(delta)]] * 2,
            "split_scales": ["1"] * 7}


def verify_signed_sources(path, pin):
    packet = verify_packet(path, pin)
    prefix = "code/general/finite_iterate_convergence_certificate/"
    required = {prefix + name for name in (
        "dyadic.py", "interval_graph.py", "certificate.py", "run_candidate.py",
        "signed_graph.py", "signed_certificate.py", "run_signed_candidate.py")}
    required.add(str(MATH_MANIFEST.relative_to(ROOT)))
    if not required <= set(packet["files"]):
        raise InvalidRecipe("signed implementation manifest omits code/math dependencies")
    if packet["files"][str(MATH_MANIFEST.relative_to(ROOT))] != MATH_PIN:
        raise InvalidRecipe("implementation pins a different mathematical manifest")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    emit = sub.add_parser("emit")
    emit.add_argument("--output-dir", type=Path, required=True)
    emit.add_argument("--iterate-length", type=int, required=True)
    emit.add_argument("--precision-bits", type=int, default=128)
    emit.add_argument("--delta-exponent", type=int, default=32)
    emit.add_argument("--max-depth", type=int, default=48)
    run = sub.add_parser("check")
    run.add_argument("--spec", type=Path, required=True)
    run.add_argument("--expected-spec-sha256", required=True)
    run.add_argument("--source-manifest", type=Path, required=True)
    run.add_argument("--expected-source-manifest-sha256", required=True)
    run.add_argument("--output-dir", type=Path, required=True)
    run.add_argument("--node-budget", type=int, default=100000)
    run.add_argument("--time-budget-seconds", type=int, default=1800)
    args = parser.parse_args()
    verify_packet(MATH_MANIFEST, MATH_PIN)
    out = work_directory(args.output_dir)
    if args.command == "emit":
        payload = target_payload(args.iterate_length, args.precision_bits,
                                 args.delta_exponent, args.max_depth)
        SignedRecipe.from_payload(payload)
        if out.exists():
            raise InvalidRecipe("preserve existing candidate artifacts")
        out.mkdir(parents=True)
        spec = out / "spec.json"
        spec.write_text(json.dumps(payload, indent=2) + "\n")
        meta = {"stage": "EMITTED ONLY; zero cell evaluations", "recorded_utc": utc(),
                "spec_sha256": digest(spec), "mathematical_manifest_sha256": MATH_PIN,
                "delta": payload["delta"], "builder_sha256": digest(Path(__file__)),
                "actual_certificate": False}
        (out / "emit.json").write_text(json.dumps(meta, indent=2) + "\n")
        print(json.dumps(meta), flush=True)
        return 0

    verify_signed_sources(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input recipe hash mismatch")
    payload = json.loads(args.spec.read_bytes(), parse_float=reject_noninteger_number,
                         parse_constant=reject_noninteger_number, object_pairs_hook=unique_object)
    recipe = SignedRecipe.from_payload(payload)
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
               "delta": str(recipe.delta), "iterate_length": recipe.iterate_length,
               "precision_bits": recipe.bits, "maximum_depth": recipe.max_depth,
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

    result = check_signed_cover(recipe, args.node_budget, args.time_budget_seconds, progress)
    verify_packet(MATH_MANIFEST, MATH_PIN)
    verify_signed_sources(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(args.spec) != args.expected_spec_sha256:
        raise InvalidRecipe("input changed during execution")
    result.update({**initial, **result, "stopped_utc": utc(),
                   "mathematical_manifest_sha256": MATH_PIN,
                   "all_source_and_input_pins_held_after_execution": True,
                   "solver_invoked": False, "independent_replay_completed": False,
                   "complete_physical_Lean_client": False,
                   "scope": "Exact complete signed-chart ordinary derivative cover only. Independent replay and physical Lean client are separate. INCONCLUSIVE implies no nonconvergence."})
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
