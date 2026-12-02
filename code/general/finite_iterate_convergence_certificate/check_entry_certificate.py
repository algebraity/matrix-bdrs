"""Independent exact controls for terminal entry, not a global cover result."""

from dataclasses import replace
from datetime import datetime, timezone
from fractions import Fraction as Q
from itertools import product
import json

from certificate import InvalidRecipe
from check_signed_graph import physical_return
from dyadic import DyadicContext
from entry_certificate import (TERMINAL, EntryRecipe, cell_entry_step,
                               check_entry_cover, interval_inside_terminal,
                               state_inside_terminal)
from run_entry_candidate import target_payload
from signed_graph import centered_stage

EXPECTED_TERMINAL = (Q(10000, 10001), Q(10001, 10000))


def contains(ctx, interval, value):
    lo, hi = ctx.exact_endpoints(interval)
    if not lo <= value <= hi:
        raise AssertionError((str(lo), str(value), str(hi)))


def main():
    started = datetime.now(timezone.utc).isoformat()
    if TERMINAL != EXPECTED_TERMINAL:
        raise AssertionError("production basin differs from literal local theorem")
    boundaries = 0
    for bits in (0, 4, 16, 64, 128):
        ctx = DyadicContext(bits)
        scale = ctx.scale
        low_inside = (10000 * scale + 10000) // 10001
        high_inside = (10001 * scale) // 10000
        endpoints = sorted({low_inside + d for d in (-2, -1, 0, 1, 2)} |
                           {high_inside + d for d in (-2, -1, 0, 1, 2)})
        for lo in endpoints:
            for hi in endpoints:
                if lo > hi:
                    continue
                expected = EXPECTED_TERMINAL[0] <= Q(lo, scale) <= Q(hi, scale) <= EXPECTED_TERMINAL[1]
                if interval_inside_terminal(ctx, (lo, hi)) != expected:
                    raise AssertionError("inward terminal comparison differs from exact rationals")
                boundaries += 1
        # A cast that straddles a rational boundary is not wholly in the basin.
        for boundary in TERMINAL:
            cast = ctx.from_fraction(boundary)
            expected = TERMINAL[0] <= Q(cast[0], scale) and Q(cast[1], scale) <= TERMINAL[1]
            if interval_inside_terminal(ctx, cast) != expected:
                raise AssertionError("outward boundary cast enlarged the accepted basin")
    ctx = DyadicContext(128)
    for state, expected in [([Q(1), Q(0), Q(1), Q(0)], True),
                            ([Q(1), Q(-1, 1 << 20), Q(1), Q(1, 1 << 20)], True),
                            ([Q(1), Q(1, 100), Q(1), Q(0)], False),
                            ([Q(1), Q(0), Q(1), Q(-1, 100)], False),
                            ([Q(2), Q(0), Q(1), Q(0)], False)]:
        if state_inside_terminal(ctx, list(map(ctx.from_fraction, state))) != expected:
            raise AssertionError("terminal test omitted a current/previous affine coordinate")

    recipe = EntryRecipe.from_payload(target_payload(3, 128, 20, 0))
    cases = [
        ("stage_zero", [Q(1), Q(0), Q(1), Q(0)], 0),
        ("stage_one", [Q(1), Q(0), Q(5001, 5000), Q(0)], 1),
        ("stage_two", [Q(20003, 20000), Q(0), Q(10003, 10000), Q(0)], 2),
    ]
    times = []
    for name, state, expected in cases:
        cell = ((Q(0), Q(0)),) * 3 + tuple((x, x) for x in state)
        found = cell_entry_step(recipe, ctx, cell)
        if found != expected:
            raise AssertionError((name, found, expected))
        # Exact independent original-profile values certify the interpretation
        # of the recorded stage, including the OLD-current lag coordinates.
        actual = None
        for step in range(4):
            values, _ = physical_return([Q(0)] * 3, state, step)
            x, e, y, f = values
            if all(TERMINAL[0] <= value <= TERMINAL[1]
                   for value in (x, (x + 1) / 2 + e, y, (y + 1) / 2 + f)):
                actual = step
                break
        if actual != expected:
            raise AssertionError("stage claim differs from actual original-profile history")
        if expected:
            too_short = replace(recipe, max_entry_steps=expected - 1)
            if cell_entry_step(too_short, ctx, cell) is not None:
                raise AssertionError("N state advances incorrectly treated as N-1")
        times.append({"case": name, "certified_upper_bound": found})

    delta = recipe.source.delta
    parameters = [(Q(0), delta), (delta / 4, delta / 2), (delta / 8, 3 * delta / 4)]
    original = [Q(3, 4), -delta / 4, Q(5, 4), delta / 8]
    state = list(map(ctx.from_fraction, original))
    enclosed_parameters = [ctx.from_bounds(*b) for b in parameters]
    proven = [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)]
    vertex_prefixes = 0
    for step in range(1, 4):
        old = state[:]
        state, _ = centered_stage(ctx, enclosed_parameters, state, proven)
        if state[2:] != old[:2]:
            raise AssertionError("state advance did not copy OLD current")
        for diagonal in product(*parameters):
            values, _ = physical_return(diagonal, original, step)
            for interval, value in zip(state, values):
                contains(ctx, interval, value)
            vertex_prefixes += 1

    zero_recipe = EntryRecipe.from_payload(target_payload(0, 64, 20, 0))
    depth_stop = check_entry_cover(zero_recipe, 10, 10)
    deeper = replace(zero_recipe, source=replace(zero_recipe.source, max_depth=3))
    node_stop = check_entry_cover(deeper, 1, 10)
    if (depth_stop["status"], depth_stop["unresolved_nodes"], depth_stop["accepted_leaves"]) != (
            "INCONCLUSIVE", 1, 0):
        raise AssertionError("unresolved depth counted as successful cover")
    if (node_stop["status"], node_stop["unresolved_nodes"], node_stop["split_nodes"]) != (
            "INCONCLUSIVE", 2, 1):
        raise AssertionError("node budget discarded one closed child")
    rejected = 0
    for bad in [target_payload(2, 64, 14, 0),
                dict(target_payload(2, 64, 20, 0), terminal_interval=["999/1000", "1001/1000"]),
                dict(target_payload(2, 64, 20, 0), max_entry_steps=True)]:
        try:
            EntryRecipe.from_payload(bad)
        except InvalidRecipe:
            rejected += 1
        else:
            raise AssertionError("invalid local cap/basin/stage schema accepted")
    print(json.dumps({"status": "PASS EXACT TERMINAL-ENTRY CONTROLS ONLY",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "exact_boundary_interval_checks": boundaries,
                      "entry_time_cases": times, "uncertain_parameter_vertex_prefixes": vertex_prefixes,
                      "exact_original_profile_compositions": True,
                      "closed_cover_failure_semantics": [depth_stop, node_stop],
                      "invalid_recipes_rejected": rejected,
                      "complete_passing_cover_evaluated": False,
                      "actual_global_convergence_instance": False}, indent=2))


if __name__ == "__main__":
    main()
