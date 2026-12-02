"""Second exact ordinary derivative enclosure, using corrected proof16f498ee.

All previous sources remain immutable. No sign cap or old-bound fallback
is used. Import performs no evaluation. This module supplies a graph and
controls interface, not a new full-cover runner or certificate verdict.
"""

from fractions import Fraction as Q
from itertools import combinations

from dyadic import DyadicContext, IntervalGuardError
from interval_graph import interval_sum
from signed_graph import (BASE, natural_stage, ordinary_left_product,
                          signed_centers_and_offsets)

GRAPH_VERSION = "signed_cofactor_centered_v1_no_signcap_no_fallback"


def calibration_minors(ctx, diagonal):
    """Ordered pairs01,02,12; each contains(A,M01), from corrected(5)."""
    d0, d1, d2 = diagonal
    a = ctx.from_fraction(Q(-99, 2))
    b = ctx.from_fraction(Q(-99, 4))
    h = ctx.from_fraction(Q(11, 2))
    a01 = ctx.add(a, ctx.mul(h, d0))
    a02 = interval_sum(ctx, [ctx.from_fraction(Q(-99)), d0, d2, ctx.mul(d0, d2)])
    a12 = ctx.add(a, ctx.mul(h, d2))  # K12 is11/2; NO d1 term.
    m01 = interval_sum(ctx, [b, ctx.mul(h, d0), d1, ctx.mul(d0, d1)])
    m02 = ctx.add(a, ctx.mul(h, d0))
    m12 = ctx.sub(b, ctx.scale_int(10, d1))
    return [(a01, m01), (a02, m02), (a12, m12)]


def quotient_partials(ctx, kernel, row_weights, z, *, eta=None, minors=None):
    """Enclose all THREE bare-input partials of D0/D2.

    Optional eta/minors must enclose those of the SAME parameterized K.
    Calibration supplies the proved small-eta and expanded minor graph.
    Generic controls use the direct finite definitions, with arbitrary rows.
    Positive guards apply also at coarse precision; no zero is repaired.
    """
    rows = len(kernel)
    if rows < 1 or len(row_weights) != rows or len(z) != 3:
        raise ValueError("positive row count and exactly three columns required")
    if any(len(row) != 3 for row in kernel):
        raise ValueError("ragged three-column kernel")
    if any(value[0] <= 0 for value in z + row_weights + [v for row in kernel for v in row]):
        raise IntervalGuardError("unproved positive generic kernel/weight/input")
    half = ctx.from_fraction(Q(1, 2))
    if eta is None:
        eta = [ctx.sub(row[1], ctx.mul(half, ctx.add(row[0], row[2]))) for row in kernel]
    if len(eta) != rows:
        raise ValueError("wrong eta dimension")
    pairs = list(combinations(range(rows), 2))
    if minors is not None and len(minors) != len(pairs):
        raise ValueError("one minor pair per unordered row pair required")
    masses = [interval_sum(ctx, (ctx.mul(kernel[i][j], z[j]) for j in range(3)))
              for i in range(rows)]
    inverse = [ctx.inv(mass) for mass in masses]
    d2 = interval_sum(ctx, (ctx.mul(row_weights[i], ctx.mul(kernel[i][2], inverse[i]))
                           for i in range(rows)))
    inverse_d2 = ctx.inv(d2)
    inverse_d2_squared = ctx.mul(inverse_d2, inverse_d2)
    inverse_squared = [ctx.mul(value, value) for value in inverse]
    sums = [ctx.zero, ctx.zero, ctx.zero]
    for index, (i, l) in enumerate(pairs):
        if minors is None:
            a = ctx.sub(ctx.mul(kernel[i][0], kernel[l][2]),
                        ctx.mul(kernel[l][0], kernel[i][2]))
            m01 = ctx.sub(ctx.mul(kernel[i][0], kernel[l][1]),
                          ctx.mul(kernel[l][0], kernel[i][1]))
        else:
            a, m01 = minors[index]
        m10 = ctx.neg(m01)
        eta_correction = ctx.scale_int(2, ctx.sub(ctx.mul(kernel[l][1], eta[i]),
                                                 ctx.mul(kernel[i][1], eta[l])))
        m12 = ctx.sub(eta_correction, m10)
        b0 = ctx.add(ctx.mul(m01, z[1]), ctx.mul(a, z[2]))
        b1 = ctx.add(ctx.mul(m10, ctx.sub(z[0], z[2])), ctx.mul(eta_correction, z[2]))
        b2 = ctx.neg(ctx.add(ctx.mul(a, z[0]), ctx.mul(m12, z[1])))
        coefficient = ctx.mul(ctx.mul(row_weights[i], row_weights[l]),
                              ctx.mul(a, ctx.mul(inverse_d2_squared,
                                                 ctx.mul(inverse_squared[i], inverse_squared[l]))))
        for h, b in enumerate((b0, b1, b2)):
            sums[h] = ctx.add(sums[h], ctx.mul(coefficient, b))
    return [ctx.neg(value) for value in sums]


def refined_natural_stage(ctx, diagonal, state, proven_range):
    """Natural output and intersected OLD full-domain ordinary derivative."""
    output, derivative = natural_stage(ctx, diagonal, state, proven_range)
    x, e, y, f = state
    half = ctx.from_fraction(Q(1, 2))
    s = ctx.add(ctx.mul(half, ctx.add(x, ctx.one)), e)
    t = ctx.add(ctx.mul(half, ctx.add(y, ctx.one)), f)
    x2, s2 = ctx.mul(x, x), ctx.mul(s, s)
    x3, s3 = ctx.mul(x2, x), ctx.mul(s2, s)
    z = [ctx.div(y, x2), ctx.div(t, s2), ctx.one]
    kernel = [[ctx.add(ctx.from_fraction(BASE[i][j]), diagonal[i]) if i == j
               else ctx.from_fraction(BASE[i][j]) for j in range(3)] for i in range(3)]
    eta = [ctx.neg(ctx.mul(half, diagonal[0])), diagonal[1],
           ctx.neg(ctx.mul(half, diagonal[2]))]
    q0, q1, _ = quotient_partials(ctx, kernel, [ctx.one] * 3, z,
                                 eta=eta, minors=calibration_minors(ctx, diagonal))
    dz0 = [ctx.scale_int(-2, ctx.div(y, x3)), ctx.zero, ctx.inv(x2), ctx.zero]
    dz1 = [ctx.neg(ctx.div(t, s3)), ctx.scale_int(-2, ctx.div(t, s3)),
           ctx.mul(half, ctx.inv(s2)), ctx.inv(s2)]
    for h in range(4):
        extra = ctx.add(ctx.mul(q0, dz0[h]), ctx.mul(q1, dz1[h]))
        derivative[0][h] = ctx.intersect(derivative[0][h], extra)
    return output, derivative


def cofactor_centered_stage(ctx, diagonal, state, proven_range):
    output, old_derivative = refined_natural_stage(ctx, diagonal, state, proven_range)
    centers, offsets = signed_centers_and_offsets(state)
    center_output, _ = natural_stage(ctx, diagonal, centers, proven_range, derivatives=False)
    refined = []
    for i in range(2):
        prediction = ctx.add(center_output[i], interval_sum(
            ctx, (ctx.mul(old_derivative[i][h], offsets[h]) for h in range(4))))
        refined.append(ctx.intersect(ctx.intersect(output[i], prediction), proven_range[i]))
    return refined + state[:2], old_derivative


def return_ordinary_jacobian(ctx, diagonal, state, proven_range, iterate_length):
    if type(iterate_length) is not int or iterate_length < 1:
        raise ValueError("positive iterate length required")
    product = [[ctx.one if i == j else ctx.zero for j in range(4)] for i in range(4)]
    current = state[:]
    for step in range(iterate_length):
        if step + 1 < iterate_length:
            output, old_derivative = cofactor_centered_stage(ctx, diagonal, current, proven_range)
        else:
            output, old_derivative = refined_natural_stage(ctx, diagonal, current, proven_range)
        product = ordinary_left_product(ctx, old_derivative, product)
        if step + 1 < iterate_length:
            current = output
    return product
