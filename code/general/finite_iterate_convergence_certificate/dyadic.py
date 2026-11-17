"""Integer-only outward intervals for the reviewed DYADIC_INFINITY_ROUTE.

An interval (lower, upper) means [lower / 2**bits, upper / 2**bits].
This module performs no search, trajectory, certificate check or I/O.
"""

from fractions import Fraction

Interval = tuple[int, int]


class IntervalGuardError(ArithmeticError):
    """An enclosure guard failed; this can never count as a certificate."""


def ceil_div(numerator: int, positive_denominator: int) -> int:
    if positive_denominator <= 0:
        raise ValueError("ceil_div requires a positive denominator")
    return -((-numerator) // positive_denominator)


class DyadicContext:
    """One fixed denominator and signed floor/ceil operations per candidate."""

    __slots__ = ("bits", "scale", "scale_squared", "zero", "one")

    def __init__(self, bits: int):
        if type(bits) is not int or bits < 0:
            raise ValueError("precision must be a nonnegative integer")
        self.bits = bits
        self.scale = 1 << bits
        self.scale_squared = self.scale * self.scale
        self.zero = (0, 0)
        self.one = (self.scale, self.scale)

    def from_fraction(self, value: Fraction) -> Interval:
        if type(value) is not Fraction:
            raise TypeError("use an exact Fraction")
        numerator = value.numerator * self.scale
        return (numerator // value.denominator,
                ceil_div(numerator, value.denominator))

    def from_bounds(self, lower: Fraction, upper: Fraction) -> Interval:
        if type(lower) is not Fraction or type(upper) is not Fraction:
            raise TypeError("use exact Fraction endpoints")
        if lower > upper:
            raise ValueError("reversed interval endpoints")
        return (self.from_fraction(lower)[0], self.from_fraction(upper)[1])

    @staticmethod
    def add(left: Interval, right: Interval) -> Interval:
        return (left[0] + right[0], left[1] + right[1])

    @staticmethod
    def neg(value: Interval) -> Interval:
        return (-value[1], -value[0])

    @staticmethod
    def sub(left: Interval, right: Interval) -> Interval:
        return (left[0] - right[1], left[1] - right[0])

    @staticmethod
    def scale_int(multiplier: int, value: Interval) -> Interval:
        if type(multiplier) is not int:
            raise TypeError("multiplier must be an integer")
        if multiplier >= 0:
            return (multiplier * value[0], multiplier * value[1])
        return (multiplier * value[1], multiplier * value[0])

    def mul(self, left: Interval, right: Interval) -> Interval:
        # These shortcuts are exact identities at the same denominator.
        if left == self.zero or right == self.zero:
            return self.zero
        if left == self.one:
            return right
        if right == self.one:
            return left
        endpoints = (left[0] * right[0], left[0] * right[1],
                     left[1] * right[0], left[1] * right[1])
        return (min(endpoints) // self.scale,
                ceil_div(max(endpoints), self.scale))

    def inv(self, value: Interval) -> Interval:
        if value[0] <= 0:
            raise IntervalGuardError("nonpositive reciprocal lower endpoint")
        return (self.scale_squared // value[1],
                ceil_div(self.scale_squared, value[0]))

    def div(self, numerator: Interval, denominator: Interval) -> Interval:
        # Keep the reciprocal guard even when the numerator happens to be zero.
        return self.mul(numerator, self.inv(denominator))

    @staticmethod
    def intersect(value: Interval, proven_range: Interval) -> Interval:
        lower = max(value[0], proven_range[0])
        upper = min(value[1], proven_range[1])
        if lower > upper:
            raise IntervalGuardError("empty enclosure intersection")
        return (lower, upper)

    def probability(self, value: Interval) -> Interval:
        return self.intersect(value, (0, self.scale))

    @staticmethod
    def max_abs(value: Interval) -> int:
        return max(abs(value[0]), abs(value[1]))

    def row_norm_upper(self, matrix: list[list[Interval]]) -> int:
        if not matrix or not matrix[0]:
            raise ValueError("a positive-dimensional matrix is required")
        width = len(matrix[0])
        if any(len(row) != width for row in matrix):
            raise ValueError("ragged matrix")
        return max(sum(self.max_abs(entry) for entry in row) for row in matrix)

    def norm_at_most_half(self, matrix: list[list[Interval]]) -> bool:
        return 2 * self.row_norm_upper(matrix) <= self.scale

    def exact_endpoints(self, value: Interval) -> tuple[Fraction, Fraction]:
        return Fraction(value[0], self.scale), Fraction(value[1], self.scale)
