"""Independent exact physical-map controls for the new signed chart.

Expected derivatives use Fraction automatic differentiation through
the original positive-profile map and inverse chart, including the
whole composition. Production eta/quotient/product formulas are not
used for expectations. These controls are not a convergence instance.
"""

from dataclasses import dataclass, replace
from datetime import datetime, timezone
from fractions import Fraction as Q
from itertools import product
import json

from certificate import InvalidRecipe
from dyadic import DyadicContext, IntervalGuardError
from signed_certificate import SignedRecipe, check_signed_cover, split_coordinate
from signed_graph import centered_stage, return_ordinary_jacobian


@dataclass(frozen=True)
class Dual:
    value: Q
    gradient: tuple[Q, ...]

    @staticmethod
    def lift(value):
        return value if isinstance(value, Dual) else Dual(Q(value), (Q(0),) * 4)

    def __add__(self, other):
        other = self.lift(other)
        return Dual(self.value + other.value,
                    tuple(a + b for a, b in zip(self.gradient, other.gradient)))

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.value, tuple(-a for a in self.gradient))

    def __sub__(self, other):
        return self + (-self.lift(other))

    def __rsub__(self, other):
        return self.lift(other) - self

    def __mul__(self, other):
        other = self.lift(other)
        return Dual(self.value * other.value,
                    tuple(self.value * b + other.value * a
                          for a, b in zip(self.gradient, other.gradient)))

    __rmul__ = __mul__

    def reciprocal(self):
        if self.value <= 0:
            raise ArithmeticError("physical control denominator must be positive")
        return Dual(1 / self.value,
                    tuple(-a / (self.value * self.value) for a in self.gradient))

    def __truediv__(self, other):
        return self * self.lift(other).reciprocal()

    def __rtruediv__(self, other):
        return self.lift(other) * self.reciprocal()


def physical_step(diagonal, state):
    """Literal original profile update, then inverse chart by subtraction."""
    kernel = [[Q(1), Q(11, 2), Q(10)], [Q(11, 2)] * 3,
              [Q(10), Q(11, 2), Q(1)]]
    for i in range(3):
        kernel[i][i] += diagonal[i]
    x, e, y, f = state
    current = [1 / x, 1 / ((x + 1) / 2 + e), Dual.lift(1)]
    previous = [1 / y, 1 / ((y + 1) / 2 + f), Dual.lift(1)]
    z = [current[j] * current[j] / previous[j] for j in range(3)]
    masses = [sum(kernel[i][j] * z[j] for j in range(3)) for i in range(3)]
    denominators = [sum(kernel[i][j] / masses[i] for i in range(3)) for j in range(3)]
    qnew = [denominators[2] / denominators[j] for j in range(3)]
    xnew = 1 / qnew[0]
    enew = 1 / qnew[1] - (xnew + 1) / 2
    return [xnew, enew, x, e]


def physical_return(diagonal, state, steps):
    values = [Dual(value, tuple(Q(i == j) for j in range(4)))
              for i, value in enumerate(state)]
    for _ in range(steps):
        values = physical_step(diagonal, values)
    return [item.value for item in values], [list(item.gradient) for item in values]


def contains(ctx, interval, value):
    lo, hi = ctx.exact_endpoints(interval)
    if not lo <= value <= hi:
        raise AssertionError((str(lo), str(value), str(hi)))


def main():
    from run_signed_candidate import target_payload

    started = datetime.now(timezone.utc).isoformat()
    cases = [
        ("rank2_signed", [Q(0)] * 3, [Q(1, 10), Q(-1, 8), Q(10), Q(1, 16)], Q(1, 4)),
        ("independent_diagonal", [Q(1, 16), Q(1, 8), Q(3, 16)],
         [Q(3, 4), Q(-1, 16), Q(5, 4), Q(1, 8)], Q(1, 4)),
        ("near_balanced", [Q(1, 32), Q(1, 64), Q(0)],
         [Q(1), Q(1, 64), Q(1), Q(-1, 96)], Q(1, 32)),
        ("signed_boundary", [Q(1, 2), Q(0), Q(1, 2)],
         [Q(1, 10), Q(-1, 2), Q(10), Q(1, 2)], Q(1, 2)),
    ]
    checks = []
    for name, diagonal, state, delta in cases:
        for length in (1, 2, 3):
            _, expected = physical_return(diagonal, state, length)
            for bits in (64, 128):
                ctx = DyadicContext(bits)
                enclosed = return_ordinary_jacobian(
                    ctx, list(map(ctx.from_fraction, diagonal)),
                    list(map(ctx.from_fraction, state)),
                    [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)], length)
                width = Q(0)
                for i in range(4):
                    for j in range(4):
                        contains(ctx, enclosed[i][j], expected[i][j])
                        lo, hi = ctx.exact_endpoints(enclosed[i][j])
                        width = max(width, hi - lo)
                if bits == 128 and not width < Q(1, 1 << 56):
                    raise AssertionError("point derivative intervals lost fine precision")
                checks.append({"case": name, "iterate_length": length,
                               "precision_bits": bits, "entries": 16,
                               "maximum_width": str(width)})

    ctx = DyadicContext(128)
    delta = Q(1, 32)
    uncertain = [(Q(0), Q(1, 128)), (Q(1, 64), Q(3, 128)),
                 (Q(1, 256), Q(5, 256))]
    point = [Q(1), Q(-1, 256), Q(3, 2), Q(1, 512)]
    proven = [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)]
    output, derivative = centered_stage(ctx, [ctx.from_bounds(*b) for b in uncertain],
                                         list(map(ctx.from_fraction, point)), proven)
    uncertain_checks = 0
    for diagonal in product(*uncertain):
        exact_state, exact_jacobian = physical_return(diagonal, point, 1)
        for i in range(4):
            contains(ctx, output[i], exact_state[i])
            for j in range(4):
                contains(ctx, derivative[i][j], exact_jacobian[i][j])
        uncertain_checks += 1
    if output[1][0] == output[1][1]:
        raise AssertionError("uncertain parameters were incorrectly centered")

    # Odd signed endpoints exercise negative midpoint sums and p+1 controls.
    ctx = DyadicContext(32)
    scale = ctx.scale
    state_box = [(scale + 1, scale + 4), (-101, -98),
                 (scale - 3, scale + 2), (-2, 3)]
    diagonal = [Q(1, 128), Q(1, 256), Q(0)]
    output, derivative = centered_stage(
        ctx, list(map(ctx.from_fraction, diagonal)), state_box,
        [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)])
    for vertex in product(*state_box):
        exact_state, exact_jacobian = physical_return(diagonal, [Q(a, scale) for a in vertex], 1)
        for i in range(4):
            contains(ctx, output[i], exact_state[i])
            for j in range(4):
                contains(ctx, derivative[i][j], exact_jacobian[i][j])
    if output[2:] != state_box[:2]:
        raise AssertionError("next previous state must copy OLD current")
    try:
        bad_state = list(map(ctx.from_fraction, [Q(1, 10), Q(-1), Q(1), Q(0)]))
        centered_stage(ctx, list(map(ctx.from_fraction, diagonal)), bad_state,
                       [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)])
    except IntervalGuardError:
        pass
    else:
        raise AssertionError("nonphysical chart denominator accepted")

    payload = target_payload(1, 64, 8, 0)
    recipe = SignedRecipe.from_payload(payload)
    depth_stop = check_signed_cover(recipe, 10, 10)
    node_stop = check_signed_cover(replace(recipe, max_depth=4), 1, 10)
    if (depth_stop["status"], depth_stop["unresolved_nodes"], depth_stop["accepted_leaves"]) != (
            "INCONCLUSIVE", 1, 0):
        raise AssertionError("depth exhaustion counted as a certificate")
    if (node_stop["status"], node_stop["unresolved_nodes"], node_stop["split_nodes"]) != (
            "INCONCLUSIVE", 2, 1):
        raise AssertionError("budget failure lost a closed child")
    bad_payload = dict(payload, state_bounds=payload["state_bounds"][:3])
    try:
        SignedRecipe.from_payload(bad_payload)
    except InvalidRecipe:
        pass
    else:
        raise AssertionError("a residual coordinate was omitted")
    axis = split_coordinate(((Q(-1), Q(1)), (Q(0), Q(1, 10))), (Q(1), Q(1, 100)))
    if axis != 1:
        raise AssertionError("signed weighted absolute split is wrong")
    print(json.dumps({"status": "PASS EXACT PHYSICAL SIGNED-CHART CONTROLS ONLY",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "point_product_checks": checks, "uncertain_parameter_vertices": uncertain_checks,
                      "signed_midpoint_state_vertices": 16, "positive_guard_rejection": True,
                      "closed_cover_failure_semantics": [depth_stop, node_stop],
                      "independent_full_composition_Fraction_AD": True,
                      "complete_passing_cover_evaluated": False,
                      "convergence_instance_claimed": False}, indent=2))


if __name__ == "__main__":
    main()
