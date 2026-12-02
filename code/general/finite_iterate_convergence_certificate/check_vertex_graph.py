"""Exact independent controls for the vertex VALUE graph, not a global proof."""

from datetime import datetime, timezone
from fractions import Fraction as Q
from itertools import product
import json

from certificate import InvalidRecipe
from check_signed_graph import physical_return
from dyadic import DyadicContext, IntervalGuardError
from vertex_graph import vertex_stage, whole_box_trace


def contains(ctx, interval, value):
    lo, hi = ctx.exact_endpoints(interval)
    if not lo <= value <= hi:
        raise AssertionError((str(lo), str(value), str(hi)))


def main():
    started = datetime.now(timezone.utc).isoformat()
    delta = Q(1, 1 << 20)
    points = [
        [Q(1), Q(0), Q(1), Q(0)],
        [Q(1, 4), Q(-1, 2), Q(1, 2), Q(-1, 2)],
        [Q(3), Q(1, 2), Q(1, 4), Q(1)],
        [Q(1, 10), Q(-delta), Q(10), delta],
    ]
    sign_checks = 0
    for state in points:
        _, derivative = physical_return([Q(0)] * 3, state, 1)
        x, e, y, f = state
        z0 = y / (x * x)
        row = derivative[0]
        if not row[0] > 0 or not row[2] < 0:
            raise AssertionError("actual reference x/y signs disagree")
        if row[1] * (z0 - 1) > 0 or row[3] * (z0 - 1) < 0:
            raise AssertionError("actual reference residual signs disagree")
        if z0 == 1 and (row[1] != 0 or row[3] != 0):
            raise AssertionError("z0=1 reference residual derivative must vanish")
        sign_checks += 1

    perturbations = list(product((Q(0), delta), repeat=3))
    perturbations.append((delta / 7, delta / 3, 2 * delta / 5))
    allowance_checks = 0
    factor = (1 + delta) ** 2
    for state in points:
        base, _ = physical_return([Q(0)] * 3, state, 1)
        for d in perturbations:
            actual, _ = physical_return(d, state, 1)
            if not base[0] / factor <= actual[0] <= factor * base[0]:
                raise AssertionError("actual independent-d relative allowance failed")
            allowance_checks += 1

    boxes = [
        [(Q(1, 10), Q(10)), (-delta, delta), (Q(1, 10), Q(10)), (-delta, delta)],
        [(Q(9, 10), Q(11, 10)), (-delta, delta), (Q(9, 10), Q(11, 10)), (-delta, delta)],
        [(Q(1, 4), Q(3, 4)), (Q(-1, 2), Q(-2, 5)),
         (Q(1, 2), Q(3, 2)), (Q(-1, 2), Q(-2, 5))],
    ]
    interior_checks = 0
    for bounds in boxes:
        exact_vertices = [physical_return([Q(0)] * 3, list(v), 1)[0][0]
                          for v in product(*bounds)]
        lower, upper = min(exact_vertices), max(exact_vertices)
        grid = [(lo, (lo + hi) / 2, hi) for lo, hi in bounds]
        for state in product(*grid):
            value = physical_return([Q(0)] * 3, list(state), 1)[0][0]
            if not lower <= value <= upper:
                raise AssertionError("reference interior left all16vertex range")
            interior_checks += 1
        for bits in (32, 128):
            ctx = DyadicContext(bits)
            source = [ctx.from_bounds(*b) for b in bounds]
            old = source[:]
            enclosed = vertex_stage(ctx, [ctx.from_bounds(Q(0), delta)] * 3, source,
                                     [ctx.from_bounds(Q(1, 10), Q(10)),
                                      ctx.from_bounds(-delta, delta)], delta)
            for d in perturbations:
                for state in [list(v) for v in product(*bounds)] + [[(a + b) / 2 for a, b in bounds]]:
                    exact, _ = physical_return(d, state, 1)
                    for interval, value in zip(enclosed, exact):
                        contains(ctx, interval, value)
            if enclosed[2:] != old[:2]:
                raise AssertionError("next lag is not OLD current")

    ctx = DyadicContext(128)
    parameters = [ctx.from_bounds(Q(0), delta)] * 3
    proven = [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)]
    state = proven * 2
    prefix_checks = 0
    original = [Q(1, 10), -delta, Q(10), delta]
    for step in (1, 2, 3):
        old = state[:]
        state = vertex_stage(ctx, parameters, state, proven, delta)
        if state[2:] != old[:2]:
            raise AssertionError("prefix lost OLD-current coordinates")
        for d in perturbations:
            exact, _ = physical_return(d, original, step)
            for interval, value in zip(state, exact):
                contains(ctx, interval, value)
            prefix_checks += 1

    invalid = list(map(ctx.from_fraction, [Q(1), Q(-3, 4), Q(1), Q(0)]))
    try:
        vertex_stage(ctx, parameters, invalid, proven, delta)
    except IntervalGuardError:
        pass
    else:
        raise AssertionError("vertex sign guard e>=-1/2 bypassed")
    zero = whole_box_trace(32, 20, 0)
    if zero["status"] != "INCONCLUSIVE" or len(zero["states"]) != 1 or zero["entry_step"] is not None:
        raise AssertionError("stage-zero whole box accepted or advanced")
    for args in [(0, 20, 1), (128, 14, 1), (128, 20, -1), (True, 20, 1)]:
        try:
            whole_box_trace(*args)
        except InvalidRecipe:
            pass
        else:
            raise AssertionError("invalid precision/cap/horizon accepted")
    print(json.dumps({"status": "PASS EXACT VERTEX VALUE CONTROLS ONLY",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "reference_sign_cases": sign_checks,
                      "independent_perturbation_allowance_cases": allowance_checks,
                      "reference_interior_grid_cases": interior_checks,
                      "parameter_state_vertices_and_centers": len(boxes) * 2 * len(perturbations) * 17,
                      "uncertain_parameter_prefix_cases": prefix_checks,
                      "guard_and_stage_zero_failures_checked": True,
                      "complete_passing_trace_evaluated": False,
                      "actual_global_convergence_instance": False}, indent=2))


if __name__ == "__main__":
    main()
