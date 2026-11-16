#!/usr/bin/env python3
"""Exact inverse/averaging identities for finite permutation extrapolation."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def identity(n):
    return [[Q(i == j) for j in range(n)] for i in range(n)]


def mul(A, B):
    n = len(A)
    return [[sum((A[i][k]*B[k][j] for k in range(n)), Q(0)) for j in range(n)] for i in range(n)]


def verify(indices, order):
    n = len(indices)
    P = [[Q(indices[i] == j) for j in range(n)] for i in range(n)]
    Pinv = list(map(list, zip(*P)))
    I = identity(n)
    powers = [I]
    for _ in range(order):
        powers.append(mul(powers[-1], Pinv))
    assert powers[order] == I
    B = [[2*Pinv[i][j]-powers[2 % order][i][j] for j in range(n)] for i in range(n)]
    # P^(1-k)=P * (P^-1)^k.
    averaged_powers = [mul(P, powers[k]) for k in range(order)]
    A = [[sum((Q(2**(order-1-k))*averaged_powers[k][i][j]
                   for k in range(order)), Q(0))/(2**order-1) for j in range(n)] for i in range(n)]
    assert mul(A, B) == I and mul(B, A) == I
    assert all(v >= 0 for row in A for v in row)
    assert all(sum(row) == 1 for row in A)
    assert all(sum(A[i][j] for i in range(n)) == 1 for j in range(n))
    return A


def main():
    start = datetime.now(timezone.utc).isoformat()
    for p in range(1, 21):
        verify([(j-1) % p for j in range(p)], p)
    A = verify([3, 0, 1, 2, 4, 5], 4)
    print(json.dumps({"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "cyclic_orders_checked": [1, 20], "embedded_shape": [6, 6],
        "embedded_permutation": [3, 0, 1, 2, 4, 5],
        "embedded_inverse": [[str(v) for v in row] for row in A],
        "arithmetic": "unbounded exact Fraction", "solver": "none",
        "solver_variables": 0, "solver_assertions": 0, "interval_precision": "not used",
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "scope": "Exact averaging identity, not orbit existence or exclusion"}), flush=True)


if __name__ == "__main__":
    main()
