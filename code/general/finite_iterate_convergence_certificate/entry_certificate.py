"""Complete signed-state coverage by entry into the proved local basin.

SIGNED_TERMINAL_ENTRY_ROUTE: stages0 through N, N STATE advances,
literal inward terminal comparisons, and no derivative RETURN product.
Imports are inert. All earlier frozen modules remain unchanged.
"""

from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
import time

from certificate import InvalidRecipe, integer
from dyadic import DyadicContext, IntervalGuardError
from signed_certificate import (METHOD as RETURN_METHOD, SignedRecipe,
                                ordered_bounds, split_coordinate)
from signed_graph import centered_stage

METHOD = "dyadic_signed_chart_terminal_entry"
TERMINAL = (Fraction(10000, 10001), Fraction(10001, 10000))
LOCAL_DELTA_CAP = Fraction(1, 32768)
_KEYS = {"schema_version", "method", "expression_graph", "cover_method",
         "coordinate_order", "shape", "anchor", "chart", "physical_targets",
         "precision_bits", "max_entry_steps", "max_depth", "delta",
         "parameter_bounds", "state_bounds", "split_scales", "terminal_interval",
         "local_delta_cap"}


@dataclass(frozen=True)
class EntryRecipe:
    source: SignedRecipe
    max_entry_steps: int

    @classmethod
    def from_payload(cls, payload):
        if type(payload) is not dict or set(payload) != _KEYS:
            raise InvalidRecipe("require exactly the terminal-entry schema fields")
        if payload["method"] != METHOD:
            raise InvalidRecipe("unsupported entry method")
        steps = integer(payload["max_entry_steps"], 0, "maximum entry steps")
        if ordered_bounds(payload["terminal_interval"]) != TERMINAL:
            raise InvalidRecipe("terminal interval must be the literal proved basin")
        if payload["local_delta_cap"] != "1/32768":
            raise InvalidRecipe("local parameter cap must be exactly2^-15")
        # Reuse ONLY the unchanged geometry/source validation. No derivative
        # product is evaluated: its dummy positive length is never used below.
        common = {key: value for key, value in payload.items()
                  if key not in {"max_entry_steps", "terminal_interval", "local_delta_cap"}}
        common.update(method=RETURN_METHOD, iterate_length=1, contraction="1/2")
        source = SignedRecipe.from_payload(common)
        if source.delta > LOCAL_DELTA_CAP:
            raise InvalidRecipe("source exceeds the proved LOCAL parameter cap")
        return cls(source, steps)


def interval_inside_terminal(ctx, value):
    """Containment in EXACT I, never in an outward-rounded larger basin."""
    lo, hi = value
    return 10001 * lo >= 10000 * ctx.scale and 10000 * hi <= 10001 * ctx.scale


def state_inside_terminal(ctx, state):
    if len(state) != 4:
        raise ValueError("all four signed state coordinates required")
    x, e, y, f = state
    half = ctx.from_fraction(Fraction(1, 2))
    s = ctx.add(ctx.mul(half, ctx.add(x, ctx.one)), e)
    t = ctx.add(ctx.mul(half, ctx.add(y, ctx.one)), f)
    return all(interval_inside_terminal(ctx, value) for value in (x, s, y, t))


def cell_entry_step(recipe, ctx, source_box):
    """Internal root descendant; return a certified entry UPPER bound or None."""
    if len(source_box) != 7:
        raise ValueError("all seven source coordinates required")
    values = [ctx.from_bounds(*bounds) for bounds in source_box]
    parameters, state = values[:3], values[3:]
    delta = recipe.source.delta
    proven = [ctx.from_bounds(Fraction(1, 10), Fraction(10)),
              ctx.from_bounds(-delta, delta)]
    for step in range(recipe.max_entry_steps + 1):
        if state_inside_terminal(ctx, state):
            return step
        if step < recipe.max_entry_steps:
            # Ordinary DG is used ONLY for the actual centered STATE bound.
            state, _ = centered_stage(ctx, parameters, state, proven)
    return None


def check_entry_cover(recipe, node_budget=None, time_budget_seconds=None, progress=None):
    if node_budget is not None:
        integer(node_budget, 1, "node budget")
    if time_budget_seconds is not None:
        integer(time_budget_seconds, 1, "time budget")
    source = recipe.source
    ctx = DyadicContext(source.bits)
    stack = [(source.root_box, 0)]
    visited = accepted = splits = deepest = maximum_entry = 0
    peak = 1
    digest = sha256()
    started = time.monotonic()

    def report(status, reason, unresolved):
        return {"status": status, "reason": reason, "nodes_evaluated": visited,
                "accepted_leaves": accepted, "split_nodes": splits,
                "deepest_evaluated_node": deepest, "peak_pending_nodes": peak,
                "unresolved_nodes": unresolved,
                "maximum_certified_entry_step": maximum_entry,
                "global_entry_upper_bound_after_two_step_absorption": maximum_entry + 2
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
            entry = cell_entry_step(recipe, ctx, cell)
            guard = None
        except IntervalGuardError as error:
            entry, guard = None, str(error)
        if entry is not None:
            accepted += 1
            maximum_entry = max(maximum_entry, entry)
            digest.update(f"P{depth}:{entry};".encode())
        else:
            if depth >= source.max_depth:
                return report("INCONCLUSIVE", guard or "maximum depth", len(stack) + 1)
            axis = split_coordinate(cell, source.scales)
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
            progress(report("LIVE", "checking complete signed terminal-entry cover", len(stack)))
    if accepted != splits + 1 or visited != 2 * splits + 1:
        raise ArithmeticError("full binary-tree accounting failed")
    return report("PASS", "every leaf entered the proved SAME-parameter basin", 0)
