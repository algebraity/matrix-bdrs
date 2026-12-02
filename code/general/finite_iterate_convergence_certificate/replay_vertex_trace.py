"""Independent, unrounded Fraction-interval replay of a complete root trace.

INDEPENDENT_VERTEX_REPLAY_ROUTE ab82e0b1. Imports no production arithmetic,
graph, recipe parser or terminal predicate. Import itself evaluates no state.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = ((Q(1), Q(11, 2), Q(10)),
        (Q(11, 2), Q(11, 2), Q(11, 2)),
        (Q(10), Q(11, 2), Q(1)))
METHOD = "single_box_signed_vertex_terminal_entry"
GRAPH = "reference_vertex_value_enclosure_v1"


class ReplayError(ValueError):
    pass


def require(condition, message):
    if not condition:
        raise ReplayError(message)


def integer(value, minimum, name):
    require(type(value) is int and value >= minimum, "invalid integer " + name)
    return value


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, "duplicate JSON key: " + key)
        result[key] = value
    return result


def forbidden_number(value):
    raise ReplayError("noninteger JSON number: " + value)


def loads(raw):
    return json.loads(raw, object_pairs_hook=unique_object,
                      parse_float=forbidden_number, parse_constant=forbidden_number)


def point(value):
    value = Q(value)
    return value, value


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def neg(a):
    return -a[1], -a[0]


def mul(a, b):
    values = [x * y for x in a for y in b]
    return min(values), max(values)


def inv(a):
    require(0 < a[0] <= a[1], "nonpositive reciprocal guard")
    return 1 / a[1], 1 / a[0]


def div(a, b):
    return mul(a, inv(b))


def total(values):
    out = point(0)
    for value in values:
        out = add(out, value)
    return out


def intersect(a, b):
    out = max(a[0], b[0]), min(a[1], b[1])
    require(out[0] <= out[1], "empty image intersection")
    return out


def affine_values(state):
    x, e, y, f = state
    half = point(Q(1, 2))
    s = add(mul(half, add(x, point(1))), e)
    t = add(mul(half, add(y, point(1))), f)
    return x, s, y, t


def natural_image(state, delta):
    """Own literal interval graph on EXACT independent [0,delta]^3."""
    x, s, y, t = affine_values(state)
    require(min(x[0], s[0], y[0], t[0]) > 0, "nonpositive full chart rectangle")
    diagonal = [(Q(0), delta) for _ in range(3)]
    kernel = [[add(point(BASE[i][j]), diagonal[i]) if i == j
               else point(BASE[i][j]) for j in range(3)] for i in range(3)]
    z = [div(y, mul(x, x)), div(t, mul(s, s)), point(1)]
    masses = [total(mul(kernel[i][j], z[j]) for j in range(3)) for i in range(3)]
    weights = [inv(mass) for mass in masses]
    d0 = total(mul(kernel[i][0], weights[i]) for i in range(3))
    d2 = total(mul(kernel[i][2], weights[i]) for i in range(3))
    eta = [neg(mul(point(Q(1, 2)), diagonal[0])), diagonal[1],
           neg(mul(point(Q(1, 2)), diagonal[2]))]
    numerator = total(mul(eta[i], weights[i]) for i in range(3))
    return (intersect(div(d0, d2), (Q(1, 10), Q(10))),
            intersect(div(numerator, d2), (-delta, delta)))


def reference_value(vertex):
    """Exact scalar physical quotient, independent of interval evaluation."""
    x, e, y, f = vertex
    s, t = (x + 1) / 2 + e, (y + 1) / 2 + f
    require(min(x, y, s, t) > 0, "nonpositive reference vertex")
    z = [y / x**2, t / s**2, Q(1)]
    masses = [sum(BASE[i][j] * z[j] for j in range(3)) for i in range(3)]
    return (sum(BASE[i][0] / masses[i] for i in range(3)) /
            sum(BASE[i][2] / masses[i] for i in range(3)))


def image(state, delta):
    require(state[1][0] >= Q(-1, 2) and state[3][0] >= Q(-1, 2),
            "reference monotonicity residual guard")
    nx, ne = natural_image(state, delta)
    values = [reference_value(vertex) for vertex in product(*state)]
    factor = (1 + delta)**2
    vx = intersect(nx, (min(values) / factor, max(values) * factor))
    return vx, ne, state[0], state[1]


def encoded_bounds(lower, upper, scale):
    lo, hi = lower * scale, upper * scale
    return [lo.numerator // lo.denominator, -((-hi.numerator) // hi.denominator)]


def decode_interval(value, scale):
    require(type(value) is list and len(value) == 2, "malformed coordinate")
    require(all(type(v) is int for v in value), "noninteger coordinate endpoint")
    require(value[0] <= value[1], "reversed coordinate")
    return Q(value[0], scale), Q(value[1], scale)


def replay(data):
    require(type(data) is dict and type(data.get("recipe")) is dict, "missing recipe")
    recipe = data["recipe"]
    require(set(recipe) == {"method", "expression_graph", "shape", "anchor", "physical_targets",
                            "precision_bits", "delta_exponent", "max_entry_steps"},
            "unexpected recipe fields")
    require(recipe["method"] == METHOD and recipe["expression_graph"] == GRAPH,
            "wrong literal graph target")
    require(recipe["shape"] == [3, 3] and all(type(v) is int for v in recipe["shape"]),
            "wrong literal matrix shape")
    require(type(recipe["anchor"]) is int and recipe["anchor"] == 2, "wrong anchor")
    require(recipe["physical_targets"] == "r=c=(C/3,C/3,C/3),C>0", "wrong original targets")
    bits = integer(recipe["precision_bits"], 1, "precision")
    exponent = integer(recipe["delta_exponent"], 15, "delta exponent")
    horizon = integer(recipe["max_entry_steps"], 0, "horizon")
    entry = integer(data.get("entry_step"), 0, "entry")
    require(entry <= horizon, "claimed entry exceeds horizon")
    scale, delta = 1 << bits, Q(1, 1 << exponent)
    require(integer(data.get("precision_bits"), 1, "trace precision") == bits,
            "trace precision mismatch")
    require(integer(data.get("max_entry_steps"), 0, "trace horizon") == horizon,
            "trace horizon mismatch")
    require(data.get("scale") == str(scale) and data.get("delta") == str(delta),
            "scale or parameter value mismatch")
    for name, expected in [("source_coordinates", 7), ("accepted_leaves", 1),
                           ("subdivisions", 0), ("derivative_return_products", 0)]:
        require(integer(data.get(name), 0, name) == expected, "wrong " + name)
    require(integer(data.get("global_entry_upper_bound_after_two_step_absorption"), 0,
                    "global entry") == entry + 2, "incorrect global entry index")
    require(data.get("status") == "PASS" and data.get("failed_state_advance") is None,
            "candidate is not a complete claimed trace")
    root = [encoded_bounds(Q(1, 10), Q(10), scale),
            encoded_bounds(-delta, delta, scale)] * 2
    expected_parameters = [encoded_bounds(Q(0), delta, scale)] * 3
    parameters = data.get("parameters")
    require(type(parameters) is list and len(parameters) == 3, "missing independent parameters")
    for parameter in parameters:
        decode_interval(parameter, scale)
    require(parameters == expected_parameters, "wrong parameter source coverage")
    require(data.get("parameter_bounds") == [["0", str(delta)]] * 3,
            "parameter metadata mismatch")
    require(data.get("root_state_bounds") == [["1/10", "10"], [str(-delta), str(delta)]] * 2,
            "root metadata mismatch")
    saved = data.get("states")
    require(type(saved) is list and len(saved) == entry + 1, "missing state prefix")
    states = []
    for state in saved:
        require(type(state) is list and len(state) == 4, "omitted or extra state coordinate")
        states.append([decode_interval(value, scale) for value in state])
    require(saved[0] == root, "initial box does not match full root coverage")
    for index in range(entry):
        require(saved[index + 1][2:] == saved[index][:2], "OLD-current lag mismatch")
        enclosed = image(states[index], delta)
        for coordinate, (bound, claim) in enumerate(zip(enclosed, states[index + 1])):
            require(claim[0] <= bound[0] <= bound[1] <= claim[1],
                    "image containment failed at link " + str(index) + " coordinate " + str(coordinate))
    lower, upper = Q(10000, 10001), Q(10001, 10000)
    terminal = affine_values(states[-1])
    require(all(lower <= lo <= hi <= upper for lo, hi in terminal),
            "last enclosure is outside literal terminal basin")
    return {"status": "PASS INDEPENDENT EXACT RATIONAL WHOLE-ROOT REPLAY",
            "shape": [3, 3], "precision_bits_of_input_trace": bits,
            "replay_arithmetic": "unrounded fractions; no production evaluator imports",
            "delta": str(delta), "independent_parameter_coordinates": 3,
            "state_coordinates": 4, "state_boxes_checked": len(states),
            "all_image_links_checked": entry, "reference_vertices_per_link": 16,
            "entry_upper_bound_from_absorber": entry,
            "entry_upper_bound_from_arbitrary_positive_pair": entry + 2,
            "literal_terminal_interval": [str(lower), str(upper)],
            "terminal_x_s_y_t_enclosures": [[str(lo), str(hi)] for lo, hi in terminal],
            "independent_replay_completed": True, "complete_physical_Lean_client": False,
            "scope": "Independently replayed full interval entry certificate for specified independent diagonal3x3 box/uniform original targets. Whole-history analytic conclusion uses reviewed physical/local/original proofs; no unrestrictedrank3 or completed Lean client."}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def verify_packet(path, expected):
    require(digest(path) == expected, "replay source-manifest hash mismatch")
    packet = loads(path.read_bytes())
    for name, pin in packet["files"].items():
        file = (ROOT / name).resolve()
        require(file.is_relative_to(ROOT) and digest(file) == pin, "source pin mismatch: " + name)
    required = {"code/general/finite_iterate_convergence_certificate/replay_vertex_trace.py",
                "results/general/finite_iterate_convergence_certificate/VERTEX_REPLAY_MATH_SOURCE_MANIFEST.json"}
    require(required <= set(packet["files"]), "missing replay code/math dependency")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--trace", type=Path, required=True)
    parser.add_argument("--expected-trace-sha256", required=True)
    parser.add_argument("--source-manifest", type=Path, required=True)
    parser.add_argument("--expected-source-manifest-sha256", required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()
    verify_packet(args.source_manifest, args.expected_source_manifest_sha256)
    require(digest(args.trace) == args.expected_trace_sha256, "trace identity mismatch")
    data = loads(args.trace.read_bytes())
    out = args.output_dir.resolve()
    require(out.is_relative_to((ROOT / ".work").resolve()), "raw replay output belongs under.work")
    out.mkdir(parents=True, exist_ok=False)
    started = datetime.now(timezone.utc).isoformat()
    result = replay(data)
    verify_packet(args.source_manifest, args.expected_source_manifest_sha256)
    require(digest(args.trace) == args.expected_trace_sha256, "trace changed during replay")
    result.update({"started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                   "trace_sha256": args.expected_trace_sha256,
                   "replay_source_manifest_sha256": args.expected_source_manifest_sha256,
                   "all_source_and_input_pins_held_after_execution": True})
    (out / "result.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2), flush=True)
    return 0


if __name__ == "__main__":
    try:
        code = main()
    except (ReplayError, KeyError, TypeError, json.JSONDecodeError) as error:
        print(json.dumps({"status": "REJECTED", "reason": str(error)}), flush=True)
        code = 1
    raise SystemExit(code)
