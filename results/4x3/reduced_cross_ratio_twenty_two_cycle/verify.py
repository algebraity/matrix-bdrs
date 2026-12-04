#!/usr/bin/env python3
"""Check the least period, attraction, rational start, and maximum cross-ratio."""

import argparse
from fractions import Fraction as Q
from hashlib import sha256
from itertools import combinations
import json
from math import isqrt
from pathlib import Path
import sys

import mpmath as mp

REPO = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO / "code/general/periodic_state_interval"))
from check import dyadic, point, replay, system


def upper(value):
    return dyadic(value._mpi_[1])


def inf_norm(matrix):
    return max(upper(sum(map(abs, row))) for row in matrix.tolist())


def rational_matrix(entries):
    return mp.iv.matrix([[point(Q(v)) for v in row] for row in entries])


def balanced_basis(derivative):
    midpoint = mp.matrix([[mp.mpf(v.mid) for v in row] for row in derivative.tolist()])
    values, vectors = mp.eig(midpoint)
    columns = []
    for index, value in enumerate(values):
        direction = vectors[:, index]
        scale = max(map(abs, direction))
        if abs(mp.im(value)) < mp.mpf("1e-45"):
            pivot = max(direction, key=abs)
            columns.append([mp.re(v / pivot) for v in direction])
        elif mp.im(value) > 0:
            columns.extend([[part(v) / scale for v in direction] for part in (mp.re, mp.im)])
    assert len(columns) == len(values)
    return [[str(Q(mp.nstr(v, 45))) for v in row] for row in zip(*columns)]


def ceil_sqrt(q, digits=12):
    scale = 10**digits
    squared = q * scale**2
    return Q(1 + isqrt(squared.numerator // squared.denominator), scale)


def max_cross_ratio(kernel):
    return max(kernel[i][j] * kernel[k][l] / (kernel[i][l] * kernel[k][j])
               for i, k in combinations(range(len(kernel)), 2)
               for j in range(len(kernel[0])) for l in range(len(kernel[0])) if j != l)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    args = parser.parse_args()
    raw = args.certificate.read_bytes()
    data = json.loads(raw)
    assert data["shape"] == [4, 3] and data["period"] == 22
    mp.mp.dps = 100
    proof = replay(data, 200)
    kernel = [list(map(Q, row)) for row in data["kernel"]]
    rows, cols, centers = (list(map(Q, data[key])) for key in (
        "row_marginals", "column_marginals", "state_centers"))
    radius = Q(data["normalized_state_radius"])
    one = mp.iv.mpf(1)
    box = one + mp.iv.mpf([-1, 1]) * point(radius)
    center_residual, _, _ = system(kernel, rows, cols, centers, [one] * 4, data["period"])
    _, jacobian, _ = system(kernel, rows, cols, centers, [box] * 4, data["period"])
    derivative = mp.iv.matrix(jacobian) + mp.iv.eye(4)
    basis_entries = balanced_basis(derivative)
    basis = rational_matrix(basis_entries)
    inverse = basis ** -1
    conjugate = inverse * derivative * basis

    # The Gram matrix bounds the Euclidean operator norm in these coordinates.
    contraction = ceil_sqrt(inf_norm(conjugate.T * conjugate))
    assert contraction < 1

    preconditioner = rational_matrix(data["rational_preconditioner"])
    correction = preconditioner * mp.iv.matrix(center_residual)
    root_distance = max(upper(abs(v)) for v in correction) / (1 - Q(proof["contraction_upper"]))
    # A root-centered ball in the basis coordinates lies in the derivative box.
    # The estimate sqrt(4) = 2 converts maximum-coordinate to Euclidean distance.
    basin_radius = radius / (2 * inf_norm(basis))
    assert root_distance < radius / 2
    assert 2 * inf_norm(inverse) * root_distance < basin_radius

    baseline = Path(__file__).resolve().parents[1] / "attracting_twenty_two_cycle/certificate.json"
    original = json.loads(baseline.read_text())
    original_ratio = max_cross_ratio([list(map(Q, row)) for row in original["kernel"]])
    ratio = max_cross_ratio(kernel)
    reduction = original_ratio / ratio
    assert reduction > 1
    current, previous = centers[:2] + [Q(1)], centers[2:] + [Q(1)]
    matrix = [[str(k * q) for k, q in zip(row, current)] for row in kernel]
    auxiliary = [str(q / p) for q, p in zip(current, previous)]
    print(json.dumps({
        "status": "PASS",
        "certificate_sha256": sha256(raw).hexdigest(),
        "least_period": data["period"],
        "phase_pairs_separated": proof["phase_pairs_separated"],
        "interval_decimal_digits": mp.iv.dps,
        "similarity_basis": basis_entries,
        "return_contraction_upper": str(contraction),
        "return_spectral_radius_upper": str(contraction),
        "exact_max_cross_ratio": str(ratio),
        "log2_max_cross_ratio": float(mp.log(mp.mpf(ratio.numerator) / ratio.denominator, 2)),
        "log10_reduction_factor": float(mp.log10(mp.mpf(reduction.numerator) / reduction.denominator)),
        "matrix_start": matrix,
        "auxiliary_start": auxiliary,
        "row_marginals": data["row_marginals"],
        "column_marginals": data["column_marginals"],
    }, indent=2))


if __name__ == "__main__":
    main()
