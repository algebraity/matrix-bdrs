"""Exact independent Fraction controls for the dyadic arithmetic primitives.

These are arithmetic boundary/enclosure controls, not a matrix certificate.
Expected endpoints are computed as Fractions, without production rounding.
"""

from datetime import datetime, timezone
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path

from dyadic import DyadicContext, IntervalGuardError


def utc():
    return datetime.now(timezone.utc).isoformat()


def main():
    started = utc()
    counts = {name: 0 for name in
              ("rational_cast", "rational_bounds", "add", "sub", "neg", "integer_scale",
               "mul", "inv", "div", "intersection", "probability_clip", "rejected_guard",
               "norm_boundary")}

    for bits in (0, 1, 3, 17, 64, 128):
        ctx = DyadicContext(bits)
        unit = Fraction(1, ctx.scale)

        def contains(result, expected_low, expected_high, tight=False):
            low, high = ctx.exact_endpoints(result)
            assert low <= expected_low <= expected_high <= high
            if tight:
                assert expected_low - low < unit
                assert high - expected_high < unit

        for numerator in range(-7, 8):
            for denominator in range(1, 10):
                value = Fraction(numerator, denominator)
                contains(ctx.from_fraction(value), value, value, True)
                counts["rational_cast"] += 1
                upper = value + Fraction(abs(numerator) % 3, 7)
                contains(ctx.from_bounds(value, upper), value, upper, True)
                counts["rational_bounds"] += 1

        intervals = {(lo, hi) for lo in range(-3, 4) for hi in range(lo, 4)}
        intervals.update((ctx.zero, ctx.one, (-ctx.scale, ctx.scale),
                          (-ctx.scale, -ctx.scale),
                          (2 * ctx.scale, 3 * ctx.scale)))
        intervals = sorted(intervals)
        positive = [entry for entry in intervals if entry[0] > 0]
        for left in intervals:
            alo, ahi = (Fraction(value, ctx.scale) for value in left)
            contains(ctx.neg(left), -ahi, -alo, True)
            counts["neg"] += 1
            if max(alo, 0) <= min(ahi, 1):
                contains(ctx.probability(left), max(alo, 0), min(ahi, 1), True)
                counts["probability_clip"] += 1
            else:
                try:
                    ctx.probability(left)
                except IntervalGuardError:
                    counts["rejected_guard"] += 1
                else:
                    raise AssertionError("empty probability intersection was accepted")
            for multiplier in range(-3, 4):
                endpoints = [multiplier * alo, multiplier * ahi]
                contains(ctx.scale_int(multiplier, left), min(endpoints), max(endpoints), True)
                counts["integer_scale"] += 1
            for right in intervals:
                blo, bhi = (Fraction(value, ctx.scale) for value in right)
                contains(ctx.add(left, right), alo + blo, ahi + bhi, True)
                contains(ctx.sub(left, right), alo - bhi, ahi - blo, True)
                products = [a * b for a in (alo, ahi) for b in (blo, bhi)]
                contains(ctx.mul(left, right), min(products), max(products), True)
                counts["add"] += 1
                counts["sub"] += 1
                counts["mul"] += 1
                low, high = max(alo, blo), min(ahi, bhi)
                if low <= high:
                    contains(ctx.intersect(left, right), low, high, True)
                    counts["intersection"] += 1
                else:
                    try:
                        ctx.intersect(left, right)
                    except IntervalGuardError:
                        counts["rejected_guard"] += 1
                    else:
                        raise AssertionError("empty intersection was accepted")
            for right in positive:
                blo, bhi = (Fraction(value, ctx.scale) for value in right)
                quotients = [a / b for a in (alo, ahi) for b in (blo, bhi)]
                # Division rounds reciprocal and multiplication separately.
                contains(ctx.div(left, right), min(quotients), max(quotients))
                counts["div"] += 1
        for value in positive:
            lo, hi = (Fraction(endpoint, ctx.scale) for endpoint in value)
            contains(ctx.inv(value), 1 / hi, 1 / lo, True)
            counts["inv"] += 1
        for value in intervals:
            if value[0] <= 0:
                for numerator in (ctx.zero, ctx.one):
                    try:
                        ctx.div(numerator, value)
                    except IntervalGuardError:
                        counts["rejected_guard"] += 1
                    else:
                        raise AssertionError("reciprocal guard was skipped")
        for integer_bound in range(0, ctx.scale + 2 if bits < 4 else 4):
            matrix = [[(-integer_bound, integer_bound), ctx.zero],
                      [ctx.zero, ctx.zero]]
            assert ctx.norm_at_most_half(matrix) == (2 * integer_bound <= ctx.scale)
            counts["norm_boundary"] += 1
        for integer_bound in (ctx.scale // 2, ctx.scale // 2 + 1):
            assert ctx.norm_at_most_half([[(integer_bound, integer_bound)]]) == (
                2 * integer_bound <= ctx.scale)
            counts["norm_boundary"] += 1

    root = Path(__file__).resolve().parents[3]
    names = [Path(__file__).relative_to(root).as_posix(),
             "code/general/finite_iterate_convergence_certificate/dyadic.py",
             "proofs/general/finite_iterate_convergence_certificate/DYADIC_INFINITY_ROUTE.md"]
    report = {"status": "PASS ARITHMETIC CONTROLS ONLY", "started_utc": started,
              "stopped_utc": utc(), "precisions_bits": [0, 1, 3, 17, 64, 128],
              "counts": counts, "exact_fraction_comparisons": True,
              "source_hashes": {name: sha256((root / name).read_bytes()).hexdigest()
                                for name in names},
              "matrix_trajectory_or_certificate_evaluated": False,
              "solver_invoked": False}
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
