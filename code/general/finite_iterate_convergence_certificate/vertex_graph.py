"""Value-only vertex enclosure and a SINGLE whole-box entry trace.

VERTEX_STATE_ENCLOSURE213c79: all16vertices + proved relative parameter
allowance, intersected with OLD actual natural values. No derivative or
subdivision is used. Import performs no evaluation.
"""

import argparse
from fractions import Fraction as Q
from itertools import product
import json
from pathlib import Path

from certificate import InvalidRecipe, integer
from dyadic import DyadicContext, IntervalGuardError
from entry_certificate import state_inside_terminal
from run_candidate import ROOT, digest, utc, verify_packet, work_directory
from signed_graph import natural_stage

GRAPH_VERSION = "reference_vertex_value_enclosure_v1"
METHOD = "single_box_signed_vertex_terminal_entry"


def vertex_stage(ctx, diagonal, state, proven_range, delta):
    """Actual source d in[0,delta]^3; retain full uncertain diagonal box."""
    if type(delta) is not Q or not 0 < delta <= Q(1, 32768):
        raise ValueError("exact positive delta within the proved local cap required")
    natural, _ = natural_stage(ctx, diagonal, state, proven_range, derivatives=False)
    if 2 * state[1][0] < -ctx.scale or 2 * state[3][0] < -ctx.scale:
        raise IntervalGuardError("vertex monotonicity needs e/f>=-1/2 on full rectangle")
    reference = []
    for vertex in product(*[((lo, lo), (hi, hi)) for lo, hi in state]):
        value, _ = natural_stage(ctx, [ctx.zero] * 3, list(vertex), proven_range,
                                  derivatives=False)
        reference.append(value[0])
    base_lo = min(value[0] for value in reference)
    base_hi = max(value[1] for value in reference)
    kappa = ctx.from_fraction(1 + delta)
    factor = ctx.mul(kappa, kappa)
    lower = ctx.div((base_lo, base_lo), factor)[0]
    upper = ctx.mul((base_hi, base_hi), factor)[1]
    natural[0] = ctx.intersect(ctx.intersect(natural[0], (lower, upper)), proven_range[0])
    return natural  # Actual E and OLD-current lag are unchanged.


def whole_box_trace(bits, exponent, maximum_steps):
    integer(bits, 1, "precision")
    integer(exponent, 15, "delta exponent")
    integer(maximum_steps, 0, "entry horizon")
    delta = Q(1, 1 << exponent)
    ctx = DyadicContext(bits)
    parameters = [ctx.from_bounds(Q(0), delta)] * 3
    proven = [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)]
    state = proven * 2
    trace = [state]
    entry, guard, failed_stage = None, None, None
    for step in range(maximum_steps + 1):
        if state_inside_terminal(ctx, state):
            entry = step
            break
        if step < maximum_steps:
            try:
                state = vertex_stage(ctx, parameters, state, proven, delta)
            except IntervalGuardError as error:
                guard, failed_stage = str(error), step
                break
            trace.append(state)
    return {"status": "PASS" if entry is not None else "INCONCLUSIVE",
            "reason": "ENTIRE root box entered proved local basin" if entry is not None
            else guard or "entry horizon", "entry_step": entry,
            "global_entry_upper_bound_after_two_step_absorption": entry + 2
            if entry is not None else None, "failed_state_advance": failed_stage,
            "parameters": parameters, "states": trace,
            "precision_bits": bits, "scale": str(ctx.scale), "delta": str(delta),
            "max_entry_steps": maximum_steps, "source_coordinates": 7,
            "accepted_leaves": 1 if entry is not None else 0,
            "root_state_bounds": [["1/10", "10"], [str(-delta), str(delta)]] * 2,
            "parameter_bounds": [["0", str(delta)]] * 3,
            "subdivisions": 0, "derivative_return_products": 0}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--precision-bits", type=int, default=128)
    parser.add_argument("--delta-exponent", type=int, default=20)
    parser.add_argument("--max-entry-steps", type=int, default=256)
    parser.add_argument("--source-manifest", type=Path, required=True)
    parser.add_argument("--expected-source-manifest-sha256", required=True)
    parser.add_argument("--expected-math-manifest-sha256", required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()
    # Validate all pure recipe fields before creating runtime or evaluating a state.
    integer(args.precision_bits, 1, "precision")
    integer(args.delta_exponent, 15, "delta exponent")
    integer(args.max_entry_steps, 0, "entry horizon")
    math_path = ROOT / "results/general/finite_iterate_convergence_certificate/VERTEX_MATH_SOURCE_MANIFEST.json"
    verify_packet(math_path, args.expected_math_manifest_sha256)
    packet = verify_packet(args.source_manifest, args.expected_source_manifest_sha256)
    prefix = "code/general/finite_iterate_convergence_certificate/"
    required = {prefix + name for name in ("dyadic.py", "interval_graph.py", "certificate.py",
                "run_candidate.py", "signed_graph.py", "signed_certificate.py",
                "entry_certificate.py", "vertex_graph.py")}
    required.add(str(math_path.relative_to(ROOT)))
    if not required <= set(packet["files"]):
        raise InvalidRecipe("vertex source packet omits production/math dependencies")
    if packet["files"][str(math_path.relative_to(ROOT))] != args.expected_math_manifest_sha256:
        raise InvalidRecipe("vertex mathematical binding mismatch")
    out = work_directory(args.output_dir)
    out.mkdir(parents=True, exist_ok=False)
    recipe = {"method": METHOD, "expression_graph": GRAPH_VERSION, "shape": [3, 3],
              "anchor": 2, "physical_targets": "r=c=(C/3,C/3,C/3),C>0",
              "precision_bits": args.precision_bits, "delta_exponent": args.delta_exponent,
              "max_entry_steps": args.max_entry_steps}
    spec = out / "spec.json"
    spec.write_text(json.dumps(recipe, indent=2) + "\n")
    spec_pin = digest(spec)
    started = utc()
    print(json.dumps({"status": "LIVE", "started_utc": started, **recipe}), flush=True)
    result = whole_box_trace(args.precision_bits, args.delta_exponent, args.max_entry_steps)
    verify_packet(math_path, args.expected_math_manifest_sha256)
    verify_packet(args.source_manifest, args.expected_source_manifest_sha256)
    if digest(spec) != spec_pin:
        raise InvalidRecipe("generated recipe changed during evaluation")
    trace = {"recipe": recipe, **result}
    (out / "trace.json").write_text(json.dumps(trace, indent=2) + "\n")
    result.pop("states")
    result.update({"started_utc": started, "stopped_utc": utc(), "spec_sha256": spec_pin,
                   "trace_sha256": digest(out / "trace.json"),
                   "source_manifest_sha256": args.expected_source_manifest_sha256,
                   "mathematical_manifest_sha256": args.expected_math_manifest_sha256,
                   "all_source_and_input_pins_held_after_execution": True,
                   "independent_replay_completed": False, "complete_physical_Lean_client": False,
                   "scope": "SINGLE ENTIRE7-input root-box trace only; independent replay and physical Lean binding required before promotion."})
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)
    return 0 if result["status"] == "PASS" else 2


if __name__ == "__main__":
    try:
        exit_code = main()
    except InvalidRecipe as error:
        print(json.dumps({"status": "INVALID", "reason": str(error)}), flush=True)
        exit_code = 1
    raise SystemExit(exit_code)
