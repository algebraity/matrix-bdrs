#!/usr/bin/env python3
"""Independent exact controls for opposite-order exclusion.

Fraction-free Bareiss determinants complement the original Leibniz
checker. These fixed examples do not replace the universal proof.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/6columns/rotating_gradient_rank"


def bareiss(matrix):
    a = [row[:] for row in matrix]
    previous, sign = 1, 1
    for k in range(len(a) - 1):
        if a[k][k] == 0:
            row = next((i for i in range(k + 1, len(a)) if a[i][k]), None)
            if row is None:
                return 0
            a[k], a[row] = a[row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, len(a)):
            for j in range(k + 1, len(a)):
                numerator = pivot * a[i][j] - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
            a[i][k] = 0
        previous = pivot
    return sign * a[-1][-1]


def main():
    start = datetime.now(timezone.utc).isoformat()
    cases = []
    for integers, expected in (([8, 3, 4, 5, 5, 3], 15624), ([2, 1, 1, 1, 1, 1], 7)):
        h = list(map(Q, integers))
        rotate3 = lambda x: x[3:] + x[:3]
        delta = [a - b for a, b in zip(h, rotate3(h))]
        z = [h[(j + 2) % 6] / h[(j + 1) % 6]**2 for j in range(6)]
        products = [delta[j] * (z[j] - z[(j + 3) % 6]) for j in range(6)]
        assert min(products) >= 0
        for j in range(6):
            v, u, w = h[(j + 1) % 6], h[(j + 4) % 6], h[(j + 5) % 6]
            assert z[j] - z[(j + 3) % 6] == delta[(j + 2) % 6] / v**2 - w * delta[(j + 1) % 6] * (v + u) / (v**2 * u**2)
        c, lam, mu = list(map(Q, [1, 2, 3, 1, 2, 3])), Q(2), Q(3)
        g = [c[j] * h[j] / lam for j in range(6)]
        g3 = [c[j] * h[(j + 3) % 6] / mu for j in range(6)]
        dot = sum((g[j] - g3[j]) * (z[j] - z[(j + 3) % 6]) for j in range(6))
        assert dot == sum(c[j] * (1 / lam + 1 / mu) * products[j] for j in range(3))
        assert g != g3
        determinant = bareiss([[integers[(j - k) % 6] for k in range(6)] for j in range(6)])
        assert determinant == expected
        assert all(h != h[k:] + h[:k] for k in range(1, 6))
        cases.append({"h": integers, "determinant": determinant, "weighted_pairing": str(dot),
                      "all_coordinate_products_nonnegative": True, "gradients_distinct": True})
    assert Q(cases[0]["weighted_pairing"]) > 0
    assert Q(cases[1]["weighted_pairing"]) == 0
    files = [Path(__file__), ROOT / "proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md",
             ROOT / "code/6columns/rotating_gradient_rank/check_order.py"]
    result = {"status": "PASS", "started_utc": start,
              "stopped_utc": datetime.now(timezone.utc).isoformat(), "columns": 6, "period": 6,
              "arithmetic": "Exact Fraction and fraction-free integer Bareiss determinants",
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "controls": cases,
              "hashes": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in files},
              "scope": "Fixed controls for the universal analytic opposite-order theorem; no actual kernel cycle"}
    (DEST / "AGENT4_ORDER_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
