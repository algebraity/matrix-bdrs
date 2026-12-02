#!/usr/bin/env python3
"""Replay the attracting 5×4 certificate and bound its return derivative."""

import json
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

import mpmath

ROOT = Path(__file__).resolve().parents[3]
STATE_CERTIFICATE = ROOT / "results/5x4/attracting_six_cycle/interval_certificate.json"
INTERVAL_CODE = ROOT / "code/general/periodic_state_interval"
sys.path.insert(0, str(ROOT / "code/general/finite_iterate_convergence_certificate"))
from dyadic import DyadicContext


def enclose_return_derivative(certificate):
    sys.path.insert(0, str(INTERVAL_CODE))
    from check_posterior import endpoint, point

    mpmath.iv.dps = 330
    kernel = [[point(Fraction(x)) for x in row] for row in certificate["kernel"]]
    r = [point(Fraction(x)) for x in certificate["row_marginals"]]
    c = [point(Fraction(x)) for x in certificate["column_marginals"]]
    centers = [point(Fraction(x)) for x in certificate["state_centers"]]
    radius = Fraction(certificate["normalized_state_radius"])
    factors = [1 + mpmath.iv.mpf([-1, 1]) * point(radius)] * 6
    current = [centers[j] * factors[j] for j in range(3)] + [mpmath.iv.mpf(1)]
    previous = [centers[3 + j] * factors[3 + j] for j in range(3)] + [mpmath.iv.mpf(1)]
    derivative = [[mpmath.iv.mpf(int(i == j)) for j in range(6)] for i in range(6)]
    for _ in range(6):
        assert all(endpoint(x) > 0 for x in previous)
        z = [x**2 / y for x, y in zip(current, previous, strict=True)]
        denominators = [sum(k * value for k, value in zip(row, z, strict=True)) for row in kernel]
        assert all(endpoint(x) > 0 for x in denominators)
        posterior = [[k * value / den for k, value in zip(row, z, strict=True)]
                     for row, den in zip(kernel, denominators, strict=True)]
        mass = [sum(r[i] * posterior[i][j] for i in range(5)) for j in range(4)]
        assert all(endpoint(x) > 0 for x in mass)
        response = [[sum((r[i] * posterior[i][j] / mass[j] -
                          r[i] * posterior[i][3] / mass[3]) * posterior[i][h]
                         for i in range(5)) for h in range(3)] for j in range(3)]
        derivative = [
            [sum(response[j][h] * (2 * derivative[h][k] - derivative[3 + h][k])
                 for h in range(3)) for k in range(6)]
            for j in range(3)
        ] + derivative[:3]
        current, previous = (
            [c[j] * z[j] * mass[3] / (c[3] * mass[j]) for j in range(3)] + [mpmath.iv.mpf(1)],
            current,
        )
    # The posterior product above differentiates the logarithmic map. Convert
    # both its input and output to the relative coordinates of the state box.
    returned = current[:3] + previous[:3]
    matrix = [[returned[i] * derivative[i][j] / (centers[i] * factors[j])
               for j in range(6)] for i in range(6)]
    return [[(endpoint(x), endpoint(x, True)) for x in row] for row in matrix]


def main():
    sys.set_int_max_str_digits(0)
    # The replay independently checks existence, positivity, and all phase pairs.
    replay = subprocess.run(
        [sys.executable, str(INTERVAL_CODE / "check.py"), str(STATE_CERTIFICATE), "--dps", "330"],
        check=True, capture_output=True, text=True,
    )
    source = STATE_CERTIFICATE.read_bytes()
    certificate = json.loads(source)
    assert json.loads(replay.stdout)["status"] == "PASS"
    assert certificate["shape"] == [5, 4] and certificate["period"] == 6

    # The derivative uses posteriors. Its matrix powers use integer intervals.
    enclosures = enclose_return_derivative(certificate)
    dyadic = DyadicContext(128)
    matrix = [[dyadic.from_bounds(lower, upper) for lower, upper in row]
              for row in enclosures]
    dimension = len(matrix)
    for _ in range(3):
        squared = []
        for row in matrix:
            products = []
            for column in zip(*matrix, strict=True):
                entry = dyadic.zero
                for a, b in zip(row, column, strict=True):
                    entry = dyadic.add(entry, dyadic.mul(a, b))
                products.append(entry)
            squared.append(products)
        matrix = squared
    bound = Fraction(dyadic.row_norm_upper(matrix), dyadic.scale)
    spectral_bound = Fraction(966, 1000)
    assert bound < Fraction(757, 1000) < spectral_bound**8
    print(json.dumps({
        "status": "PASS",
        "certificate_sha256": sha256(source).hexdigest(),
        "state_dimension": dimension,
        "period": 6,
        "power": 8,
        "row_norm_upper": str(bound),
        "spectral_radius_strict_upper": str(spectral_bound),
    }, indent=2))


if __name__ == "__main__":
    main()
