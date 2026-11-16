#!/usr/bin/env python3
"""Exact finite-pool guidance for P=(0123)(4)(5) four-cycles.

The fixed columns are equal, so five projected response equations suffice.
SAT is only a candidate until original updates, intervals and formal binding
are independently checked. UNSAT concerns only the finite sampled pool.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import random

from high_precision_lp import solve
from rotating_search import encode, utc


def permute(q, k):
    return [q[(j - k) % 4] for j in range(4)] + q[4:]


def setup(q):
    d, e = permute(q, -1), permute(q, -2)
    z = [a * a / b for a, b in zip(d, e)]
    ratios = [a / b for a, b in zip(z, q)]
    alpha = sum(ratios) / 6
    target = [v / (6 * alpha) for v in ratios]
    assert target[4] == target[5]
    return z, alpha, target[:4] + [target[4] + target[5]]


def response(block, z):
    period, entries = block[:2]
    if len(block) == 3:
        assert block[2] == "rational"
        values = list(map(Q, entries))
    else:
        values = [Q(2) ** e for e in entries]
    moving, fixed = values[:-1], values[-1]
    assert len(moving) == period and period in (1, 2, 4)
    assert min(values)>0
    rows = [[moving[(j - i) % period] * z[j] for j in range(4)]
            + [fixed * z[4], fixed * z[5]] for i in range(period)]
    totals = list(map(sum, rows))
    B = [sum(row[j] / total for row, total in zip(rows, totals)) / period for j in range(6)]
    assert sum(B) == 1 and B[4] == B[5]
    return B[:4] + [B[4] + B[5]]


def structured_blocks(z, target):
    """Isolate both reflection-odd channels, with exact fixed-mass brackets."""
    delta = target[-1]
    assert 0 < delta < 1
    blocks = []
    for exponent in (0, 2, 4, 8, 12, 20, 32, 48, 64):
        h = Q(2)**exponent
        families = ([1, 1+h, 1+2*h, 1+3*h],
                    [1, 1+h, 2+3*h, 2+2*h])
        for moving in families:
            # The second family has equal opposite sums and a nonzero Q2.
            for seed in (moving, [moving[0], moving[3], moving[2], moving[1]]):
                denominators = [sum(seed[(j-i)%4]*z[j] for j in range(4))
                                for i in range(4)]
                low = delta*min(denominators)/(1-delta)
                high = delta*max(denominators)/(1-delta)
                for fixed_term in (low/2, low, (low+high)/2, high, 2*high):
                    fixed = fixed_term/(z[4]+z[5])
                    blocks.append((4, [str(Q(v)) for v in seed]+[str(fixed)], "rational"))
    return blocks


def chosen_direction_region(qexp):
    """Exact necessary-data guidance; rejected directions imply no result."""
    q = [Q(2) ** e for e in qexp]
    d, e = permute(q, -1), permute(q, -2)
    z = [a * a / b for a, b in zip(d, e)]
    raw = [a / b for a, b in zip(z, q)]
    for k in range(1, 4):
        zk, qk, xk = permute(z, k), permute(q, k), permute(qexp, k)
        if sum(a / b for a, b in zip(zk, q)) < sum(raw):
            return False
        if sum(h * (b - a) for h, a, b in zip(raw, qexp, xk)) > 0:
            return False
        ratios = [a / b for a, b in zip(zk, z)]
        if any(not (min(ratios) < a / b < max(ratios)) for a, b in zip(qk, q)):
            return False
    return True


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--queries", type=int, default=40)
    ap.add_argument("--seed-trials", type=int, default=512)
    ap.add_argument("--rng-seed", type=int, default=2401)
    ap.add_argument("--dps", type=int, default=120)
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--admissible-only", action="store_true")
    ap.add_argument("--seed-family", choices=("legacy", "chirality"), default="legacy",
                    help="Chirality decouples periods/spreads and adds rational odd-channel seeds")
    args = ap.parse_args()
    rng = random.Random(args.rng_seed)
    profiles = [[14, 13, 0, 9], [10, 0, 6, 11], [10, 0, 7, 12], [9, 0, 6, 10]]
    args.output.parent.mkdir(parents=True, exist_ok=True)
    counts = {}
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(encode(record)) + "\n")
            out.flush()
            if record["event"] != "query":
                print(json.dumps({k: encode(v) for k, v in record.items() if k not in ("weights", "blocks")}), flush=True)

        emit({"event": "start", "time_utc": utc(), "columns": 6, "period": 4,
              "permutation": [3, 0, 1, 2, 4, 5], "projected_equations": 5,
              "column_marginals": "uniform1/6; fixed columns equal",
              "arithmetic": f"mpmath{args.dps}digit basis guidance, exact Fraction primal/dual checks",
              "queries": args.queries, "rng_seed": args.rng_seed,
              "seed_family": args.seed_family,
              "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()})
        rejected = 0
        for trial in range(args.queries):
            moving_q = profiles[trial % len(profiles)] if trial < 16 else rng.sample(range(26), 4)
            moving_q = [v - min(moving_q) for v in moving_q]
            qexp = moving_q + [0, 0]
            while args.admissible_only and not chosen_direction_region(qexp):
                rejected += 1
                moving_q = rng.sample(range(26), 4)
                moving_q = [v - min(moving_q) for v in moving_q]
                qexp = moving_q + [0, 0]
            q = [Q(2) ** e for e in qexp]
            assert all(permute(q, k) != q for k in range(1, 4))
            z, alpha, target = setup(q)
            blocks = [(1, [0, e]) for e in range(-40, 41, 2)]
            for seed_index in range(args.seed_trials):
                period = 2 if seed_index % 4 == 0 else 4
                spread = ([12, 24, 40, 64][seed_index % 4] if args.seed_family == "legacy"
                          else rng.choice([12, 24, 40, 64]))
                exps = [rng.randrange(spread + 1) for _ in range(period + 1)]
                low = min(exps)
                blocks.append((period, [e - low for e in exps]))
            blocks = [(period, list(exps)) for period, exps in dict.fromkeys((d, tuple(e)) for d, e in blocks)]
            if args.seed_family == "chirality":
                blocks.extend(structured_blocks(z, target))
            columns = [response(block, z) for block in blocks]
            result = solve(columns, target, args.dps)
            counts[result["status"]] = counts.get(result["status"], 0) + 1
            emit({"event": "query", "time_utc": utc(), "trial": trial, "q_exponents": qexp,
                  "blocks": blocks, "projected_target": target, "alpha": alpha,
                  "solver": result, "rejected_direction_draws": rejected,
                  "scope": "Exact fixed finite-pool interpolation only"})
            if result["status"] == "sat":
                chosen = [blocks[i] for i in result["support"]]
                emit({"event": "candidate", "time_utc": utc(), "columns": 6, "period": 4,
                      "q_exponents": qexp, "blocks": chosen, "weights": result["weights"],
                      "rows": sum(block[0] for block in chosen),
                      "verification": "Exact positive interpolation candidate; original/interval/Lean checks pending"})
                break
        emit({"event": "stop", "time_utc": utc(), "counts": counts,
              "scope": "Finite-pool search only; no global p4 or column-count conclusion"})


if __name__ == "__main__":
    main()
