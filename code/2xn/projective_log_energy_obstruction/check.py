#!/usr/bin/env python3
"""Replay the exact-input obstruction to one proposed two-row energy.

This certifies a one-step energy increase, not a BDRS periodic orbit.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import json
from pathlib import Path

import mpmath as mp


def dyadic(value):
    sign, mantissa, exponent, _ = value
    return (-1 if sign else 1) * Q(mantissa) * Q(2) ** exponent


def main():
    started = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    data = json.loads((root / "results/2xn/projective_log_energy_obstruction/certificate.json").read_text())
    k = list(map(Q, data["k"]))
    c = list(map(Q, data["c"]))
    rho, x, y = map(Q, (data["rho"], data["current"], data["previous"]))
    assert all(value > 0 for value in k + c + [rho, x, y])
    assert sum(c) == 1
    numerator = sum(cj * (1 + kj * y) / (1 + kj * x) ** 2 for kj, cj in zip(k, c))
    denominator = sum(cj * kj * (1 + kj * y) / (1 + kj * x) ** 2 for kj, cj in zip(k, c))
    z = rho * numerator / denominator
    assert z == Q(data["next"])
    # All three row ratios are strictly inside the positive Sinkhorn image interval.
    assert all(rho / max(k) < u < rho / min(k) for u in [y, x, z])
    mp.iv.dps = 150

    def iv(value):
        return mp.iv.mpf(value.numerator) / mp.iv.mpf(value.denominator)

    a = rho / (1 + rho)

    def energy(current, previous):
        potential = sum(iv(cj) * mp.iv.log(1 + iv(kj) * iv(current)) for kj, cj in zip(k, c))
        potential -= iv(a) * mp.iv.log(iv(current))
        velocity = [mp.iv.log(1 + iv(kj) * iv(previous)) - mp.iv.log(1 + iv(kj) * iv(current)) for kj in k]
        mean = sum(iv(cj) * vj for cj, vj in zip(c, velocity))
        return potential + sum(iv(cj) * (vj - mean) ** 2 for cj, vj in zip(c, velocity)) / 2

    gap = energy(z, x) - energy(x, y)
    lower, upper = map(dyadic, gap._mpi_)
    assert lower > Q(1, 3)
    # Check the published interval too; equality need not survive library upgrades.
    assert Q(data["interval_lower"]) > Q(1, 3)
    assert lower <= Q(data["interval_upper"]) and Q(data["interval_lower"]) <= upper
    print(json.dumps({
        "status": "PASS: candidate energy increases by more than 1/3",
        "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "mpmath_version": mp.__version__,
        "interval_decimal_digits": mp.iv.dps,
        "lower": str(lower),
        "upper": str(upper),
    }, indent=2))


if __name__ == "__main__":
    main()
