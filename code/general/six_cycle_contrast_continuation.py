#!/usr/bin/env python3
"""Guide a rotating18 cycle toward lower entry contrast, varying q.

All guidance is high precision. A rounded fixed-seed candidate must be
independently interval-certified before any new counterexample claim.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path

import mpmath as mp

from rotating_search import utc


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def equations(seeds, weights, t, free_weights=False):
    q = [mp.exp(v) for v in t[:5]] + [mp.mpf(1)]
    if free_weights:
        weights = [mp.exp(v) for v in t[5:]]
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    ratios = [z[j] / q[j] for j in range(6)]
    p = [v / sum(ratios) for v in ratios]
    B = [mp.mpf(0)] * 6
    second = mp.matrix(6)
    block_columns = []
    for seed, weight in zip(seeds, weights):
        size = len(seed)
        column = [mp.mpf(0)] * 6
        for i in range(size):
            row = [seed[(j - i) % size] * z[j] for j in range(6)]
            P = [v / sum(row) for v in row]
            for j in range(6):
                B[j] += weight * P[j] / size
                column[j] += P[j] / size
                for h in range(6):
                    second[j, h] += weight * P[j] * P[h] / size
        block_columns.append(column)
    dimension = 6 if free_weights else 5
    derivative = mp.matrix(dimension, len(t))
    for j in range(dimension):
        for h in range(5):
            a = [2 * int(h == (k + 1) % 6) - int(h == (k + 2) % 6) for k in range(6)]
            b = [a[k] - int(h == k) for k in range(6)]
            dB = sum(((B[j] if j == k else 0) - second[j, k]) * a[k] for k in range(6))
            dp = p[j] * (b[j] - sum(p[k] * b[k] for k in range(6)))
            derivative[j, h] = (dB - dp) / p[j]
        if free_weights:
            for b in range(len(weights)):
                derivative[j, 5 + b] = weights[b] * block_columns[b][j] / p[j]
    residual = mp.matrix([(B[j] - p[j]) / p[j] for j in range(dimension)])
    return max(abs(v) for v in residual), residual, derivative


def gap(t):
    t = t + [mp.mpf(0)]
    return min(max(t[j] - t[(j - k) % 6] for j in range(6))
               - min(t[j] - t[(j - k) % 6] for j in range(6)) for k in range(1, 6))


def correct(seeds, weights, initial, free_weights=False):
    t = initial[:]
    for iteration in range(60):
        error, residual, derivative = equations(seeds, weights, t, free_weights)
        if error < mp.mpf("1e-110"):
            return t, error, iteration
        try:
            delta = (derivative.T * mp.lu_solve(derivative * derivative.T, residual)
                     if free_weights else mp.lu_solve(derivative, residual))
        except (ZeroDivisionError, ValueError):
            return None, error, iteration
        damping = min(mp.mpf(1), 1 / max(abs(v) for v in delta))
        for _ in range(30):
            trial = [a - damping * b for a, b in zip(t, delta)]
            if max(abs(v) for v in trial) < 1000 and gap(trial[:5]) > mp.mpf("0.01"):
                trial_error, _, _ = equations(seeds, weights, trial, free_weights)
                if trial_error < error:
                    t = trial
                    break
            damping /= 2
        else:
            return None, error, iteration
    return None, error, 60


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--source", type=Path, default=Path("results/18x6/nondegenerate_cycle/parameter_certificate.json"))
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--free-weights", action="store_true")
    args = ap.parse_args()
    mp.mp.dps = 180
    data = json.loads(args.source.read_text())
    bases = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weightsq = list(map(Q, data["weight_centers"]))
    weightsq = [v / sum(weightsq) for v in weightsq]
    weights = list(map(number, weightsq))
    q0 = list(map(Q, data["q"]))
    t = [mp.log(number(v / q0[-1])) for v in q0[:-1]]
    if args.free_weights:
        t += [mp.log(v) for v in weights]
    logs = [[mp.log(number(v)) for v in seed] for seed in bases]
    parameter, step, attempts = mp.mpf(1), mp.mpf("0.025"), 0
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items() if k not in ("seed_values", "q_values", "weights")}), flush=True)

        emit({"event": "start", "time_utc": utc(), "shape": [18, 6], "period": 6,
              "precision_digits": 180, "mpmath_version": mp.__version__,
              "unknowns": len(t), "equations": 6 if args.free_weights else 5,
              "row_marginals": "positive free block masses" if args.free_weights else "fixed normalized rational block masses",
              "verification": "Guidance only; no certified SAT/UNSAT"})
        while parameter > mp.mpf("0.01") and attempts < 500:
            attempts += 1
            goal = max(mp.mpf("0.01"), parameter - step)
            seeds = [[mp.exp(goal * v) for v in row] for row in logs]
            result, error, iterations = correct(seeds, weights, t, args.free_weights)
            if result is None:
                step /= 2
                emit({"event": "step_failed", "time_utc": utc(), "contrast_parameter": str(goal),
                      "new_step": str(step), "relative_residual": str(error), "iterations": iterations})
                if step < mp.mpf("1e-10"):
                    break
                continue
            t, parameter = result, goal
            emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [18, 6], "period": 6,
                  "contrast_parameter": str(parameter), "seed_values": [[mp.nstr(v, 160) for v in row] for row in seeds],
                  "weights": ([mp.nstr(mp.exp(v), 160) for v in t[5:]] if args.free_weights else [str(v) for v in weightsq]),
                  "q_values": [mp.nstr(mp.exp(v), 160) for v in t[:5]] + ["1"],
                  "relative_residual": str(error), "minimum_phase_log_gap": str(gap(t[:5])),
                  "verification": "Guidance only; rounded kernel and q-root need independent interval certification"})
            step = min(mp.mpf("0.05"), step * mp.mpf("1.3"))
        emit({"event": "stop", "time_utc": utc(), "last_contrast_parameter": str(parameter),
              "attempts": attempts, "scope": "Finite branch continuation; no exclusion of other branches"})


if __name__ == "__main__":
    main()
