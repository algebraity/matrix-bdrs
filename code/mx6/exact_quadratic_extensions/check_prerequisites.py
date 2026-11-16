#!/usr/bin/env python3
"""Independent exact checks of the finite premises of the quadratic extension family.

This is not a Lean proof of the all-row-count construction. Its infinite-family
absorption, distinctness and original-orbit implications are documented separately.
"""
from fractions import Fraction as Q
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json


def inverse(a):
    n = len(a)
    aug = [row + [Q(i == j) for j in range(n)] for i, row in enumerate(a)]
    for i in range(n):
        pivot = next(j for j in range(i, n) if aug[j][i])
        aug[i], aug[pivot] = aug[pivot], aug[i]
        p = aug[i][i]
        aug[i] = [x / p for x in aug[i]]
        for j in range(n):
            if j != i:
                p = aug[j][i]
                aug[j] = [x - p * y for x, y in zip(aug[j], aug[i])]
    return [row[n:] for row in aug]


def main():
    started = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    source = root / "results/24x6/reduced_crossratio_six_cycle/witness.json"
    data = json.loads(source.read_text())
    seeds = [[Q(2**e) for e in row] for row in data["seed_exponents"]]
    q = list(map(Q, data["q"]))
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    assert z == list(map(Q, data["z"]))
    columns = []
    rows = []
    for seed in seeds:
        block = [[seed[(j - i) % len(seed)] for j in range(6)] for i in range(len(seed))]
        rows.extend(block)
        den = [sum(v * z[j] for j, v in enumerate(row)) for row in block]
        columns.append([sum(row[j] * z[j] / total for row, total in zip(block, den)) / len(seed)
                        for j in range(6)])
    B = [[columns[l][j] for l in range(6)] for j in range(6)]
    assert B == [list(map(Q, row)) for row in data["B"]]
    assert all(sum(col) == 1 for col in columns)
    w, p = [list(map(Q, data[k])) for k in ("w", "p")]
    assert min(w) > 0 and sum(w) == 1
    assert all(sum(B[j][l] * w[l] for l in range(6)) == p[j] for j in range(6))
    C = inverse(B)
    assert all(sum(B[i][j] * C[j][h] for j in range(6)) == int(i == h)
               for i in range(6) for h in range(6))
    N = max(sum(map(abs, row)) for row in C)
    assert N * Q(1, 10**1000) < min(w) / 4
    for j in range(6):
        for h in range(6):
            if j != h:
                ratios = [row[j] / row[h] for row in rows]
                assert min(ratios) <= Q(1, 4) and max(ratios) >= 4
                assert max(ratios) / min(ratios) <= 2**64
    assert rows[11][4] * rows[13][0] / (rows[11][0] * rows[13][4]) == 2**64
    even, odd = sum(z[::2]), sum(z[1::2])
    S, D = even + odd, even - odd
    t2 = Q(127, 129) ** 2
    eta = lambda t: t * (S*S - D*D) / (S*S - t*D*D)
    inv_eta = lambda a: a * S*S / (S*S - (1-a)*D*D)
    theta = w[2] / (w[2] + 3*w[5])
    tau = inv_eta(theta * eta(t2))
    assert 0 < tau < t2 < 1 and eta(tau) == theta * eta(t2)
    period_two = [z[j] * (S - (1 if j % 2 == 0 else -1) * D * t2) /
                  (S*S - D*D*t2) for j in range(6)]
    assert period_two == columns[2]
    assert [v / S for v in z] == columns[5]
    print(json.dumps({"started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "arithmetic": "Exact unbounded Fraction", "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "response_reconstruction": "PASS", "basis_inverse": "PASS",
        "uniform_positive_weight_budget": "PASS", "all30_ratio_envelopes": "PASS",
        "source_exact_crossratio": "2^64", "eta_inverse_and_source_two_orbit": "PASS",
        "scope": "Finite prerequisites only; all-m family implications analytically audited, full family Lean pending"}))


if __name__ == "__main__":
    main()
