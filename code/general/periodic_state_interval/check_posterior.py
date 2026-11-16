#!/usr/bin/env python3
"""Independent directed replay via the log-coordinate posterior monodromy.

No search or other checker is imported. The positive recurrence itself
uses rational arithmetic; logarithmic derivatives are algebraic ratios.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import sys

import mpmath


def endpoint(value, upper=False):
    sign, mantissa, exponent, bits = value._mpi_[int(upper)]
    assert bits >= 0
    return (-1 if sign else 1) * Fraction(mantissa) * Fraction(2) ** exponent


def point(value):
    return mpmath.iv.mpf(value.numerator) / value.denominator


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--dps", type=int, default=250)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    mpmath.iv.dps = args.dps
    raw = args.certificate.read_bytes()
    data = json.loads(raw)
    kernel = [list(map(Fraction, row)) for row in data["kernel"]]
    r = list(map(Fraction, data["row_marginals"]))
    c = list(map(Fraction, data["column_marginals"]))
    centers = list(map(Fraction, data["state_centers"]))
    C = [list(map(Fraction, row)) for row in data["rational_preconditioner"]]
    radius = Fraction(data["normalized_state_radius"])
    m, n, p = len(r), len(c), data["period"]
    d, dim = n - 1, 2 * (n - 1)
    assert m > 0 and n >= 2 and isinstance(p, int) and p >= 2
    assert data["shape"] == [m, n] and len(kernel) == m
    assert all(len(row) == n and min(row) > 0 for row in kernel)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    assert len(centers) == dim and min(centers) > 0 and 0 < radius < 1
    assert len(C) == dim and all(len(row) == dim for row in C)
    echelon = [row[:] for row in C]
    for j in range(dim):
        candidates = [i for i in range(j, dim) if echelon[i][j]]
        assert candidates
        i = candidates[0]
        echelon[j], echelon[i] = echelon[i], echelon[j]
        for i in range(j + 1, dim):
            ratio = echelon[i][j] / echelon[j][j]
            for h in range(j, dim):
                echelon[i][h] -= ratio * echelon[j][h]
    K, r, c = [[point(x) for x in row] for row in kernel], list(map(point, r)), list(map(point, c))
    I = [[mpmath.iv.mpf(int(i == j)) for j in range(dim)] for i in range(dim)]

    def compose(t):
        cur = [point(centers[j]) * t[j] for j in range(d)] + [mpmath.iv.mpf(1)]
        prev = [point(centers[d + j]) * t[d + j] for j in range(d)] + [mpmath.iv.mpf(1)]
        A, phases = I, []
        for _ in range(p):
            phases.append(cur)
            z = [x * x / y for x, y in zip(cur, prev)]
            den = [sum(x * y for x, y in zip(row, z)) for row in K]
            grad = [sum(r[i] * K[i][j] / den[i] for i in range(m)) for j in range(n)]
            out = [c[j] / grad[j] for j in range(n)]
            following = [x / out[-1] for x in out]
            T = [[z[h] / grad[j] * sum(r[i] * K[i][j] * K[i][h] / den[i] ** 2 for i in range(m))
                  for h in range(d)] for j in range(n)]
            J = [[T[j][h] - T[-1][h] for h in range(d)] for j in range(d)]
            L = [[mpmath.iv.mpf(0) for _ in range(dim)] for _ in range(dim)]
            for j in range(d):
                for h in range(d):
                    L[j][h], L[j][d + h] = 2 * J[j][h], -J[j][h]
                L[d + j][j] = mpmath.iv.mpf(1)
            A = [[sum(L[i][k] * A[k][j] for k in range(dim)) for j in range(dim)] for i in range(dim)]
            cur, prev = following, cur
        values = cur[:-1] + prev[:-1]
        F = [values[i] / point(centers[i]) - t[i] for i in range(dim)]
        DF = [[values[i] / point(centers[i]) * A[i][j] / t[j] - int(i == j)
               for j in range(dim)] for i in range(dim)]
        return F, DF, phases

    dx = mpmath.iv.mpf([-1, 1]) * point(radius)
    tbox = [1 + dx] * dim
    assert all(endpoint(x) > 0 for x in tbox)
    F0, _, _ = compose([mpmath.iv.mpf(1)] * dim)
    _, DF, phases = compose(tbox)
    R = [[I[i][j] - sum(point(C[i][k]) * DF[k][j] for k in range(dim))
          for j in range(dim)] for i in range(dim)]
    norm = max(endpoint(sum(abs(x) for x in row), True) for row in R)
    assert norm < Fraction(1, 2)
    image = [1 - sum(point(C[i][j]) * F0[j] for j in range(dim))
             + sum(R[i][j] * dx for j in range(dim)) for i in range(dim)]
    assert all(1 - radius < endpoint(v) <= endpoint(v, True) < 1 + radius for v in image)
    assert all(endpoint(x) > 0 for phase in phases for x in phase)
    count = 0
    for i in range(p):
        for j in range(i):
            assert any(endpoint(a - b) > 0 or endpoint(a - b, True) < 0
                       for a, b in zip(phases[i], phases[j]))
            count += 1
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape": [m, n], "period": p, "unknowns": dim,
              "interval_decimal_digits": args.dps, "mpmath_version": mpmath.__version__,
              "normalized_state_radius": str(radius), "contraction_upper": str(norm),
              "strict_self_map": True, "phase_pairs_separated": count,
              "certificate_sha256": hashlib.sha256(raw).hexdigest(),
              "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "scope": "Independent posterior-monodromy replay of fixed rational positive-kernel/marginal state root and all phase separations; actual realization and Lean scope separate"}
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "contraction_upper"}), flush=True)


if __name__ == "__main__":
    main()
