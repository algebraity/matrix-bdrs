"""Actual ordinary derivative in the signed inverse-profile chart.

SIGNED_RESIDUAL_CHART equations (8)--(12). All four state coordinates
are retained. Import is inert; callers validate source geometry first.
"""

from fractions import Fraction

from dyadic import DyadicContext, Interval, IntervalGuardError, ceil_div
from interval_graph import interval_sum

GRAPH_VERSION = "signed_residual_ordinary_centered_state_v1"
BASE = ((Fraction(1), Fraction(11, 2), Fraction(10)),
        (Fraction(11, 2), Fraction(11, 2), Fraction(11, 2)),
        (Fraction(10), Fraction(11, 2), Fraction(1)))


def natural_stage(ctx: DyadicContext, diagonal: list[Interval],
                  state: list[Interval], proven_range: list[Interval],
                  derivatives: bool = True):
    """Enclose the SAME physical update and ordinary state Jacobian.

    The caller proves that diagonal is nonnegative and <=delta<=1/2,
    and that proven_range is ([1/10,10],[-delta,delta]). Its global
    output property applies to EVERY positive chart-domain input.
    """
    if len(diagonal) != 3 or len(state) != 4 or len(proven_range) != 2:
        raise ValueError("signed chart needs three parameters and four states")
    x, e, y, f = state
    half = ctx.from_fraction(Fraction(1, 2))
    s = ctx.add(ctx.mul(half, ctx.add(x, ctx.one)), e)
    t = ctx.add(ctx.mul(half, ctx.add(y, ctx.one)), f)
    if min(x[0], y[0], s[0], t[0]) <= 0:
        raise IntervalGuardError("nonpositive chart x/y/s/t lower endpoint")
    kernel = [[ctx.add(ctx.from_fraction(BASE[i][j]), diagonal[i]) if i == j
               else ctx.from_fraction(BASE[i][j]) for j in range(3)]
              for i in range(3)]
    eta = [ctx.neg(ctx.mul(half, diagonal[0])), diagonal[1],
           ctx.neg(ctx.mul(half, diagonal[2]))]
    x2, s2 = ctx.mul(x, x), ctx.mul(s, s)
    z = [ctx.div(y, x2), ctx.div(t, s2), ctx.one]
    masses = [interval_sum(ctx, (ctx.mul(kernel[i][j], z[j]) for j in range(3)))
              for i in range(3)]
    weights = [ctx.inv(mass) for mass in masses]
    d0 = interval_sum(ctx, (ctx.mul(kernel[i][0], weights[i]) for i in range(3)))
    d2 = interval_sum(ctx, (ctx.mul(kernel[i][2], weights[i]) for i in range(3)))
    numerator = interval_sum(ctx, (ctx.mul(eta[i], weights[i]) for i in range(3)))
    new_x = ctx.intersect(ctx.div(d0, d2), proven_range[0])
    new_e = ctx.intersect(ctx.div(numerator, d2), proven_range[1])
    output = [new_x, new_e, x, e]
    if not derivatives:
        return output, None

    # Exact derivatives (9), with parameters held fixed throughout.
    x3, s3 = ctx.mul(x2, x), ctx.mul(s2, s)
    dz0 = [ctx.scale_int(-2, ctx.div(y, x3)), ctx.zero,
           ctx.inv(x2), ctx.zero]
    dz1 = [ctx.neg(ctx.div(t, s3)), ctx.scale_int(-2, ctx.div(t, s3)),
           ctx.mul(half, ctx.inv(s2)), ctx.inv(s2)]
    dw = [[ctx.neg(ctx.mul(ctx.mul(weights[i], weights[i]),
                          ctx.add(ctx.mul(kernel[i][0], dz0[h]),
                                  ctx.mul(kernel[i][1], dz1[h]))))
           for h in range(4)] for i in range(3)]
    dd0 = [interval_sum(ctx, (ctx.mul(kernel[i][0], dw[i][h]) for i in range(3)))
           for h in range(4)]
    dd2 = [interval_sum(ctx, (ctx.mul(kernel[i][2], dw[i][h]) for i in range(3)))
           for h in range(4)]
    dn = [interval_sum(ctx, (ctx.mul(eta[i], dw[i][h]) for i in range(3)))
          for h in range(4)]
    jacobian = [[ctx.div(ctx.sub(dd0[h], ctx.mul(new_x, dd2[h])), d2)
                 for h in range(4)],
                [ctx.div(ctx.sub(dn[h], ctx.mul(new_e, dd2[h])), d2)
                 for h in range(4)],
                [ctx.one, ctx.zero, ctx.zero, ctx.zero],
                [ctx.zero, ctx.one, ctx.zero, ctx.zero]]
    return output, jacobian


def signed_centers_and_offsets(state):
    """Exact p+1 midpoint controls, outward at p, including negative sums."""
    centers = [((lo + hi) // 2, ceil_div(lo + hi, 2)) for lo, hi in state]
    offsets = [((lo - hi) // 2, ceil_div(hi - lo, 2)) for lo, hi in state]
    return centers, offsets


def centered_stage(ctx: DyadicContext, diagonal, state, proven_range):
    """Enclose state more tightly; preserve OLD actual ordinary DG.

    The natural OLD derivative bounds the full physical rectangle.
    Center evaluation retains the SAME uncertain parameter box.
    Bottom output is copied from OLD current, never from new top.
    """
    natural, old_jacobian = natural_stage(ctx, diagonal, state, proven_range)
    centers, offsets = signed_centers_and_offsets(state)
    center_output, _ = natural_stage(ctx, diagonal, centers, proven_range,
                                     derivatives=False)
    refined = []
    for i in range(2):
        prediction = ctx.add(center_output[i], interval_sum(
            ctx, (ctx.mul(old_jacobian[i][h], offsets[h]) for h in range(4))))
        refined.append(ctx.intersect(ctx.intersect(natural[i], prediction), proven_range[i]))
    return refined + state[:2], old_jacobian


def ordinary_left_product(ctx: DyadicContext, jacobian, old_product):
    """Ordered ordinary DG*W; bottom rows copy the two OLD top rows.

    This is not the former logarithmic B-companion product. The top
    Jacobian rows contain all four ordinary signed-chart derivatives.
    """
    if any(len(matrix) != 4 or any(len(row) != 4 for row in matrix)
           for matrix in (jacobian, old_product)):
        raise ValueError("ordinary chart products must be four by four")
    if jacobian[2:] != [[ctx.one, ctx.zero, ctx.zero, ctx.zero],
                       [ctx.zero, ctx.one, ctx.zero, ctx.zero]]:
        raise ValueError("wrong actual chart lag derivative")
    top = [[interval_sum(ctx, (ctx.mul(jacobian[i][h], old_product[h][j])
                              for h in range(4)))
            for j in range(4)] for i in range(2)]
    return top + [row[:] for row in old_product[:2]]


def return_ordinary_jacobian(ctx: DyadicContext, diagonal, state,
                             proven_range, iterate_length):
    if type(iterate_length) is not int or iterate_length < 1:
        raise ValueError("positive actual iterate length required")
    product = [[ctx.one if i == j else ctx.zero for j in range(4)]
               for i in range(4)]
    current = state[:]
    for step in range(iterate_length):
        # The last derivative factor needs no NEXT-state or center evaluation.
        if step + 1 < iterate_length:
            output, jacobian = centered_stage(ctx, diagonal, current, proven_range)
        else:
            output, jacobian = natural_stage(ctx, diagonal, current, proven_range)
        product = ordinary_left_product(ctx, jacobian, product)
        if step + 1 < iterate_length:
            current = output
    return product
