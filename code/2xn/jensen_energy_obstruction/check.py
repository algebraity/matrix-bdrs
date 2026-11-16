#!/usr/bin/env python3
"""Independently replay a shared obstruction to two Jensen energies.

This checks one step of the exact two-row recurrence, then directed
interval energy differences. It makes no nonconvergence assertion.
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
    data = json.loads((root / "results/2xn/jensen_energy_obstruction/certificate.json").read_text())
    k, c = [list(map(Q, data[key])) for key in ("k", "c")]
    rho, x, y, z = [Q(data[key]) for key in ("rho", "current", "previous", "next")]
    assert all(v > 0 for v in k + c + [rho, x, y, z]) and sum(c) == 1
    A = sum(cj / (1 + kj * x) ** 2 for kj, cj in zip(k, c))
    B = sum(cj * kj / (1 + kj * x) ** 2 for kj, cj in zip(k, c))
    C = sum(cj * kj ** 2 / (1 + kj * x) ** 2 for kj, cj in zip(k, c))
    assert z == rho * (A + y * B) / (B + y * C)
    assert all(rho / max(k) < v < rho / min(k) for v in (x, y, z))
    mp.iv.dps = 150

    def iv(q):
        return mp.iv.mpf(q.numerator) / mp.iv.mpf(q.denominator)

    def phi(v):
        return sum(iv(cj) * mp.iv.log(1 + iv(kj * v)) for kj, cj in zip(k, c))

    def potential(v):
        return phi(v) - iv(rho / (1 + rho)) * mp.iv.log(iv(v))

    def jensen(u, v):
        logs = [mp.iv.log(1 + iv(kj * v)) - mp.iv.log(1 + iv(kj * u)) for kj in k]
        mean = sum(iv(cj) * lj for cj, lj in zip(c, logs))
        expectation = sum(cj * (1 + kj * v) / (1 + kj * u) for kj, cj in zip(k, c))
        return mp.iv.log(iv(expectation)) - mean

    bounds = {}
    for name, threshold in (("E1", Q(3, 50)), ("E2", Q(3, 2))):
        def energy(u, v):
            return potential(u) + (jensen(u, v) if name == "E1" else jensen(v, u))

        gap = energy(z, x) - energy(x, y)
        lower, upper = map(dyadic, gap._mpi_)
        assert lower > threshold
        published = data["energy_gaps"][name]
        assert Q(published["lower"]) > threshold
        assert lower <= Q(published["upper"]) and Q(published["lower"]) <= upper
        bounds[name] = {"threshold": str(threshold), "lower": str(lower), "upper": str(upper)}
    print(json.dumps({"status": "PASS: both proposed Jensen energies increase",
                      "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
                      "mpmath_version": mp.__version__, "interval_decimal_digits": mp.iv.dps,
                      "bounds": bounds, "scope": "Energy obstruction only; no BDRS divergence claim"}, indent=2))


if __name__ == "__main__":
    main()
