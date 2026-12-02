"""Failure controls for the independent replay, never a full accepted trace."""

from copy import deepcopy
from datetime import datetime, timezone
from fractions import Fraction as Q
import json

from replay_vertex_trace import (ReplayError, GRAPH, METHOD, encoded_bounds,
                                 image, inv, loads, replay)


def stage_zero():
    bits, exponent = 32, 20
    scale, delta = 1 << bits, Q(1, 1 << exponent)
    root = [encoded_bounds(Q(1, 10), Q(10), scale),
            encoded_bounds(-delta, delta, scale)] * 2
    return {"recipe": {"method": METHOD, "expression_graph": GRAPH, "shape": [3, 3],
                       "anchor": 2, "physical_targets": "r=c=(C/3,C/3,C/3),C>0",
                       "precision_bits": bits, "delta_exponent": exponent, "max_entry_steps": 0},
            "status": "PASS", "entry_step": 0,
            "global_entry_upper_bound_after_two_step_absorption": 2,
            "failed_state_advance": None,
            "parameters": [encoded_bounds(Q(0), delta, scale)] * 3,
            "states": [root], "precision_bits": bits, "scale": str(scale),
            "delta": str(delta), "max_entry_steps": 0, "source_coordinates": 7,
            "accepted_leaves": 1, "root_state_bounds": [["1/10", "10"], [str(-delta), str(delta)]] * 2,
            "parameter_bounds": [["0", str(delta)]] * 3, "subdivisions": 0,
            "derivative_return_products": 0}


def expect_rejected(call, message):
    try:
        call()
    except ReplayError as error:
        if message not in str(error):
            raise AssertionError((message, str(error))) from error
    else:
        raise AssertionError("invalid certificate accepted: " + message)


def main():
    started = datetime.now(timezone.utc).isoformat()
    seed = stage_zero()
    expect_rejected(lambda: replay(seed), "literal terminal basin")
    missing = deepcopy(seed); missing["states"][0].pop()
    expect_rejected(lambda: replay(missing), "state coordinate")
    root = deepcopy(seed); root["states"][0][0] = [1 << 32, 1 << 32]
    expect_rejected(lambda: replay(root), "full root coverage")
    boolean = deepcopy(seed); boolean["recipe"]["precision_bits"] = True
    expect_rejected(lambda: replay(boolean), "invalid integer")
    parameter = deepcopy(seed); parameter["parameters"].pop()
    expect_rejected(lambda: replay(parameter), "independent parameters")
    reversed_box = deepcopy(seed); reversed_box["states"][0][1] = [1, -1]
    expect_rejected(lambda: replay(reversed_box), "reversed coordinate")
    step = deepcopy(seed)
    step["recipe"]["max_entry_steps"] = step["max_entry_steps"] = step["entry_step"] = 1
    step["global_entry_upper_bound_after_two_step_absorption"] = 3
    step["states"].append([[1 << 32, 1 << 32], [0, 0]] + deepcopy(step["states"][0][:2]))
    expect_rejected(lambda: replay(step), "image containment failed at link 0 coordinate 0")
    lag = deepcopy(step); lag["states"][1][2] = [1 << 32, 1 << 32]
    expect_rejected(lambda: replay(lag), "OLD-current lag")
    horizon = deepcopy(step); horizon["recipe"]["max_entry_steps"] = horizon["max_entry_steps"] = 0
    expect_rejected(lambda: replay(horizon), "exceeds horizon")
    expect_rejected(lambda: loads('{"a":0,"a":1}'), "duplicate JSON key")
    expect_rejected(lambda: loads('{"a":0.0}'), "noninteger JSON number")
    expect_rejected(lambda: loads('{"a":NaN}'), "noninteger JSON number")
    expect_rejected(lambda: inv((Q(0), Q(1))), "reciprocal guard")
    bad = [(Q(1), Q(1)), (Q(-3, 4), Q(-3, 4)),
           (Q(1), Q(1)), (Q(0), Q(0))]
    expect_rejected(lambda: image(bad, Q(1, 1 << 20)), "residual guard")
    print(json.dumps({"status": "PASS INDEPENDENT REPLAY FAILURE CONTROLS ONLY",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "rejected_cases": 14,
                      "full_accepted_trace_replayed": False,
                      "production_evaluator_imports": 0}, indent=2))


if __name__ == "__main__":
    main()
