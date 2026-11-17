"""Literal positive-profile states and their anchored LOG-Jacobian product.

Use only after the caller has validated the source box's positive bounds,
the anchor, and global profile invariance. No cell or cover is evaluated
on import. The factored OLD-block identity is ADAPTIVE_COVER_ROUTE (5).
"""

from dyadic import DyadicContext, Interval

GRAPH_VERSION = "probability_and_profile_caps_factored_v1"


def interval_sum(ctx: DyadicContext, terms) -> Interval:
    result = ctx.zero
    for term in terms:
        result = ctx.add(result, term)
    return result


def companion_product(ctx: DyadicContext, block: list[list[Interval]],
                      old_product: list[list[Interval]]) -> list[list[Interval]]:
    """Return [[2B,-B],[I,0]] times W, retaining both OLD row blocks."""
    k = len(block)
    if k < 1 or any(len(row) != k for row in block):
        raise ValueError("a nonempty square anchored block is required")
    if len(old_product) != 2 * k or any(len(row) != 2 * k for row in old_product):
        raise ValueError("wrong companion-product dimensions")
    differences = [[ctx.sub(ctx.scale_int(2, old_product[h][j]),
                            old_product[k + h][j])
                    for j in range(2 * k)] for h in range(k)]
    new_top = [[interval_sum(ctx, (ctx.mul(block[i][h], differences[h][j])
                                  for h in range(k)))
                for j in range(2 * k)] for i in range(k)]
    return new_top + [row[:] for row in old_product[:k]]


def return_log_jacobian(
    ctx: DyadicContext,
    kernel: list[list[Interval]],
    row_weights: list[Interval],
    column_weights: list[Interval],
    current: list[Interval],
    previous: list[Interval],
    proven_profile_range: list[Interval],
    anchor: int,
    iterate_length: int,
) -> list[list[Interval]]:
    """Enclose D(F**M) on one validated source rectangle.

    Every division keeps the positive-lower-bound guard. Probability
    intersections use the finite pi/alpha/P identities. State intersections
    use output bounds already proved by the caller for the whole source box.
    """
    m = len(kernel)
    n = len(column_weights)
    if m < 1 or n < 2 or len(row_weights) != m:
        raise ValueError("wrong matrix/weight dimensions")
    if any(len(row) != n for row in kernel):
        raise ValueError("ragged kernel")
    if any(len(values) != n for values in (current, previous, proven_profile_range)):
        raise ValueError("wrong profile dimensions")
    if type(anchor) is not int or not 0 <= anchor < n:
        raise ValueError("invalid anchor")
    if type(iterate_length) is not int or iterate_length < 1:
        raise ValueError("a positive iterate length is required")
    if any(values[anchor] != ctx.one
           for values in (current, previous, proven_profile_range)):
        raise ValueError("the actual anchor must remain exactly one")

    free = [j for j in range(n) if j != anchor]
    k = n - 1
    product = [[ctx.one if i == j else ctx.zero for j in range(2 * k)]
               for i in range(2 * k)]
    column_ratios = [ctx.one if j == anchor
                     else ctx.div(column_weights[j], column_weights[anchor])
                     for j in range(n)]
    u, v = current[:], previous[:]

    for step in range(iterate_length):
        extrapolated = [ctx.one if j == anchor else ctx.div(ctx.mul(u[j], u[j]), v[j])
                        for j in range(n)]
        weighted = [[ctx.mul(kernel[i][j], extrapolated[j]) for j in range(n)]
                    for i in range(m)]
        row_sums = [interval_sum(ctx, row) for row in weighted]
        pi = [[ctx.probability(ctx.div(weighted[i][j], row_sums[i]))
               for j in range(n)] for i in range(m)]
        row_times_pi = [[ctx.mul(row_weights[i], pi[i][j]) for j in range(n)]
                        for i in range(m)]
        nu = [interval_sum(ctx, (row_times_pi[i][j] for i in range(m)))
              for j in range(n)]
        alpha = [[ctx.probability(ctx.div(row_times_pi[i][j], nu[j]))
                  for j in range(n)] for i in range(m)]
        ordinary = [[ctx.probability(interval_sum(
            ctx, (ctx.mul(alpha[i][j], pi[i][h]) for i in range(m))))
                     for h in range(n)] for j in range(n)]
        anchored = [[ctx.sub(ordinary[j][h], ordinary[anchor][h])
                     for h in free] for j in free]
        product = companion_product(ctx, anchored, product)

        # Only M-1 profile updates are needed for the M ordered factors.
        if step + 1 < iterate_length:
            new_u = []
            for j in range(n):
                if j == anchor:
                    new_u.append(ctx.one)
                else:
                    value = ctx.mul(ctx.mul(column_ratios[j], extrapolated[j]),
                                    ctx.div(nu[anchor], nu[j]))
                    new_u.append(ctx.intersect(value, proven_profile_range[j]))
            v, u = u, new_u
    return product
