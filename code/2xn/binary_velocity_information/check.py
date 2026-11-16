#!/usr/bin/env python3
"""Exact finite controls for the written binary velocity-information reduction.

Only rational positive factors are checked; no sampled logarithms,
quadrature, solver, worker or production import is used.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def raw(k, c, rho, x, y):
    w = [cc * (1 + kk * y) / (1 + kk * x) ** 2
         for kk, cc in zip(k, c)]
    return rho * sum(w) / sum(kk * ww for kk, ww in zip(k, w))


def probabilities(k, c, x):
    pp = [kk * x / (1 + kk * x) for kk in k]
    p = sum(cc * v for cc, v in zip(c, pp))
    pi0 = [cc * v / p for cc, v in zip(c, pp)]
    pi1 = [cc * (1 - v) / (1 - p) for cc, v in zip(c, pp)]
    assert 0 < p < 1 and sum(pi0) == sum(pi1) == 1
    return p, pi0, pi1


def control(k, c, rho, x, y):
    z = raw(k, c, rho, x, y)
    p, pi0, pi1 = probabilities(k, c, x)
    q, qi0, qi1 = probabilities(k, c, y)
    tx, ty = raw(k, c, rho, x, x), raw(k, c, rho, y, y)
    kap0 = sum(v * v / w for v, w in zip(pi0, qi0))
    kap1 = sum(v * v / w for v, w in zip(pi1, qi1))
    assert kap0 >= 1 and kap1 >= 1
    ev = tx / ty
    ed = z / x
    e_delta = z * ty / tx ** 2
    assert kap1 / kap0 == e_delta
    dd = q / ev + 1 - q
    assert p * kap0 / ev + (1 - p) * kap1 == dd
    assert (1 - p) * e_delta == p * ed / (rho * ev)
    assert kap0 == rho * dd / (p / ev * (rho + ed))
    a = rho / (1 + rho)
    h0 = [a * v * v / (kap0 * w) for v, w in zip(pi0, qi0)]
    h1 = [(1 - a) * v * v / (kap1 * w) for v, w in zip(pi1, qi1)]
    assert sum(h0) == a and sum(h1) == 1 - a
    mass = [v + w for v, w in zip(h0, h1)]
    assert sum(mass) == 1 and all(v > 0 for v in mass)
    for kk, cc, u, v, mm in zip(k, c, h0, h1, mass):
        assert cc * u / mm == cc * kk * z / (1 + kk * z)
        assert cc * v / mm == cc / (1 + kk * z)
    # After cancellation of the target-mass linear log terms in(13),
    # every column has the same positive log argument. This is an
    # exact rational check of the remaining identity.
    sj = sum(cc * (1 + kk * y) / (1 + kk * x)
             for kk, cc in zip(k, c))
    row_argument = 1 - a + a * x / z
    for kk, cc, mm in zip(k, c, mass):
        argument = (1 + kk * z) * (1 + kk * y) / (1 + kk * x) ** 2 * cc / mm
        assert argument == sj / row_argument
    return len(k)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    fixtures = [
        ([3], [7], F(2)),
        ([F(1, 256), 256], [1, 1], F(1, 100)),
        ([F(1, 9), F(2, 3), 4], [2, 7, 5], F(1)),
        ([F(1, 2), 1, 2], [1, 1, 1], F(1)),
        ([1, 5, 25], [1, 1, 1], F(16, 9)),
        ([1, 1, 4, 9], [2, 3, 7, 11], F(3, 2)),
    ]
    counts = {"physical_models": 0, "actual_steps": 0,
              "column_projection_and_log_cancelled_work_entries": 0,
              "compatible_prefix_steps": 0}
    for kr, cr, rho in fixtures:
        k = list(map(F, kr))
        weights = list(map(F, cr))
        c = [v / sum(weights) for v in weights]
        for x, y in [(F(1), F(1)), (F(2), F(1, 3)),
                     (F(1, 7), F(11, 2))]:
            counts["column_projection_and_log_cancelled_work_entries"] += control(k, c, rho, x, y)
            counts["actual_steps"] += 1
        # These extra controls are actual consecutive positive-history
        # pairs. They are finite algebraic controls, not an energy probe.
        older, previous = F(1, 5), F(7, 3)
        for _ in range(3):
            current = raw(k, c, rho, previous, older)
            counts["column_projection_and_log_cancelled_work_entries"] += control(k, c, rho, current, previous)
            counts["actual_steps"] += 1
            counts["compatible_prefix_steps"] += 1
            older, previous = previous, current
        counts["physical_models"] += 1
    k, c, rho = [F(1, 256), F(256)], [F(1, 2)] * 2, F(1, 100)
    p1, *_ = probabilities(k, c, F(1))
    p2, *_ = probabilities(k, c, F(2))
    t1, t2 = raw(k, c, rho, F(1), F(1)), raw(k, c, rho, F(2), F(2))
    left = (1 - p1 + p1 * t1 / t2) * (1 - p2 + p2 * t2 / t1)
    a = rho / (1 + rho)
    right = (1 - a + a / 2) * (1 - a + 2 * a)
    assert (p1, p2, t1, t2) == (F(1, 2), F(22187, 44118), F(1, 100), F(21931, 1109350))
    assert left == F(66049, 58824) > F(11, 10)
    assert right == F(10251, 10201) < F(101, 100)
    assert left - right == F(70761025, 600063624) > 0
    root = Path(__file__).resolve().parents[3]
    paths = [Path(__file__).resolve(), root / "proofs/2xn/binary_velocity_information/PROOF.md"]
    record = {
        "status": "PASS exact binary velocity-information controls",
        "author": "agent2",
        "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "counts": counts,
        "diagonal_only_counterguard": {
            "left_product": str(left), "right_product": str(right),
            "positive_difference": str(left - right),
            "actual_cycle_asserted": False,
        },
        "source_hashes": {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
        "arithmetic": "Unbounded exact Fraction sums and positive rational log arguments; no logarithm approximation",
        "solver_calls": 0, "quadrature_calls": 0, "compiler_calls": 0,
        "scope": "Finite controls after the universal proof. The required cumulative ACTUAL-history budget remains unproved; no new decreasing energy, period cut or global convergence.",
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record, indent=2))


if __name__ == "__main__":
    main()
