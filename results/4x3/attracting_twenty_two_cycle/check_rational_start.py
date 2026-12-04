#!/usr/bin/env python3
"""Certify attraction from the exact rational center of the period-point box."""

from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

CASE = Path(__file__).resolve().parent
sys.path.insert(0, str(CASE.parents[2] / "code/general/periodic_state_interval"))
from check import dyadic, point, replay, system


def upper_abs(value):
    return dyadic(abs(value)._mpi_[1])


def norm(matrix):
    return max(dyadic(sum(map(abs, row))._mpi_[1]) for row in matrix.tolist())


def main():
    raw = (CASE / "certificate.json").read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    data = json.loads(raw)
    proof = replay(data, 200)
    stability = json.loads((CASE / "stability_eig.json").read_text())
    assert stability["certificate_sha256"] == digest
    kernel = [list(map(Q, row)) for row in data["kernel"]]
    rows, cols, centers = (list(map(Q, data[key])) for key in (
        "row_marginals", "column_marginals", "state_centers"))
    radius = Q(data["normalized_state_radius"])
    dimension = len(centers)
    one = mp.iv.mpf(1)
    center_residual, _, _ = system(kernel, rows, cols, centers, [one] * dimension,
                                   data["period"])
    preconditioner = mp.iv.matrix([list(map(point, map(Q, row)))
                                   for row in data["rational_preconditioner"]])
    root_distance = max(map(upper_abs, preconditioner * mp.iv.matrix(center_residual)))
    root_distance /= 1 - Q(proof["contraction_upper"])

    basis = mp.iv.matrix([list(map(point, map(Q, row)))
                          for row in stability["similarity_matrix"]])
    # Interval inversion encloses the inverse of the exact rational basis.
    inverse = basis ** -1
    box = one + mp.iv.mpf([-1, 1]) * point(radius)
    _, jacobian, _ = system(kernel, rows, cols, centers, [box] * dimension, data["period"])
    derivative = inverse * (mp.iv.matrix(jacobian) + mp.iv.eye(dimension)) * basis
    growth = max(1, norm(derivative))

    # The center lies in this root-centered ball in the basis coordinates.
    # All eight intermediate returns stay in the original interval box.
    basin_radius = Q(1, 10**24)
    assert norm(inverse) * root_distance < basin_radius
    assert root_distance + norm(basis) * growth**8 * basin_radius < radius

    # Each multiplication encloses products of independent return derivatives.
    product = derivative
    for _ in range(3):
        product = product * product
    assert norm(product) < Q(773, 1000) < Q(969, 1000)**8
    print(json.dumps({
        "status": "PASS",
        "certificate_sha256": digest,
        "shape": data["shape"],
        "least_period": data["period"],
        "rational_start_formula": "M_ij = K_ij * current_j; v_j = current_j / previous_j",
        "current_from_center": [str(x) for x in centers[:2]] + ["1"],
        "previous_from_center": [str(x) for x in centers[2:]] + ["1"],
        "eight_return_contraction_upper": "773/1000",
        "return_spectral_radius_upper": "969/1000",
    }, indent=2))


if __name__ == "__main__":
    main()
