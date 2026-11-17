"""Validated recipes and deterministic complete binary interval covers.

The mathematical sources are MATH_SOURCE_MANIFEST.json. Import is inert:
no matrix trajectory, cell or cover is evaluated until check_cover is called.
"""

from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
import re
import time

from dyadic import DyadicContext, IntervalGuardError
from interval_graph import GRAPH_VERSION, return_log_jacobian

METHOD = "dyadic_log_jacobian_infinity"
COVER_METHOD = "deterministic_relative_midpoint_binary_v1"
COORDINATE_ORDER = "kernel_row_major,row_weights,column_weights,current_nonanchor,previous_nonanchor"
_RATIONAL = re.compile(r"[+-]?[0-9]+(?:/[1-9][0-9]*)?\Z")
_KEYS = {"schema_version", "method", "expression_graph", "cover_method",
         "coordinate_order", "shape", "anchor", "precision_bits",
         "iterate_length", "max_depth", "contraction", "kernel_bounds",
         "row_weight_bounds", "column_weight_bounds", "profile_bounds"}
Bounds = tuple[Fraction, Fraction]


class InvalidRecipe(ValueError):
    pass


def integer(value, minimum, label):
    if type(value) is not int or value < minimum:
        raise InvalidRecipe(f"{label}: expected integer >= {minimum}")
    return value


def rational(value):
    if type(value) is not str or _RATIONAL.fullmatch(value) is None:
        raise InvalidRecipe("endpoints must be exact integer/fraction strings")
    return Fraction(value)


def positive_bounds(value) -> Bounds:
    if type(value) is not list or len(value) != 2:
        raise InvalidRecipe("expected two endpoint strings")
    lower, upper = map(rational, value)
    if not 0 < lower <= upper:
        raise InvalidRecipe("source endpoints must be ordered and strictly positive")
    return lower, upper


def bounds_vector(value, length):
    if type(value) is not list or len(value) != length:
        raise InvalidRecipe("wrong bounds-vector dimension")
    return tuple(positive_bounds(entry) for entry in value)


@dataclass(frozen=True)
class Recipe:
    m: int
    n: int
    anchor: int
    bits: int
    iterate_length: int
    max_depth: int
    profile: tuple[Bounds, ...]
    root_box: tuple[Bounds, ...]

    @property
    def free_columns(self):
        return tuple(j for j in range(self.n) if j != self.anchor)

    @classmethod
    def from_payload(cls, payload):
        if type(payload) is not dict or set(payload) != _KEYS:
            raise InvalidRecipe("require exactly the declared schema fields")
        if type(payload["schema_version"]) is not int or payload["schema_version"] != 1:
            raise InvalidRecipe("schema_version must be integer 1")
        for key, expected in (("method", METHOD), ("expression_graph", GRAPH_VERSION),
                              ("cover_method", COVER_METHOD),
                              ("coordinate_order", COORDINATE_ORDER), ("contraction", "1/2")):
            if payload[key] != expected:
                raise InvalidRecipe(f"unsupported {key}")
        shape = payload["shape"]
        if type(shape) is not list or len(shape) != 2:
            raise InvalidRecipe("shape must be [m,n]")
        m, n = integer(shape[0], 1, "rows"), integer(shape[1], 2, "columns")
        anchor = integer(payload["anchor"], 0, "anchor")
        if anchor >= n:
            raise InvalidRecipe("anchor outside column type")
        bits = integer(payload["precision_bits"], 0, "precision")
        steps = integer(payload["iterate_length"], 1, "iterate length")
        depth = integer(payload["max_depth"], 0, "maximum depth")
        raw_kernel = payload["kernel_bounds"]
        if type(raw_kernel) is not list or len(raw_kernel) != m:
            raise InvalidRecipe("wrong kernel row dimension")
        kernel = tuple(bounds_vector(row, n) for row in raw_kernel)
        r = bounds_vector(payload["row_weight_bounds"], m)
        c = bounds_vector(payload["column_weight_bounds"], n)
        profile = bounds_vector(payload["profile_bounds"], n)
        if profile[anchor] != (Fraction(1), Fraction(1)):
            raise InvalidRecipe("profile anchor must be exactly {1}")
        for j in range(n):
            if j == anchor:
                continue
            lo, hi = profile[j]
            for i in range(m):
                if lo * c[anchor][1] * kernel[i][j][1] > c[j][0] * kernel[i][anchor][0]:
                    raise InvalidRecipe("global lower profile bound not proved")
                if hi * c[anchor][0] * kernel[i][j][0] < c[j][1] * kernel[i][anchor][1]:
                    raise InvalidRecipe("global upper profile bound not proved")
        free = tuple(j for j in range(n) if j != anchor)
        root_box = tuple(entry for row in kernel for entry in row) + r + c
        root_box += tuple(profile[j] for j in free) * 2
        return cls(m, n, anchor, bits, steps, depth, profile, root_box)


def evaluate_cell(recipe: Recipe, ctx: DyadicContext, source_box):
    """Caller supplies only a root descendant, never an external leaf claim."""
    entries = [ctx.from_bounds(*entry) for entry in source_box]
    cursor = recipe.m * recipe.n
    kernel = [entries[i * recipe.n:(i + 1) * recipe.n] for i in range(recipe.m)]
    r = entries[cursor:cursor + recipe.m]
    cursor += recipe.m
    c = entries[cursor:cursor + recipe.n]
    cursor += recipe.n
    u, v = [ctx.one] * recipe.n, [ctx.one] * recipe.n
    for j in recipe.free_columns:
        u[j] = entries[cursor]
        cursor += 1
    for j in recipe.free_columns:
        v[j] = entries[cursor]
        cursor += 1
    if cursor != len(entries):
        raise ValueError("internal source-coordinate mismatch")
    profile = [ctx.from_bounds(*entry) for entry in recipe.profile]
    matrix = return_log_jacobian(ctx, kernel, r, c, u, v, profile,
                                recipe.anchor, recipe.iterate_length)
    return ctx.row_norm_upper(matrix)


def split_coordinate(source_box):
    """First maximal h/l-1, compared exactly without floating logarithms."""
    best = None
    for index, (lo, hi) in enumerate(source_box):
        if lo == hi:
            continue
        if best is None or hi * source_box[best][0] > source_box[best][1] * lo:
            best = index
    return best


def check_cover(recipe: Recipe, node_budget=None, time_budget_seconds=None,
                progress=None):
    if node_budget is not None:
        integer(node_budget, 1, "node budget")
    if time_budget_seconds is not None:
        integer(time_budget_seconds, 1, "time budget seconds")
    ctx = DyadicContext(recipe.bits)
    stack = [(recipe.root_box, 0)]
    visited = accepted = splits = deepest = 0
    peak_pending = 1
    worst_accepted = 0
    digest = sha256()
    started = time.monotonic()

    def report(status, reason, outstanding):
        return {"status": status, "reason": reason, "nodes_evaluated": visited,
                "accepted_leaves": accepted, "split_nodes": splits,
                "deepest_evaluated_node": deepest, "peak_pending_nodes": peak_pending,
                "unresolved_nodes": outstanding,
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
        source_box, depth = stack.pop()
        visited += 1
        deepest = max(deepest, depth)
        try:
            norm = evaluate_cell(recipe, ctx, source_box)
            passes = 2 * norm <= ctx.scale
            guard_reason = None
        except IntervalGuardError as error:
            passes = False
            guard_reason = str(error)
        if passes:
            accepted += 1
            worst_accepted = max(worst_accepted, norm)
            digest.update(f"P{depth}:{norm};".encode())
        else:
            if depth >= recipe.max_depth:
                return report("INCONCLUSIVE", guard_reason or "maximum depth", len(stack) + 1)
            axis = split_coordinate(source_box)
            if axis is None:
                return report("INCONCLUSIVE", guard_reason or "no nondegenerate input", len(stack) + 1)
            lo, hi = source_box[axis]
            midpoint = (lo + hi) / 2
            if not lo < midpoint < hi:
                raise ArithmeticError("exact rational midpoint failed")
            left, right = list(source_box), list(source_box)
            left[axis], right[axis] = (lo, midpoint), (midpoint, hi)
            # Both closed children are present; left is visited first.
            stack.append((tuple(right), depth + 1))
            stack.append((tuple(left), depth + 1))
            splits += 1
            peak_pending = max(peak_pending, len(stack))
            digest.update(f"S{depth}:{axis};".encode())
        if progress is not None and visited % 128 == 0:
            progress(report("LIVE", "checking complete binary cover", len(stack)))

    if accepted != splits + 1 or visited != 2 * splits + 1:
        raise ArithmeticError("full finite binary-tree accounting failed")
    return report("PASS", "every leaf checked; full closed cover completed", 0)
