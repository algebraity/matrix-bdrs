"""Integer interval certificate for the BDRS velocity inequality.

For mean-zero real random variables a and b of ranges at most L, set
T = beta * E(K(b)-K(a)), where K(v)=quadratic*v^2+cubic*v^3.
The certificate gives

    E exp(a-(1+beta)*b) - exp(T) * E exp(a-b)
        >= margin * E(a*a+b*b).

The proof first removes the constant and linear terms. For a fixed
coordinate pair (a,b), T is between -V(a) and V(b), where V(x)
maximizes beta times the endpoint mixture of K over all intervals of
length L containing both x and zero. The same construction bounds
the mean of the positive part squared. The weighted pointwise ratio
to these upper bounds has mean at most one, so it can distribute
the constant SHIFT*(exp(T)-1)*T in the scalar inequality.
The four coordinate charts cover the square by a=r*A, b=r*B with
r in [0,L], one of A,B fixed at 1 or -1, and the other in [-1,1].
The interval expression is divided by r*r before evaluation.
"""

from functools import cache
from math import factorial, isqrt


UNIT = 1 << 48
MARGIN_DENOMINATOR = 1000


def rational(numerator, denominator=1):
    value = numerator * UNIT
    return value // denominator, -(-value // denominator)


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[1], a[1] - b[0]


def mul(a, b):
    products = [x * y for x in a for y in b]
    return min(products) // UNIT, -(-max(products) // UNIT)


def div(a, b):
    assert b[0] > 0
    lower = min(x * UNIT // y for x in a for y in b)
    upper = max(-(-x * UNIT // y) for x in a for y in b)
    return lower, upper


def absolute(x):
    low, high = x
    return max(0, low, -high), max(-low, high)


def square(x):
    nonnegative = absolute(x)
    return mul(nonnegative, nonnegative)


def sqrt(x):
    assert x[0] >= 0
    return isqrt(x[0] * UNIT), isqrt(x[1] * UNIT) + 1


ZERO = rational(0)
ONE = rational(1)
L = rational(443, 200)
BETA = rational(2123, 2500)
QUADRATIC = rational(5, 16)
CUBIC = div(mul(QUADRATIC, rational(381, 500)), mul(rational(3), L))
SHIFT = rational(34, 25)
MIX_A = rational(3, 125)
MIX_B = sub(ONE, MIX_A)
DENOMINATOR_PADDING = rational(1, 500)
HALF = rational(1, 2)
TWO = rational(2)
THREE = rational(3)
POSITIVE_SQUARE_PEAK = mul(rational(2, 3), L)
PEAK = mul(
    HALF,
    add(
        L,
        div(
            mul(CUBIC, square(L)),
            add(QUADRATIC, sqrt(add(square(QUADRATIC), mul(THREE, square(mul(CUBIC, L)))))),
        ),
    ),
)
MARGIN = rational(1, MARGIN_DENOMINATOR)


@cache
def series_at(x):
    # First enclose x/16. For all three series the degree-13
    # tail is at most 2*(7/16)^14/14!, which is below 2^-48.
    assert abs(x) <= 7 * UNIT
    assert 2 * UNIT * 7**14 < 16**14 * factorial(14)
    reduced = x // 16, -(-x // 16)
    exponential = first_integral = ONE
    second_integral = HALF
    term = ONE
    for i in range(1, 14):
        term = divide_integer(mul(reduced, term), i)
        integral_term = divide_integer(term, i + 1)
        exponential = add(exponential, term)
        first_integral = add(first_integral, integral_term)
        second_integral = add(second_integral, divide_integer(integral_term, i + 2))
    exponential = exponential[0] - 1, exponential[1] + 1
    first_integral = first_integral[0] - 1, first_integral[1] + 1
    second_integral = second_integral[0] - 1, second_integral[1] + 1
    for _ in range(4):
        second_integral = add(mul(HALF, second_integral), divide_integer(square(first_integral), 4))
        first_integral = mul(HALF, mul(first_integral, add(ONE, exponential)))
        exponential = square(exponential)
    return exponential, first_integral, second_integral


def divide_integer(interval, integer):
    return interval[0] // integer, -(-interval[1] // integer)


def series(x, shift=0):
    # For shift 0, 1, 2 these functions are exp(x),
    # integral_0^1 exp(tx) dt, integral_0^1 (1-t) exp(tx) dt.
    # They are increasing, so evaluation at the endpoints suffices.
    return series_at(x[0])[shift][0], series_at(x[1])[shift][1]


def minimum(a, b):
    return min(a[0], b[0]), min(a[1], b[1])


def maximum(a, b):
    return max(a[0], b[0]), max(a[1], b[1])


def maximizing_endpoint(x, peak):
    low = maximum(ZERO, x)
    high = minimum(L, add(L, x))
    return minimum(maximum(peak, low), high)


def maximum_kinetic(x):
    u = maximizing_endpoint(x, PEAK)
    shape = mul(u, sub(L, u))
    height = add(QUADRATIC, mul(CUBIC, sub(mul(TWO, u), L)))
    return maximum(ZERO, mul(BETA, mul(shape, height)))


def blend(lower, upper, fraction):
    # Both endpoints are truly ordered, and the interpolation parameter
    # lies in [0,1]. Evaluate extremal parameters as point intervals.
    def at(coordinate):
        t = coordinate, coordinate
        return add(mul(sub(ONE, t), lower), mul(t, upper))

    return at(fraction[0])[0], at(fraction[1])[1]


def scalar_lower_bound(radius, a, b, fraction):
    s = sub(a, b)
    z = sub(a, mul(add(ONE, BETA), b))
    original_a = mul(radius, a)
    original_b = mul(radius, b)
    va = maximum_kinetic(original_a)
    vb = maximum_kinetic(original_b)
    t = blend(sub(ZERO, va), vb, fraction)
    first = mul(square(z), series(mul(radius, z), 2))
    remainder = mul(square(s), series(mul(radius, s), 2))
    ka = mul(square(a), add(QUADRATIC, mul(CUBIC, original_a)))
    kb = mul(square(b), add(QUADRATIC, mul(CUBIC, original_b)))
    difference = mul(BETA, sub(kb, ka))
    weight = add(square(a), square(b))
    limits = add(
        mul(MIX_A, maximum_positive_square(original_a)),
        mul(MIX_B, maximum_positive_square(original_b)),
    )
    positive_weights = add(
        mul(MIX_A, square(maximum(ZERO, a))),
        mul(MIX_B, square(maximum(ZERO, b))),
    )
    distributed_shift = mul(SHIFT, div(positive_weights, add(limits, DENOMINATOR_PADDING)))
    first = sub(first, mul(MARGIN, weight))

    def evaluate(argument):
        f = series(argument, 1)
        second = mul(series(argument), remainder)
        third = mul(difference, mul(f, add(ONE, mul(SHIFT, argument))))
        correction = mul(distributed_shift, mul(square(argument), f))
        return add(sub(sub(first, second), third), correction)[0]

    direct = evaluate(t)
    if direct >= 0:
        return direct

    # A scalar function with second derivative <= M lies at least
    # min(endpoint values)-M*width^2/8 over an interval of this width.
    # This adds a tighter check in the interpolation coordinate.
    exp_t = series(t)
    nonnegative_difference = maximum(ZERO, sub(ZERO, difference))
    upper_curvature = add(
        mul(
            nonnegative_difference,
            add(divide_integer(maximum(ONE, exp_t), 3), mul(SHIFT, exp_t)),
        ),
        mul(distributed_shift, mul(exp_t, add(TWO, t))),
    )
    fraction_width = fraction[1] - fraction[0]
    span = mul((fraction_width, fraction_width), add(va, vb))
    correction = divide_integer(mul(upper_curvature, square(span)), 8)[1]
    left = evaluate(blend(sub(ZERO, va), vb, (fraction[0], fraction[0])))
    right = evaluate(blend(sub(ZERO, va), vb, (fraction[1], fraction[1])))
    return max(direct, min(left, right) - correction)


def maximum_positive_square(x):
    u = maximizing_endpoint(x, POSITIVE_SQUARE_PEAK)
    return maximum(ZERO, div(mul(square(u), sub(L, u)), L))


def cover_chart(fixed_a, sign):
    fixed = rational(sign)
    pending = [((0, L[1]), (-UNIT, UNIT), (0, UNIT))]
    accepted = 0
    while pending:
        cell = pending.pop()
        radius, coordinate, fraction = cell
        a, b = (fixed, coordinate) if fixed_a else (coordinate, fixed)
        if scalar_lower_bound(radius, a, b, fraction) >= 0:
            accepted += 1
            continue
        widths = [upper - lower for lower, upper in cell]
        widths[2] //= 7
        dimension = max(range(3), key=widths.__getitem__)
        if widths[dimension] <= UNIT // 2**17:
            raise ValueError((fixed_a, sign, cell))
        lo, hi = cell[dimension]
        midpoint = (lo + hi) // 2
        for bracket in ((lo, midpoint), (midpoint, hi)):
            pending.append(cell[:dimension] + (bracket,) + cell[dimension + 1:])
    return accepted


def check_cross_ratio():
    assert mul(mul(THREE, CUBIC), L)[1] < QUADRATIC[0]
    root = sqrt(rational(43))
    tau = div(sub(root, ONE), add(root, ONE))
    kappa = square(tau)
    assert mul(kappa, add(ONE, BETA))[1] < UNIT
    exponential = series(mul(L, rational(1, 2)))
    tanh_squared = square(div(sub(exponential, ONE), add(exponential, ONE)))
    comparison = div(
        add(ONE, mul(rational(3), tanh_squared)),
        add(rational(3), tanh_squared),
    )
    assert kappa[1] < comparison[0]


def main():
    check_cross_ratio()
    total = 0
    for fixed_a in (False, True):
        for sign in (-1, 1):
            count = cover_chart(fixed_a, sign)
            total += count
            print(fixed_a, sign, count, flush=True)
            series_at.cache_clear()
    print(f"All {total} cells passed, with margin 1/{MARGIN_DENOMINATOR}.")


if __name__ == "__main__":
    main()
