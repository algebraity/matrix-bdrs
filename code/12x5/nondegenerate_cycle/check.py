#!/usr/bin/env python3
"""Directed six-stable/two-unstable graph certificate for compact12x5.

The twelve Riccati unknowns describe a graph over all four current and
two previous coordinates. Root/phase checks are replayed independently
of numerical eigenspaces, which are used only to generate the packet.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import importlib.util
from itertools import combinations
import json
from pathlib import Path
import sys

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location("positive_state_certificate", ROOT / "code/general/periodic_state_interval/check.py")
state = importlib.util.module_from_spec(spec)
spec.loader.exec_module(state)


def point(x):
    x = Q(x)
    return mp.iv.mpf(x.numerator) / x.denominator


def number(x):
    x = Q(x)
    return mp.mpf(x.numerator) / x.denominator


def identity(n):
    return [[mp.iv.mpf(int(i == j)) for j in range(n)] for i in range(n)]


def mul(A, B):
    return [[sum(x * y for x, y in zip(row, col)) for col in zip(*B)] for row in A]


def add(A, B):
    return [[x + y for x, y in zip(a, b)] for a, b in zip(A, B)]


def sub(A, B):
    return [[x - y for x, y in zip(a, b)] for a, b in zip(A, B)]


def norm(A):
    return max(state.dyadic(sum(abs(x) for x in row)._mpi_[1]) for row in A)


def imatrix(A):
    return [[point(x) for x in row] for row in A]


def midpoint(A):
    return mp.matrix([[number(sum(map(state.dyadic, x._mpi_)) / 2) for x in row] for row in A])


def quantize(A):
    return [[Q(mp.nstr(mp.re(A[i, j]), 150)) for j in range(A.cols)] for i in range(A.rows)]


def monodromy(data):
    K = imatrix(data["kernel"])
    r, c = list(map(point, data["row_marginals"])), list(map(point, data["column_marginals"]))
    radius = point(data["normalized_state_radius"])
    centers = list(map(point, data["state_centers"]))
    box = [x * (1 + mp.iv.mpf([-1, 1]) * radius) for x in centers]
    cur, prev = box[:4] + [mp.iv.mpf(1)], box[4:] + [mp.iv.mpf(1)]
    A = identity(8)
    for _ in range(6):
        z = [a * a / b for a, b in zip(cur, prev)]
        den = [sum(x * y for x, y in zip(row, z)) for row in K]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(12)) for j in range(5)]
        T = [[z[h] / D[j] * sum(r[i] * K[i][j] * K[i][h] / den[i] ** 2 for i in range(12))
              for h in range(4)] for j in range(5)]
        J = [[T[j][h] - T[-1][h] for h in range(4)] for j in range(4)]
        L = [[mp.iv.mpf(0) for _ in range(8)] for _ in range(8)]
        for j in range(4):
            for h in range(4):
                L[j][h], L[j][4 + h] = 2 * J[j][h], -J[j][h]
            L[4 + j][j] = mp.iv.mpf(1)
        A = mul(L, A)
        following = [(c[j] / c[-1]) * D[-1] / D[j] for j in range(4)] + [mp.iv.mpf(1)]
        cur, prev = following, cur
    return A


def small_power(A):
    current = A
    for exponent in (1, 2, 4, 8, 16, 32, 64):
        size = norm(current)
        if size < Q(1, 2):
            return exponent, size
        current = mul(current, current)
    raise AssertionError("No tested power norm below one half")


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, list):
        return [encode(x) for x in value]
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--source", type=Path, default=ROOT / "results/12x5/nondegenerate_cycle/state_refinement_certificate.json")
    parser.add_argument("--certificate", type=Path, default=ROOT / "results/12x5/nondegenerate_cycle/stable_graph_certificate.json")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    started = state.utc()
    mp.mp.dps = mp.iv.dps = 250
    raw = args.source.read_bytes()
    data = json.loads(raw)
    assert data["shape"] == [12, 5] and data["period"] == 6
    root_check = state.replay(data, 250)
    A = monodromy(data)
    if args.write:
        assert not args.certificate.exists(), "Preserve frozen graph packet"
        Am = midpoint(A)
        eigenvalues, vectors = mp.eig(Am, left=False, right=True)
        stable = [i for i, x in enumerate(eigenvalues) if abs(x) < 1]
        assert len(stable) == 6
        best = None
        for pair in combinations(range(4, 8), 2):
            free = list(range(4)) + list(pair)
            dependent = [i for i in range(8) if i not in free]
            V = mp.matrix([[vectors[i, j] for j in stable] for i in free])
            W = mp.matrix([[vectors[i, j] for j in stable] for i in dependent])
            H = W * V ** -1
            size = max(sum(abs(x) for x in row) for row in H.tolist())
            if best is None or size < best[0]:
                best = size, free, dependent, H
        _, free, dependent, H = best
        assert max(abs(mp.im(x)) for x in H) < mp.mpf("1e-120")
        H0 = quantize(H)
        Hm = mp.matrix([[number(x) for x in row] for row in H0])
        order = free + dependent
        P = mp.matrix([[Am[i, j] for j in order] for i in order])
        G = P[:6, :6] + P[:6, 6:] * Hm
        U = P[6:, 6:] - Hm * P[:6, 6:]
        DF = mp.matrix(12, 12)
        for i in range(2):
            for j in range(6):
                for a in range(2):
                    for b in range(6):
                        DF[6 * i + j, 6 * a + b] = (U[i, a] if j == b else 0) - (G[b, j] if i == a else 0)
        inputs = {"free_coordinates": free, "dependent_coordinates": dependent,
                  "H0": H0, "radius": Q(1, 10 ** 70), "riccati_preconditioner": quantize(DF ** -1),
                  "quotient_inverse_preconditioner": quantize(U ** -1)}
    else:
        stored = json.loads(args.certificate.read_text())
        assert stored["source_state_certificate_sha256"] == hashlib.sha256(raw).hexdigest()
        inputs = stored["inputs"]
    free, dependent = inputs["free_coordinates"], inputs["dependent_coordinates"]
    assert len(free) == 6 and free[:4] == list(range(4)) and len(dependent) == 2
    assert sorted(free + dependent) == list(range(8))
    order = free + dependent
    P = [[A[i][j] for j in order] for i in order]
    A11, A12 = [row[:6] for row in P[:6]], [row[6:] for row in P[:6]]
    A21, A22 = [row[:6] for row in P[6:]], [row[6:] for row in P[6:]]
    H0 = [list(map(Q, row)) for row in inputs["H0"]]
    C = [list(map(Q, row)) for row in inputs["riccati_preconditioner"]]
    Cu = [list(map(Q, row)) for row in inputs["quotient_inverse_preconditioner"]]
    assert len(H0) == 2 and all(len(row) == 6 for row in H0)
    assert len(C) == 12 and len(Cu) == 2
    state.nonsingular(C)
    state.nonsingular(Cu)
    radius = Q(inputs["radius"])
    assert radius > 0
    Hp = imatrix(H0)
    Hb = [[point(x) + mp.iv.mpf([-1, 1]) * point(radius) for x in row] for row in H0]
    G = add(A11, mul(A12, Hb))
    U = sub(A22, mul(Hb, A12))
    F0 = sub(add(A21, mul(A22, Hp)), mul(Hp, add(A11, mul(A12, Hp))))
    DF = [[(U[i][a] if j == b else mp.iv.mpf(0)) - (G[b][j] if i == a else mp.iv.mpf(0))
           for a in range(2) for b in range(6)] for i in range(2) for j in range(6)]
    derivative = norm(sub(identity(12), mul(imatrix(C), DF)))
    displacement = norm(mul(imatrix(C), [[x] for row in F0 for x in row]))
    assert derivative < Q(1, 2) and displacement + derivative * radius < radius
    stable_power, stable_bound = small_power(G)
    quotient_error = norm(sub(identity(2), mul(U, imatrix(Cu))))
    assert quotient_error < Q(1, 2)
    inverse_error = norm(imatrix(Cu)) * quotient_error / (1 - quotient_error)
    inverse_box = [[point(x) + mp.iv.mpf([-1, 1]) * point(inverse_error) for x in row] for row in Cu]
    inverse_power, inverse_bound = small_power(inverse_box)
    result = {"status": "PASS", "shape": [12, 5], "period": 6, "stable_dimension": 6, "unstable_dimension": 2,
              "current_projection_onto": True, "riccati_unknowns": 12, "inputs": inputs,
              "bounds": {"riccati_derivative_norm": derivative, "riccati_preconditioned_residual": displacement,
                         "stable_power": stable_power, "stable_power_norm": stable_bound,
                         "quotient_inverse_residual": quotient_error, "inverse_power": inverse_power,
                         "inverse_power_norm": inverse_bound},
              "started_utc": started, "stopped_utc": state.utc(), "mpmath_version": mp.__version__,
              "interval_decimal_digits": 250, "source_state_certificate_sha256": hashlib.sha256(raw).hexdigest(),
              "root_phase_check": root_check, "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "scope": "Directed hyperbolic graph at the compact fixed-rational12x5 root; nonlinear actual-input persistence and literal Lean binding separate"}
    if args.write:
        args.certificate.parent.mkdir(parents=True, exist_ok=True)
        args.certificate.write_text(json.dumps(encode(result), indent=2) + "\n")
    if args.output:
        args.output.write_text(json.dumps(encode(result), indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc", "stable_dimension", "unstable_dimension", "current_projection_onto")}), flush=True)


if __name__ == "__main__":
    main()
