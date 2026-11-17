"""Independent exact point controls for the physical interval expression graph.

The expected Jacobian differentiates the raw column denominators directly,
without production pi/alpha probabilities or factored companion products.
This does not evaluate a complete cover or prove a convergence instance.
"""

from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path

from certificate import COORDINATE_ORDER, COVER_METHOD, METHOD, Recipe
from dyadic import DyadicContext
from interval_graph import GRAPH_VERSION, return_log_jacobian


def dense_product(left, right):
    return [[sum((left[i][h] * right[h][j] for h in range(len(right))), Q(0))
             for j in range(len(right[0]))] for i in range(len(left))]


def direct_return(kernel, r, c, u, v, anchor, length):
    m, n = len(r), len(c)
    free = [j for j in range(n) if j != anchor]
    k = n - 1
    result = [[Q(i == j) for j in range(2 * k)] for i in range(2 * k)]
    for _ in range(length):
        z = [u[j] ** 2 / v[j] for j in range(n)]
        row = [sum((kernel[i][j] * z[j] for j in range(n)), Q(0)) for i in range(m)]
        col = [sum((kernel[i][j] * r[i] / row[i] for i in range(m)), Q(0))
               for j in range(n)]
        full = [[sum((kernel[i][j] * r[i] * kernel[i][h] * z[h] / row[i] ** 2
                      for i in range(m)), Q(0)) / col[j]
                 for h in range(n)] for j in range(n)]
        block = [[full[j][h] - full[anchor][h] for h in free] for j in free]
        derivative = [[2 * entry for entry in row] + [-entry for entry in row]
                      for row in block]
        derivative += [[Q(i == j) for j in range(k)] + [Q(0)] * k for i in range(k)]
        result = dense_product(derivative, result)
        raw = [c[j] / col[j] for j in range(n)]
        u, v = [value / raw[anchor] for value in raw], u
    return result


def main():
    started = datetime.now(timezone.utc).isoformat()
    base = [[Q(1), Q(11, 2), Q(10)], [Q(11, 2)] * 3,
            [Q(10), Q(11, 2), Q(1)]]
    perturbed = [[value + (Q(1, 1000) if i == j else 0)
                  for j, value in enumerate(row)] for i, row in enumerate(base)]
    cases = [
        ("rank2_3x3", base, [Q(1)] * 3, [Q(1)] * 3,
         [Q(1, 2), Q(3, 2), Q(1)], [Q(3, 2), Q(2, 3), Q(1)], 2),
        ("rank3_3x3", perturbed, [Q(1)] * 3, [Q(1)] * 3,
         [Q(1, 2), Q(3, 2), Q(1)], [Q(3, 2), Q(2, 3), Q(1)], 2),
        ("unequal_raw_mass_2x3", [[Q(1), Q(2), Q(5)], [Q(4), Q(3), Q(2)]],
         [Q(2), Q(3)], [Q(1), Q(4), Q(2)],
         [Q(1), Q(2), Q(1)], [Q(3, 2), Q(3), Q(1)], 2),
        ("three_rows_two_columns", [[Q(1), Q(2)], [Q(3), Q(5)], [Q(7), Q(4)]],
         [Q(1), Q(2), Q(3)], [Q(2), Q(1)], [Q(2), Q(1)], [Q(3), Q(1)], 1),
    ]
    checks = []
    for name, kernel, r, c, u, v, anchor in cases:
        m, n = len(r), len(c)
        profile = [(Q(1), Q(1)) if j == anchor else (
            c[j] / c[anchor] * min(kernel[i][anchor] / kernel[i][j] for i in range(m)),
            c[j] / c[anchor] * max(kernel[i][anchor] / kernel[i][j] for i in range(m)))
                   for j in range(n)]
        if not all(profile[j][0] <= vector[j] <= profile[j][1]
                   for vector in (u, v) for j in range(n)):
            raise AssertionError("point control is outside the proved profile box")
        for length in (1, 2, 3):
            expected = direct_return(kernel, r, c, u[:], v[:], anchor, length)
            for bits in (64, 128):
                payload = {"schema_version": 1, "method": METHOD,
                           "expression_graph": GRAPH_VERSION, "cover_method": COVER_METHOD,
                           "coordinate_order": COORDINATE_ORDER, "shape": [m, n],
                           "anchor": anchor, "precision_bits": bits, "iterate_length": length,
                           "max_depth": 0, "contraction": "1/2",
                           "kernel_bounds": [[[str(x), str(x)] for x in row] for row in kernel],
                           "row_weight_bounds": [[str(x), str(x)] for x in r],
                           "column_weight_bounds": [[str(x), str(x)] for x in c],
                           "profile_bounds": [[str(lo), str(hi)] for lo, hi in profile]}
                Recipe.from_payload(payload)  # Validates all global range hypotheses first.
                ctx = DyadicContext(bits)
                cast = ctx.from_fraction
                enclosed = return_log_jacobian(
                    ctx, [[cast(x) for x in row] for row in kernel],
                    [cast(x) for x in r], [cast(x) for x in c],
                    [cast(x) for x in u], [cast(x) for x in v],
                    [ctx.from_bounds(lo, hi) for lo, hi in profile], anchor, length)
                max_width = Q(0)
                for i, row in enumerate(enclosed):
                    for j, entry in enumerate(row):
                        lo, hi = ctx.exact_endpoints(entry)
                        if not lo <= expected[i][j] <= hi:
                            raise AssertionError((name, length, bits, i, j))
                        max_width = max(max_width, hi - lo)
                if bits == 128 and not max_width < Q(1, 1 << 80):
                    raise AssertionError("point enclosures lost the required fine precision")
                checks.append({"model": name, "iterate_length": length,
                               "precision_bits": bits, "entries": len(expected) ** 2,
                               "maximum_width": str(max_width)})

    root = Path(__file__).resolve().parents[3]
    names = ["code/general/finite_iterate_convergence_certificate/" + name for name in
             ("dyadic.py", "interval_graph.py", "certificate.py", "check_interval_graph.py")]
    print(json.dumps({"status": "PASS POINT DERIVATIVE CONTROLS ONLY",
                      "started_utc": started,
                      "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "checks": checks, "exact_fraction_expectations": True,
                      "complete_cover_evaluated": False, "convergence_instance_claimed": False,
                      "source_hashes": {name: sha256((root / name).read_bytes()).hexdigest()
                                        for name in names}}, indent=2))


if __name__ == "__main__":
    main()
