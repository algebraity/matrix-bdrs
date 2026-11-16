#!/usr/bin/env python3
"""Make row marginals uniform while positive kernel ratios remain free.

The unchanged generic column model is used at an exact duplicate-pair
endpoint. This provides all original kernel row ratios and two harmless
nilpotent state coordinates. Row log ratios follow (1-t)*source_theta.
The reported/certified endpoint has the original number of columns.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_periodic_cycle_columns as model
import merge_six_columns as fixed
from rotating_search import utc

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = model.RUNTIME_SOURCE_SHA256


def expand(guess, theta, parameter, state_dimension):
    return guess[:state_dimension] + [(1 - parameter) * x for x in theta] + guess[state_dimension:]


def evaluate(base, c, theta, parameter, guess):
    dimension = 2 * (len(c) - 1)
    values = expand(guess, theta, parameter, dimension)
    error, F, J, phases = model.evaluate(base, c, len(c) - 2, mp.mpf(1), values)
    indices = list(range(dimension)) + list(range(dimension + len(theta), len(values)))
    projected = mp.matrix([[J[i, j] for j in indices] for i in range(dimension)])
    return error, F, projected, phases


def correct(base, c, theta, parameter, guess, tolerance):
    for iteration in range(80):
        error, F, J, phases = evaluate(base, c, theta, parameter, guess)
        if error < tolerance:
            gap = min(max(abs(a - b) for a, b in zip(phases[i], phases[j])) for i in range(6) for j in range(i))
            return (guess, error, iteration, "corrected") if gap >= mp.mpf("1e-5") else (None, error, iteration, "phase collapse")
        try:
            delta = J.T * mp.lu_solve(J * J.T, F)
        except (ZeroDivisionError, ValueError):
            return None, error, iteration, "rank loss"
        size = max(abs(x) for x in delta)
        step = min(mp.mpf(1), 2 / size) if size else mp.mpf(1)
        for _ in range(35):
            trial = [v - step * x for v, x in zip(guess, delta)]
            if max(abs(x) for x in trial) < 1024 and evaluate(base, c, theta, parameter, trial)[0] < error:
                guess = trial
                break
            step /= 2
        else:
            return None, error, iteration, "line search stalled"
    return None, error, 80, "iteration limit"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source_certificate", type=Path)
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=300)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    raw = args.source_certificate.read_bytes()
    data = json.loads(raw)
    Kq = [list(map(Q, row)) for row in data["kernel"]]
    rq, cq = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n = len(rq), len(cq)
    assert data["shape"] == [m, n] and data["period"] == 6 and n >= 2
    assert len(Kq) == m and all(len(row) == n and min(row) > 0 for row in Kq)
    assert min(rq) > 0 and sum(rq) == 1 and cq == [Q(1, n)] * n
    embedded = [row[:-1] + [row[-1] / 2, row[-1] / 2] for row in Kq]
    c_q = cq[:-1] + [cq[-1] / 2, cq[-1] / 2]
    base, c = [list(map(fixed.number, row)) for row in embedded], list(map(fixed.number, c_q))
    theta = [mp.log(fixed.number(x / rq[-1])) for x in rq[:-1]]
    state = [mp.log(fixed.number(Q(x))) for x in data["state_centers"]]
    assert len(state) == 2 * (n - 1)
    guess = state[:n - 1] + [mp.mpf(0)] + state[n - 1:] + [mp.mpf(0)]
    guess += [mp.mpf(0)] * (m * (n - 1))
    dimension = 2 * n
    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omit = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omit}), flush=True)

        emit({"event": "start", "time_utc": utc(), "source": str(args.source_certificate),
              "source_sha256": hashlib.sha256(raw).hexdigest(), "checker_sha256": RUNTIME_SOURCE_SHA256,
              "model_sha256": MODEL_SHA256, "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256,
              "actual_shape": [m, n], "computational_shape": [m, n + 1],
              "period": 6, "variables": len(guess), "equations": dimension, "dps": args.dps,
              "mpmath_version": mp.__version__, "row_mass_path": "Normalized log ratios=(1-t)*source log ratios; exact uniform at1",
              "scope": "Numerical guidance only; duplicate-pair embedding compresses to original actual shape before candidate"})
        t, step, attempts = mp.mpf(0), mp.mpf("0.025"), 0
        result, error, iterations, reason = correct(base, c, theta, t, guess[:], tolerance)
        if result is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        else:
            guess = result
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t), "residual": str(error), "iterations": iterations, "log_variables": list(map(str, guess))})
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t + step)
                result, error, iterations, reason = correct(base, c, theta, goal, guess[:], tolerance)
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal), "new_step": str(step), "residual": str(error), "iterations": iterations, "reason": reason})
                    if step < mp.mpf(2) ** -60:
                        break
                    continue
                guess, t = result, goal
                emit({"event": "progress", "time_utc": utc(), "parameter": str(t), "residual": str(error), "iterations": iterations, "log_variables": list(map(str, guess))})
                step = min(mp.mpf("0.05"), step * mp.mpf("1.35"))
            if t == 1:
                values = expand(guess, theta, t, dimension)
                K, _, _ = model.physical_data(base, c, n - 1, mp.mpf(1), values)
                kernel = [[Q(mp.nstr(row[j], args.dps)) for j in range(n - 1)] + [2 * Q(mp.nstr(row[n - 1], args.dps))] for row in K]
                kernel = [[x / sum(row) for x in row] for row in kernel]
                initial = [guess[j] - guess[n - 1] for j in range(n - 1)] + [guess[n + j] - guess[2 * n - 1] for j in range(n - 1)]
                row_q, col_q = [Q(1, m)] * m, [Q(1, n)] * n
                refined, error, iterations, reason = fixed.correct([list(map(fixed.number, row)) for row in kernel], list(map(fixed.number, row_q)), list(map(fixed.number, col_q)), initial, tolerance)
                if refined is not None:
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [m, n], "period": 6,
                          "kernel": [[str(x) for x in row] for row in kernel], "row_marginals": list(map(str, row_q)), "column_marginals": list(map(str, col_q)),
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:n - 1]] + ["1"], "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[n - 1:]] + ["1"],
                          "relative_log_residual": str(error), "verification": "Approximate uniform-row/column fixed-rational endpoint; interval/phase/original checks required"})
                else:
                    emit({"event": "endpoint_recorrection_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite uniform-marginal guidance only; no absence or convergence claim"})


if __name__ == "__main__":
    main()
