"""Independent exact cofactor/physical controls; no complete-cover claim."""

from datetime import datetime, timezone
from fractions import Fraction as Q
from itertools import combinations, product
import json

from check_signed_graph import physical_return
from cofactor_graph import (calibration_minors, cofactor_centered_stage,
                            quotient_partials, return_ordinary_jacobian)
from dyadic import DyadicContext, IntervalGuardError


def contains(ctx, interval, value):
    lo, hi = ctx.exact_endpoints(interval)
    if not lo <= value <= hi:
        raise AssertionError((str(lo), str(value), str(hi)))


def direct_quotient_derivative(kernel, r, z):
    """Differentiate raw D sums; no paired minors or eta identities."""
    m = [sum((row[j] * z[j] for j in range(3)), Q(0)) for row in kernel]
    d = [sum((r[i] * kernel[i][j] / m[i] for i in range(len(r))), Q(0))
         for j in range(3)]
    derivative = []
    for h in range(3):
        d0 = -sum((r[i] * kernel[i][0] * kernel[i][h] / m[i] ** 2
                   for i in range(len(r))), Q(0))
        d2 = -sum((r[i] * kernel[i][2] * kernel[i][h] / m[i] ** 2
                   for i in range(len(r))), Q(0))
        derivative.append((d[2] * d0 - d[0] * d2) / d[2] ** 2)
    return derivative


def literal_kernel(diagonal):
    rows = [[Q(1), Q(11, 2), Q(10)], [Q(11, 2)] * 3,
            [Q(10), Q(11, 2), Q(1)]]
    for i in range(3):
        rows[i][i] += diagonal[i]
    return rows


def main():
    started = datetime.now(timezone.utc).isoformat()
    generic = [
        ([[Q(2), Q(3), Q(5)]], [Q(2)], [Q(2), Q(3), Q(1)]),
        ([[Q(1), Q(7), Q(2)], [Q(4), Q(3), Q(9)]],
         [Q(2), Q(5)], [Q(2, 3), Q(3, 2), Q(5, 4)]),
        ([[Q(4), Q(1), Q(1)], [Q(1), Q(2), Q(1)], [Q(4), Q(3), Q(1)]],
         [Q(1), Q(2), Q(4)], [Q(7, 5), Q(3, 4), Q(2)]),
        ([[Q(2), Q(3), Q(5)], [Q(7), Q(2), Q(3)],
          [Q(4), Q(6), Q(9)], [Q(5), Q(8), Q(1)]],
         [Q(3), Q(1), Q(2), Q(5)], [Q(4, 3), Q(5, 7), Q(1)]),
    ]
    generic_checks = 0
    for kernel, weights, z in generic:
        expected = direct_quotient_derivative(kernel, weights, z)
        for reverse in (False, True):
            k, r = (kernel[::-1], weights[::-1]) if reverse else (kernel, weights)
            if direct_quotient_derivative(k, r, z) != expected:
                raise AssertionError("raw quotient changed under row reorder")
            for bits in (64, 128):
                ctx = DyadicContext(bits)
                enclosed = quotient_partials(ctx, [[ctx.from_fraction(x) for x in row] for row in k],
                                              list(map(ctx.from_fraction, r)),
                                              list(map(ctx.from_fraction, z)))
                for interval, value in zip(enclosed, expected):
                    contains(ctx, interval, value)
                generic_checks += 1

    ctx = DyadicContext(128)
    minor_checks = 0
    for diagonal in product((Q(0), Q(1, 2)), repeat=3):
        kernel = literal_kernel(diagonal)
        enclosed = calibration_minors(ctx, list(map(ctx.from_fraction, diagonal)))
        for index, (i, l) in enumerate(combinations(range(3), 2)):
            a = kernel[i][0] * kernel[l][2] - kernel[l][0] * kernel[i][2]
            m01 = kernel[i][0] * kernel[l][1] - kernel[l][0] * kernel[i][1]
            contains(ctx, enclosed[index][0], a)
            contains(ctx, enclosed[index][1], m01)
            minor_checks += 2
    regression = calibration_minors(ctx, [ctx.zero, ctx.from_fraction(Q(1, 2)), ctx.zero])
    if ctx.exact_endpoints(regression[2][0]) != (Q(-99, 2), Q(-99, 2)):
        raise AssertionError("A12 erroneously depends on d1")
    base = literal_kernel([Q(0)] * 3)
    cancelled = quotient_partials(ctx, [[ctx.from_fraction(x) for x in row] for row in base],
                                  [ctx.one] * 3, list(map(ctx.from_fraction, [Q(1), Q(7, 5), Q(1)])),
                                  eta=[ctx.zero] * 3,
                                  minors=calibration_minors(ctx, [ctx.zero] * 3))
    if cancelled[1] != ctx.zero:
        raise AssertionError("exact eta=0,z0=z2 cancellation lost")

    cases = [
        ([Q(0)] * 3, [Q(1, 2), Q(1, 32), Q(3, 2), Q(-1, 16)], Q(1, 4)),
        ([Q(0), Q(1, 2), Q(0)], [Q(3, 4), Q(-1, 8), Q(5, 4), Q(1, 4)], Q(1, 2)),
        ([Q(1, 32), Q(1, 64), Q(3, 64)], [Q(1, 4), Q(-1, 64), Q(2), Q(1, 32)], Q(1, 16)),
    ]
    product_checks = 0
    for diagonal, state, delta in cases:
        for length in (1, 2, 3):
            _, expected = physical_return(diagonal, state, length)
            for bits in (64, 128):
                ctx = DyadicContext(bits)
                enclosed = return_ordinary_jacobian(
                    ctx, list(map(ctx.from_fraction, diagonal)), list(map(ctx.from_fraction, state)),
                    [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)], length)
                for i in range(4):
                    for j in range(4):
                        contains(ctx, enclosed[i][j], expected[i][j])
                product_checks += 1

    ctx = DyadicContext(32)
    scale, delta = ctx.scale, Q(1, 1 << 20)
    uncertain = [(Q(0), delta), (delta / 4, delta), (Q(0), delta / 2)]
    p = [ctx.from_bounds(*item) for item in uncertain]
    y = [(scale + 1, scale + 4), (-101, -98), (scale - 3, scale + 2), (-2, 3)]
    output, derivative = cofactor_centered_stage(
        ctx, p, y, [ctx.from_bounds(Q(1, 10), Q(10)), ctx.from_bounds(-delta, delta)])
    vertex_checks = 0
    for diagonal in product(*uncertain):
        for vertex in product(*y):
            values, jacobian = physical_return(diagonal, [Q(a, scale) for a in vertex], 1)
            for i in range(4):
                contains(ctx, output[i], values[i])
                for j in range(4):
                    contains(ctx, derivative[i][j], jacobian[i][j])
            vertex_checks += 1
    if output[2:] != y[:2]:
        raise AssertionError("cofactor state did not copy OLD current")
    try:
        low = DyadicContext(0)
        quotient_partials(low, [[low.from_fraction(Q(4096))] * 3], [low.one], [low.one] * 3)
    except IntervalGuardError:
        pass
    else:
        raise AssertionError("coarse unproved positive denominator bypassed")
    print(json.dumps({"status": "PASS EXACT COFACTOR AND PHYSICAL CONTROLS ONLY",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "generic_quotient_cases": generic_checks, "generic_derivative_entries": 3 * generic_checks,
                      "calibration_minor_entries": minor_checks,
                      "A12_d1_regression": True, "exact_midpoint_column_cancellation": True,
                      "ordered_physical_product_cases": product_checks,
                      "ordered_physical_product_entries": 16 * product_checks,
                      "uncertain_parameter_and_signed_state_vertices": vertex_checks,
                      "coarse_positive_guard_rejection": True,
                      "complete_cover_evaluated": False, "actual_global_instance": False}, indent=2))


if __name__ == "__main__":
    main()
