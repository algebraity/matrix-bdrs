#!/usr/bin/env python3
"""Reconstruct the compact stable graph from raw forward derivatives.

Imports the independently audited quotient-rule state checker, never
the posterior graph checker, eigenvalue routines or numerical search.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
RAW = ROOT / "code/general/periodic_state_interval/check.py"
spec = importlib.util.spec_from_file_location("agent4_raw_state_derivatives", RAW)
raw_state = importlib.util.module_from_spec(spec)
spec.loader.exec_module(raw_state)


def point(x):
    return raw_state.point(Q(x))


def mul(A, B):
    return [[sum(x * y for x, y in zip(row, column)) for column in zip(*B)] for row in A]


def sub(A, B):
    return [[x - y for x, y in zip(a, b)] for a, b in zip(A, B)]


def add(A, B):
    return [[x + y for x, y in zip(a, b)] for a, b in zip(A, B)]


def identity(n):
    return [[mp.iv.mpf(int(i == j)) for j in range(n)] for i in range(n)]


def norm(A):
    return max(raw_state.dyadic(sum(abs(x) for x in row)._mpi_[1]) for row in A)


def matrix(A):
    return [[point(x) for x in row] for row in A]


def eighth_power(A):
    B = mul(A, A)
    C = mul(B, B)
    return mul(C, C)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    mp.iv.dps = 250
    folder = ROOT / "results/12x5/nondegenerate_cycle"
    source_path, graph_path = folder / "state_refinement_certificate.json", folder / "stable_graph_certificate.json"
    source, graph = json.loads(source_path.read_text()), json.loads(graph_path.read_text())
    assert sha(RAW) == "7a4f18a5c23231a733214594f2383e917b54506d5ac9469c79f2edfa4417a511"
    assert sha(source_path) == graph["source_state_certificate_sha256"] == "3a5e4800b3b67637078d298909359bb53fbbf33cf002c408e7b9aebfcc65076c"
    assert sha(graph_path) == "f965b9af345d02031ca0e0cc3bcb831c9a339a10646d1baa6e63761132c780c7"
    root_check = raw_state.replay(source, 250)
    K = [list(map(Q, row)) for row in source["kernel"]]
    r, c = list(map(Q, source["row_marginals"])), list(map(Q, source["column_marginals"]))
    centers, radius = list(map(Q, source["state_centers"])), Q(source["normalized_state_radius"])
    t = [1 + mp.iv.mpf([-1, 1]) * point(radius)] * 8
    F, J, _ = raw_state.system(K, r, c, centers, t, 6)
    # F_i+t_i = returned_i/center_i. Convert the raw physical forward
    # derivative into the logarithmic monodromy, without posterior T.
    A = [[(J[i][j] + int(i == j)) * t[j] / (F[i] + t[i]) for j in range(8)] for i in range(8)]
    inputs = graph["inputs"]
    free, dependent = inputs["free_coordinates"], inputs["dependent_coordinates"]
    assert free == [0, 1, 2, 3, 5, 7] and dependent == [4, 6]
    order = free + dependent
    M = [[A[i][j] for j in order] for i in order]
    A11, A12 = [row[:6] for row in M[:6]], [row[6:] for row in M[:6]]
    A21, A22 = [row[:6] for row in M[6:]], [row[6:] for row in M[6:]]
    H0 = [list(map(Q, row)) for row in inputs["H0"]]
    C = [list(map(Q, row)) for row in inputs["riccati_preconditioner"]]
    Cu = [list(map(Q, row)) for row in inputs["quotient_inverse_preconditioner"]]
    raw_state.nonsingular(C); raw_state.nonsingular(Cu)
    hr = Q(inputs["radius"])
    H = [[point(x) + mp.iv.mpf([-1, 1]) * point(hr) for x in row] for row in H0]
    G, U = add(A11, mul(A12, H)), sub(A22, mul(H, A12))
    Hp = matrix(H0)
    F0 = sub(add(A21, mul(A22, Hp)), mul(Hp, add(A11, mul(A12, Hp))))
    DF = [[(U[i][a] if j == b else mp.iv.mpf(0)) - (G[b][j] if i == a else mp.iv.mpf(0))
           for a in range(2) for b in range(6)] for i in range(2) for j in range(6)]
    contraction = norm(sub(identity(12), mul(matrix(C), DF)))
    displacement = norm(mul(matrix(C), [[x] for row in F0 for x in row]))
    assert contraction < Q(1, 2) and displacement + contraction * hr < hr
    stable = norm(eighth_power(G))
    q = norm(sub(identity(2), mul(U, matrix(Cu))))
    assert q < Q(1, 2)
    inverse_error = norm(matrix(Cu)) * q / (1 - q)
    inverse_box = [[point(x) + mp.iv.mpf([-1, 1]) * point(inverse_error) for x in row] for row in Cu]
    unstable = norm(eighth_power(inverse_box))
    assert stable < Q(1, 2) and unstable < Q(1, 2)
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [12, 5], "period": 6,
              "interval_decimal_digits": 250, "mpmath_version": mp.__version__,
              "stable_dimension": 6, "unstable_dimension": 2, "current_projection_onto": True,
              "riccati_unknowns": 12, "riccati_derivative_norm": str(contraction),
              "riccati_displacement_norm": str(displacement), "stable_power": 8,
              "stable_power_norm": str(stable), "quotient_inverse_residual": str(q),
              "inverse_power": 8, "inverse_power_norm": str(unstable),
              "monodromy_method": "Raw forward quotient derivative converted by (J_F+I)_ij*t_j/(F_i+t_i)",
              "root_phase_check": root_check,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in (RAW, source_path, graph_path, Path(__file__))},
              "scope": "Independent raw-derivative root/graph replay; nonlinear openness and full interval-to-Lean verification remain separate"}
    (folder / "AGENT4_INDEPENDENT_RAW_GRAPH_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc", "stable_dimension", "unstable_dimension", "current_projection_onto")}))


if __name__ == "__main__":
    main()
