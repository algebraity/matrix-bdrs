"""Strict signed-chart recipes and full closed adaptive covers.

This method certifies ordinary DG products on all seven source
coordinates. Imports perform no interval evaluation or search.
"""

from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
import time

from certificate import InvalidRecipe, integer, rational
from dyadic import DyadicContext, IntervalGuardError
from signed_graph import GRAPH_VERSION, return_ordinary_jacobian

METHOD = "dyadic_signed_chart_ordinary_infinity"
COVER_METHOD = "deterministic_weighted_absolute_midpoint_binary_v1"
COORDINATE_ORDER = "d0,d1,d2,current_x,current_e,previous_x,previous_e"
CHART = "q=(1/x,1/((x+1)/2+e),1)"
TARGETS = "r=c=(C/3,C/3,C/3),C>0"
_KEYS = {"schema_version", "method", "expression_graph", "cover_method",
         "coordinate_order", "shape", "anchor", "chart", "physical_targets",
         "precision_bits", "iterate_length", "max_depth", "contraction",
         "delta", "parameter_bounds", "state_bounds", "split_scales"}


def ordered_bounds(value):
    if type(value) is not list or len(value) != 2:
        raise InvalidRecipe("two exact signed endpoint strings required")
    lo, hi = map(rational, value)
    if lo > hi:
        raise InvalidRecipe("reversed signed endpoints")
    return lo, hi


@dataclass(frozen=True)
class SignedRecipe:
    delta: Fraction
    bits: int
    iterate_length: int
    max_depth: int
    scales: tuple[Fraction, ...]
    root_box: tuple[tuple[Fraction, Fraction], ...]

    @classmethod
    def from_payload(cls, payload):
        if type(payload) is not dict or set(payload) != _KEYS:
            raise InvalidRecipe("require exactly the signed-chart schema fields")
        if type(payload["schema_version"]) is not int or payload["schema_version"] != 1:
            raise InvalidRecipe("signed schema_version must be integer1")
        for name, expected in (("method", METHOD), ("expression_graph", GRAPH_VERSION),
                               ("cover_method", COVER_METHOD), ("coordinate_order", COORDINATE_ORDER),
                               ("chart", CHART), ("physical_targets", TARGETS),
                               ("contraction", "1/2")):
            if payload[name] != expected:
                raise InvalidRecipe(f"unsupported signed-chart {name}")
        if payload["shape"] != [3, 3] or any(type(x) is not int for x in payload["shape"]):
            raise InvalidRecipe("literal calibration is exactly3x3")
        if type(payload["anchor"]) is not int or payload["anchor"] != 2:
            raise InvalidRecipe("literal calibration anchor is2")
        delta = rational(payload["delta"])
        if not 0 < delta <= Fraction(1, 2):
            raise InvalidRecipe("require0<delta<=1/2")
        bits = integer(payload["precision_bits"], 0, "precision")
        steps = integer(payload["iterate_length"], 1, "iterate length")
        depth = integer(payload["max_depth"], 0, "maximum depth")
        raw_parameters, raw_states = payload["parameter_bounds"], payload["state_bounds"]
        if type(raw_parameters) is not list or len(raw_parameters) != 3:
            raise InvalidRecipe("all three independent diagonal parameters required")
        if type(raw_states) is not list or len(raw_states) != 4:
            raise InvalidRecipe("all four signed state coordinates required")
        parameters = tuple(ordered_bounds(item) for item in raw_parameters)
        states = tuple(ordered_bounds(item) for item in raw_states)
        full_parameters = ((Fraction(0), delta),) * 3
        full_states = ((Fraction(1, 10), Fraction(10)), (-delta, delta)) * 2
        if parameters != full_parameters or states != full_states:
            raise InvalidRecipe("root must be ENTIRE proved parameter and state absorber")
        raw_scales = payload["split_scales"]
        if type(raw_scales) is not list or len(raw_scales) != 7:
            raise InvalidRecipe("seven fixed positive split scales required")
        scales = tuple(map(rational, raw_scales))
        if min(scales) <= 0:
            raise InvalidRecipe("split scales must be positive")
        # These exact root identities prove K>0, x/y>=1/10 and s/t>=1/20.
        # The weighted-ratio and eta identities prove output invariance.
        return cls(delta, bits, steps, depth, scales, parameters + states)


def evaluate_signed_cell(recipe, ctx, source_box):
    """Internal descendants only; no externally asserted accepted leaves."""
    if len(source_box) != 7:
        raise ValueError("all seven actual source coordinates required")
    values = [ctx.from_bounds(*bounds) for bounds in source_box]
    proven = [ctx.from_bounds(Fraction(1, 10), Fraction(10)),
              ctx.from_bounds(-recipe.delta, recipe.delta)]
    jacobian = return_ordinary_jacobian(ctx, values[:3], values[3:], proven,
                                        recipe.iterate_length)
    return ctx.row_norm_upper(jacobian)


def split_coordinate(source_box, scales):
    """First maximal ABSOLUTE weighted width, including signed/zero inputs."""
    best = None
    for j, (lo, hi) in enumerate(source_box):
        if lo == hi:
            continue
        if best is None or ((hi - lo) * scales[best] >
                            (source_box[best][1] - source_box[best][0]) * scales[j]):
            best = j
    return best


def check_signed_cover(recipe, node_budget=None, time_budget_seconds=None,
                       progress=None):
    if node_budget is not None:
        integer(node_budget, 1, "node budget")
    if time_budget_seconds is not None:
        integer(time_budget_seconds, 1, "time budget")
    ctx = DyadicContext(recipe.bits)
    stack = [(recipe.root_box, 0)]
    visited = accepted = splits = deepest = worst_accepted = 0
    peak = 1
    digest = sha256()
    started = time.monotonic()

    def report(status, reason, unresolved):
        return {"status": status, "reason": reason, "nodes_evaluated": visited,
                "accepted_leaves": accepted, "split_nodes": splits,
                "deepest_evaluated_node": deepest, "peak_pending_nodes": peak,
                "unresolved_nodes": unresolved,
                "contraction_upper_bound": str(Fraction(worst_accepted, ctx.scale))
                if status == "PASS" else None,
                "traversal_digest_diagnostic_only": digest.hexdigest(),
                "elapsed_seconds_diagnostic_only": time.monotonic() - started,
                "operational_budgets_checked_between_nodes": True}

    while stack:
        if node_budget is not None and visited >= node_budget:
            return report("INCONCLUSIVE", "node budget", len(stack))
        if time_budget_seconds is not None and time.monotonic() - started >= time_budget_seconds:
            return report("INCONCLUSIVE", "time budget", len(stack))
        cell, depth = stack.pop()
        visited += 1
        deepest = max(deepest, depth)
        try:
            norm = evaluate_signed_cell(recipe, ctx, cell)
            passed, guard = 2 * norm <= ctx.scale, None
        except IntervalGuardError as error:
            passed, guard = False, str(error)
        if passed:
            accepted += 1
            worst_accepted = max(worst_accepted, norm)
            digest.update(f"P{depth}:{norm};".encode())
        else:
            if depth >= recipe.max_depth:
                return report("INCONCLUSIVE", guard or "maximum depth", len(stack) + 1)
            axis = split_coordinate(cell, recipe.scales)
            if axis is None:
                return report("INCONCLUSIVE", guard or "no nondegenerate input", len(stack) + 1)
            lo, hi = cell[axis]
            mid = (lo + hi) / 2
            if not lo < mid < hi:
                raise ArithmeticError("exact midpoint failed")
            left, right = list(cell), list(cell)
            left[axis], right[axis] = (lo, mid), (mid, hi)
            stack.append((tuple(right), depth + 1))
            stack.append((tuple(left), depth + 1))
            splits += 1
            peak = max(peak, len(stack))
            digest.update(f"S{depth}:{axis};".encode())
        if progress is not None and visited % 128 == 0:
            progress(report("LIVE", "checking entire signed closed cover", len(stack)))
    if accepted != splits + 1 or visited != 2 * splits + 1:
        raise ArithmeticError("full binary-tree accounting failed")
    return report("PASS", "every leaf checked; full closed signed cover completed", 0)
