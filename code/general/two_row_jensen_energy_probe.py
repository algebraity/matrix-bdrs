#!/usr/bin/env python3
"""Probe proposed two-row Jensen energies; certify increases with intervals.

An increase rejects a proposed Lyapunov function, not BDRS convergence.
The high precision scan guides the search; only the exact-input directed
interval replay supports a reported obstruction.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import json
from pathlib import Path
import random
import sys

import mpmath as mp


def utc():
    return datetime.now(timezone.utc).isoformat()


def dyadic(value):
    sign, mantissa, exponent, _ = value
    return (-1 if sign else 1) * Q(mantissa) * Q(2) ** exponent


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    if isinstance(value, list):
        return [encode(v) for v in value]
    return value


def gap(k, c, rho, x, y, z, candidate, ctx):
    def number(q):
        return ctx.mpf(q.numerator) / ctx.mpf(q.denominator)

    def phi(v):
        return sum(number(cj) * ctx.log(1 + number(kj * v))
                   for kj, cj in zip(k, c))

    def potential(v):
        return phi(v) - number(rho / (1 + rho)) * ctx.log(number(v))

    def jensen(u, v):
        expectation = sum(cj * (1 + kj * v) / (1 + kj * u)
                          for kj, cj in zip(k, c))
        return ctx.log(number(expectation)) + phi(u) - phi(v)

    def energy(u, v):
        return potential(u) + (jensen(u, v) if candidate == "E1" else jensen(v, u))

    return energy(z, x) - energy(x, y)


def inspect(k, c, rho, x, y, candidate):
    assert all(v > 0 for v in k + c + [rho, x, y]) and sum(c) == 1
    numerator = sum(cj * (1 + kj * y) / (1 + kj * x) ** 2
                    for kj, cj in zip(k, c))
    denominator = sum(cj * kj * (1 + kj * y) / (1 + kj * x) ** 2
                      for kj, cj in zip(k, c))
    z = rho * numerator / denominator
    assert all(rho / max(k) < v < rho / min(k) for v in [x, y, z])
    guide = gap(k, c, rho, x, y, z, candidate, mp.mp)
    if guide <= mp.mpf("1e-30"):
        return None
    enclosure = gap(k, c, rho, x, y, z, candidate, mp.iv)
    lower, upper = map(dyadic, enclosure._mpi_)
    if lower <= 0:
        return None
    return {"candidate": candidate, "k": k, "c": c, "rho": rho,
            "current": x, "previous": y, "next": z,
            "interval_lower": lower, "interval_upper": upper,
            "interval_display": str(enclosure), "discovered_utc": utc(),
            "claim": "One-step energy increase only; no divergence claim"}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--trials", type=int, default=10000)
    ap.add_argument("--rng-seed", type=int, default=2261)
    ap.add_argument("--candidate", choices=["E1", "E2", "both"], default="both")
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    if args.trials < 1:
        ap.error("--trials must be positive")
    sys.set_int_max_str_digits(0)
    mp.mp.dps = 80
    mp.iv.dps = 150
    rng = random.Random(args.rng_seed)
    pending = {"E1", "E2"} if args.candidate == "both" else {args.candidate}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(encode(record)) + "\n")
            out.flush()

        emit({"event": "start", "time_utc": utc(), "trials": args.trials,
              "rng_seed": args.rng_seed, "mpmath_version": mp.__version__,
              "guidance_digits": 80, "interval_digits": 150})
        for trial in range(args.trials):
            n = rng.randrange(3, 9)
            exponents = [rng.randrange(-50, 51) for _ in range(n)]
            if len(set(exponents)) < 2:
                continue
            k = [Q(2) ** e for e in exponents]
            masses = [Q(2) ** rng.randrange(-20, 21) for _ in k]
            c = [v / sum(masses) for v in masses]
            rho_exponent = rng.randrange(-20, 21)
            rho = Q(2) ** rho_exponent
            low, high = rho_exponent - max(exponents), rho_exponent - min(exponents)
            if high - low < 2:
                continue
            x, y = [Q(2) ** rng.randrange(low + 1, high) for _ in range(2)]
            for candidate in sorted(pending):
                record = inspect(k, c, rho, x, y, candidate)
                if record:
                    record.update({"event": "certified_increase", "trial": trial})
                    emit(record)
                    pending.remove(candidate)
                    print(json.dumps({"event": "certified_increase", "trial": trial,
                                      "candidate": candidate,
                                      "interval": record["interval_display"]}), flush=True)
            if not pending:
                break
        emit({"event": "stop", "time_utc": utc(), "completed_trials": trial + 1,
              "candidates_without_obstruction": sorted(pending),
              "scope": "Finite probe; no monotonicity inferred from no obstruction"})


if __name__ == "__main__":
    main()
