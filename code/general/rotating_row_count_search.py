#!/usr/bin/env python3
"""Explore exact feasible block bases for a smaller rotating six-cycle.

Every accepted pivot preserves exact positive interpolation. A candidate
still requires independent original-iteration, interval and Lean checks.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random

from reduce_cycle import basis, dot
from rotating_search import block_column, encode, setup, utc


def normalize(seed):
    seed = [e - min(seed) for e in seed]
    for d in (1, 2, 3):
        if len(seed) % d == 0 and all(seed[j] == seed[j % d] for j in range(len(seed))):
            return seed[:d]
    return seed


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("parameters", type=Path)
    ap.add_argument("--steps", type=int, default=10000)
    ap.add_argument("--rng-seed", type=int, default=2262)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    data = json.loads(args.parameters.read_text())
    initial = [normalize(s) for s in data.get("seeds", data.get("seed_exponents"))]
    qexp = data["q_exponents"]
    assert len(qexp) == 6 and len(initial) == 6
    z, _, p = setup([Q(2) ** e for e in qexp])
    best_seeds = [s[:] for s in initial]
    seeds = [s[:] for s in initial]
    inverse, weights = basis(seeds, z, p)
    best = sum(map(len, seeds))
    rng = random.Random(args.rng_seed)
    accepted = 0
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(encode(record)) + "\n")
            out.flush()
            print(json.dumps({k: encode(v) for k, v in record.items() if k != "weights"}), flush=True)

        emit({"event": "start", "time_utc": utc(), "initial_rows": best,
              "q_exponents": qexp, "steps": args.steps, "rng_seed": args.rng_seed,
              "arithmetic": "unbounded exact rational, positive simplex basis pivots"})
        for step in range(args.steps):
            if step and step % 1000 == 0:
                seeds = [s[:] for s in best_seeds]
                inverse, weights = basis(seeds, z, p)
            if rng.randrange(10) < 4:
                source = rng.choice(seeds)
                candidate = (source * (6 // len(source)))[:6]
                for _ in range(rng.randrange(1, 4)):
                    j = rng.randrange(6)
                    candidate[j] += rng.randrange(-8, 9)
            else:
                d = rng.choice([1, 2, 3, 3, 3])
                spread = rng.randrange(8, 61)
                candidate = [rng.randrange(spread + 1) for _ in range(d)]
            candidate = normalize(candidate)
            if candidate in seeds:
                continue
            column = block_column(candidate, z)
            direction = [dot(row, column) for row in inverse]
            assert sum(direction) == 1
            length, leaving = min((weights[i] / yi, i)
                                  for i, yi in enumerate(direction) if yi > 0)
            new_rows = sum(map(len, seeds)) - len(seeds[leaving]) + len(candidate)
            if new_rows > best + 3:
                continue
            if new_rows > sum(map(len, seeds)) and rng.randrange(10):
                continue
            new_weights = [wi - length * yi for wi, yi in zip(weights, direction)]
            new_weights[leaving] = length
            if min(new_weights) <= 0:
                continue
            proposed = [s[:] for s in seeds]
            proposed[leaving] = candidate
            new_inverse, checked_weights = basis(proposed, z, p)
            assert checked_weights == new_weights
            seeds, inverse, weights = proposed, new_inverse, new_weights
            accepted += 1
            if new_rows < best:
                best, best_seeds = new_rows, [s[:] for s in seeds]
                emit({"event": "candidate", "time_utc": utc(), "step": step,
                      "rows": best, "columns": 6, "period": 6,
                      "q_exponents": qexp, "seeds": seeds, "weights": weights,
                      "verification": "Exact positive interpolation only; separate full certification required"})
            if step % 1000 == 0:
                emit({"event": "progress", "time_utc": utc(), "step": step,
                      "accepted": accepted, "best_rows": best})
        emit({"event": "stop", "time_utc": utc(), "accepted": accepted,
              "best_rows": best,
              "scope": "Finite local basis exploration; no lower bound on failing rows"})


if __name__ == "__main__":
    main()
