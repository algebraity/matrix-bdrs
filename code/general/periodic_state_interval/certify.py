#!/usr/bin/env python3
"""Generate a rational positive-state certificate from numerical guidance.

The inverse is estimated through the logarithmic monodromy. The replay
checker instead differentiates the raw rational pair map by quotient rules.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

import check as replay

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import merge_six_columns as numerical


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def period_system(K, r, c, state, period):
    d = len(c) - 1
    cur, prev = state[:d], state[d:]
    A = mp.eye(2 * d)
    for _ in range(period):
        cur, prev, L = numerical.log_step(K, r, c, cur, prev)
        A = L * A
    F = mp.matrix([a - b for a, b in zip(cur + prev, state)])
    return max(abs(x) for x in F), F, A - mp.eye(2 * d)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("candidate", type=Path)
    parser.add_argument("--dps", type=int, default=250)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    assert not args.output.exists(), "Preserve frozen certificates"
    mp.mp.dps = mp.iv.dps = args.dps
    started = replay.utc()
    raw = args.candidate.read_bytes()
    if args.candidate.suffix == ".jsonl":
        data = next(row for row in map(json.loads, raw.splitlines()) if row.get("event") == "approximate_candidate")
    else:
        data = json.loads(raw)
    Kq = [list(map(Q, row)) for row in data["kernel"]]
    rq, cq = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    assert min(rq) > 0 and min(cq) > 0 and sum(rq) == sum(cq) == 1
    current, previous = list(map(Q, data["current"])), list(map(Q, data["previous"]))
    assert len(current) == len(previous) == len(cq) and min(current + previous) > 0
    current = [x / current[-1] for x in current]
    previous = [x / previous[-1] for x in previous]
    state = [mp.log(number(x)) for x in current[:-1] + previous[:-1]]
    K, r, c = [[number(x) for x in row] for row in Kq], list(map(number, rq)), list(map(number, cq))
    period = data["period"]
    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    for iterations in range(60):
        error, F, J = period_system(K, r, c, state, period)
        if error < tolerance:
            break
        delta = mp.lu_solve(J, F)
        size = max(abs(x) for x in delta)
        step = min(mp.mpf(1), 2 / size) if size else mp.mpf(1)
        for _ in range(40):
            trial = [v - step * x for v, x in zip(state, delta)]
            if period_system(K, r, c, trial, period)[0] < error:
                state = trial
                break
            step /= 2
        else:
            raise ValueError("Fixed rational model could not be refined")
    else:
        raise ValueError("Numerical refinement iteration limit")
    centers = [Q(mp.nstr(mp.exp(x), args.dps - 20)) for x in state]
    center_logs = [mp.log(number(x)) for x in centers]
    _, F, Jlog = period_system(K, r, c, center_logs, period)
    dim = len(centers)
    J = mp.matrix([[mp.exp(F[i]) * (Jlog[i, j] + int(i == j)) - int(i == j)
                    for j in range(dim)] for i in range(dim)])
    inverse = J ** -1
    C = [[Q(mp.nstr(inverse[i, j], args.dps - 30)) for j in range(dim)] for i in range(dim)]
    replay.nonsingular(C)
    certificate = {"shape": [len(rq), len(cq)], "period": period,
                   "kernel": [[str(x) for x in row] for row in Kq],
                   "row_marginals": list(map(str, rq)), "column_marginals": list(map(str, cq)),
                   "state_centers": list(map(str, centers)),
                   "rational_preconditioner": [[str(x) for x in row] for row in C],
                   "state_order": "current first, previous second; final coordinate fixed at one",
                   "source_sha256": hashlib.sha256(raw).hexdigest(),
                   "generator_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                   "numerical_log_step_sha256": numerical.RUNTIME_SOURCE_SHA256,
                   "replay_checker_sha256": hashlib.sha256(Path(replay.__file__).read_bytes()).hexdigest()}
    failures = []
    for exponent in range(20, min(151, args.dps - 60), 10):
        certificate["normalized_state_radius"] = str(Q(1, 10 ** exponent))
        try:
            result = replay.replay(certificate, args.dps)
        except AssertionError as error:
            failures.append({"radius_exponent": exponent, "reason": str(error)})
            continue
        certificate.update({"started_utc": started, "stopped_utc": replay.utc(),
                            "interval_decimal_digits": args.dps, "mpmath_version": mp.__version__,
                            "numerical_refinement_iterations": iterations,
                            "failed_larger_radii": failures, "verified_bounds": result})
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(certificate, indent=2) + "\n")
        print(json.dumps({"status": "PASS", "shape": certificate["shape"], "period": period,
                          "normalized_state_radius": certificate["normalized_state_radius"],
                          "phase_pairs_separated": result["phase_pairs_separated"],
                          "started_utc": started, "stopped_utc": certificate["stopped_utc"],
                          "certificate_sha256": hashlib.sha256(args.output.read_bytes()).hexdigest()}), flush=True)
        break
    else:
        raise ValueError(f"No tested interval radius succeeded: {failures}")


if __name__ == "__main__":
    main()
