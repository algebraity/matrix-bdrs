#!/usr/bin/env python3
"""Exact rotating-cycle pool search. Raw runs belong in .work.

All coefficients, candidates, and separators use Fraction arithmetic.
SAT is only a candidate until original BDRS/interval/formal checks pass.
UNSAT here concerns a fixed finite seed pool, never an entire matrix shape.
"""
import argparse
import datetime as dt
from fractions import Fraction as Q
import json
from pathlib import Path
import random
import sys
import time


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="microseconds")


def encode(x):
    if isinstance(x, Q):
        return str(x)
    if isinstance(x, (tuple, list)):
        return [encode(v) for v in x]
    if isinstance(x, dict):
        return {k: encode(v) for k, v in x.items()}
    return x


def rotate(q, k):
    return [q[(j-k) % len(q)] for j in range(len(q))]


def setup(q):
    n = len(q)
    d, e = rotate(q, -1), rotate(q, -2)
    z = [a*a/b for a, b in zip(d, e)]
    ratios = [a/b for a, b in zip(z, q)]
    alpha = sum(ratios)/n
    p = [v/(n*alpha) for v in ratios]
    return z, alpha, p


def block_column(exponents, z, base=Q(2)):
    n, d = len(z), len(exponents)
    assert n % d == 0
    seed = [base**e for e in exponents]
    rows = [[seed[(j-i) % d]*z[j] for j in range(n)] for i in range(d)]
    den = [sum(row) for row in rows]
    return [sum((rows[i][j]/den[i] for i in range(d)), Q(0))/d
            for j in range(n)]


def exact_solve(z3, columns, p, timeout_ms, dual=True):
    size = len(columns)
    w = [z3.Real(f"w_{i}") for i in range(size)]
    s = z3.SolverFor("QF_LRA")
    s.set(timeout=timeout_ms)
    for j in range(len(p)):
        s.add(z3.Sum([z3.RealVal(str(columns[i][j]))*w[i]
                      for i in range(size)]) == z3.RealVal(str(p[j])))
    for value in w:
        s.add(value >= 0)
    started = utc()
    start = time.monotonic()
    status = s.check()
    result = {"status": str(status), "started": started, "stopped": utc(),
              "elapsed_seconds": str(time.monotonic()-start),
              "variables": size, "assertions": len(s.assertions())}
    if status == z3.sat:
        model = s.model()
        weights = [Q(str(model.eval(v, model_completion=True))) for v in w]
        assert min(weights) >= 0 and sum(weights) == 1
        assert all(sum(columns[i][j]*weights[i] for i in range(size)) == p[j]
                   for j in range(len(p)))
        result["support"] = [i for i, v in enumerate(weights) if v]
        result["weights"] = [v for v in weights if v]
        result["exact_primal_checked"] = True
    elif status == z3.unsat and dual:
        # Obtain a small rational separator; its signs are checked independently.
        y = [z3.Real(f"separator_{j}") for j in range(len(p))]
        sep = z3.SolverFor("QF_LRA")
        sep.set(timeout=timeout_ms)
        for col in columns:
            sep.add(z3.Sum([z3.RealVal(str(b))*v for b, v in zip(col, y)]) >= 0)
        sep.add(z3.Sum([z3.RealVal(str(b))*v for b, v in zip(p, y)]) <= -1)
        sep_status = sep.check()
        result["dual_status"] = str(sep_status)
        if sep_status == z3.sat:
            model = sep.model()
            separator = [Q(str(model.eval(v, model_completion=True))) for v in y]
            values = [sum(a*b for a, b in zip(col, separator)) for col in columns]
            target = sum(a*b for a, b in zip(p, separator))
            assert min(values) >= 0 and target <= -1
            result["separator"] = separator
            result["separator_target"] = target
            result["separator_min_column"] = min(values)
            result["exact_pool_infeasibility_checked"] = True
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--columns", type=int, default=4)
    ap.add_argument("--q-trials", type=int, default=100)
    ap.add_argument("--seed-trials", type=int, default=128)
    ap.add_argument("--q-spread", type=int, default=20)
    ap.add_argument("--exponent-spread", type=int, default=40)
    ap.add_argument("--rng-seed", type=int, default=1)
    ap.add_argument("--timeout-ms", type=int, default=10000)
    ap.add_argument("--z3-path", type=Path, default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--known-q", action="store_true")
    ap.add_argument("--no-dual", action="store_true")
    ap.add_argument("--engine", choices=["z3","mp"], default="z3")
    ap.add_argument("--dps", type=int, default=80)
    ap.add_argument("--q-exponents", type=str)
    ap.add_argument("--scaled-known-q", action="store_true")
    args = ap.parse_args()
    sys.path.insert(0, str(args.z3_path))
    import z3
    args.output.parent.mkdir(parents=True, exist_ok=True)
    rng = random.Random(args.rng_seed)
    n = args.columns
    divisors = [d for d in range(1, n+1) if n % d == 0]
    if args.known_q:
        assert n == 6
    with args.output.open("w") as out:
        def emit(value):
            line = json.dumps(encode(value))
            out.write(line+"\n")
            out.flush()
            if value.get("event") != "query":
                # The exact data remain in the scratch stream; keep terminal output small.
                print(json.dumps({k: encode(v) for k, v in value.items()
                                  if k not in ("weights", "q")}), flush=True)
        emit({"event": "start", "time_utc": utc(), "args": {k: str(v) for k,v in vars(args).items()},
              "solver": z3.get_full_version(), "arithmetic": "exact rational, unbounded integer precision"})
        for trial in range(args.q_trials):
            if args.q_exponents:
                qexp=list(map(int,args.q_exponents.split(",")))
                assert len(qexp)==n
            elif args.scaled_known_q:
                assert n==6
                scale=rng.randrange(3,11)
                qexp=[max(0,(v*scale+5)//10+rng.choice([-1,0,0,1])) for v in [8,13,15,11,0,2]]
            else:
                qexp = [8, 13, 15, 11, 0, 2] if args.known_q else rng.sample(range(args.q_spread+1), n)
            qexp = [v-min(qexp) for v in qexp]
            q = [Q(2)**e for e in qexp]
            z, alpha, p = setup(q)
            seeds = [[0]]
            if args.known_q:
                seeds += [[20,0,18,10,16,18], [0,21,24,26,29,16],
                          [0,28,3,28,11,28], [0,0,1,21,34,10],
                          [3,10,0,20,26,32], [1,4,0,1,2,3]]
            for k in range(args.seed_trials):
                # Include smaller cyclic blocks while favoring unrestricted blocks.
                d = divisors[k % len(divisors)] if k % 3 == 0 else n
                spread = max(1, args.exponent_spread*(1+k % 4)//4)
                row = [rng.randrange(spread+1) for _ in range(d)]
                lo = min(row)
                seeds.append([x-lo for x in row])
            seeds = [list(s) for s in dict.fromkeys(tuple(s) for s in seeds)]
            B = [block_column(seed, z) for seed in seeds]
            if args.engine=="mp":
                from high_precision_lp import solve
                result=solve(B,p,args.dps)
            else:
                result = exact_solve(z3, B, p, args.timeout_ms, not args.no_dual)
            record = {"event": "query", "time_utc": utc(), "trial": trial, "n":n,
                      "q_exponents": qexp, "q":q, "z":z, "alpha":alpha, "p":p,
                      "seeds":seeds, "solver":result,
                      "verification": "exact finite-pool check only; no general convergence inference"}
            emit(record)
            if result["status"] == "sat":
                candidate = {"event":"candidate", "time_utc":utc(), "n":n,
                             "q_exponents":qexp, "q":q,
                             "seeds":[seeds[i] for i in result["support"]],
                             "weights":result["weights"],
                             "rows":sum(len(seeds[i]) for i in result["support"]),
                             "verification":"candidate; exact original orbit and interval/Lean checks required"}
                emit(candidate)
        emit({"event":"stop", "time_utc":utc()})


if __name__ == "__main__":
    main()
