#!/usr/bin/env python3
"""Continue a six-phase state through physical column merging, with free row masses.

One raw row weight is fixed to one, and all other log weight ratios are
free. Thus the whole positive probability simplex is available without
a common-scale gauge. Numerical endpoints still require interval proof.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
import periodic_row_weight_model as model
from rotating_search import utc

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()


def column_masses(parameter, merge_column, uniform_endpoint):
    if not uniform_endpoint:
        return [mp.mpf(1) / 6] * 6
    moving = mp.mpf(1) / 6 + parameter / 30
    pair = mp.mpf(1) / 6 - parameter / 15
    return [pair if j in (merge_column, 5) else moving for j in range(6)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--merge-column", type=int, choices=range(5), required=True)
    parser.add_argument("--resume-trace", type=Path)
    parser.add_argument("--uniform-endpoint", action="store_true")
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=400)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    raw = args.source.read_bytes()
    source_hash = hashlib.sha256(raw).hexdigest()
    data = json.loads(raw)
    seeds = [list(map(Q, row)) for row in data["seed_centers"]]
    blocks = list(map(Q, data["weight_centers"]))
    assert len(seeds) == len(blocks) == 2
    assert all(len(row) == 6 and min(row) > 0 for row in seeds) and min(blocks) > 0
    blocks = [w / sum(blocks) for w in blocks]
    Kq, rq = [], []
    for seed, mass in zip(seeds, blocks):
        for shift in range(6):
            row = [seed[(j - shift) % 6] for j in range(6)]
            Kq.append([x / sum(row) for x in row])
            rq.append(mass / 6)
    K0 = [list(map(fixed.number, row)) for row in Kq]
    q = list(map(Q, data["q"]))
    current, previous = q[1:] + q[:1], q[2:] + q[:2]
    state = [mp.log(fixed.number(x / current[-1])) for x in current[:-1]]
    state += [mp.log(fixed.number(x / previous[-1])) for x in previous[:-1]]
    log_ratios = [mp.log(fixed.number(x / rq[-1])) for x in rq[:-1]]
    t = mp.mpf(0)
    resume_hash = None
    if args.resume_trace:
        resume_raw = args.resume_trace.read_bytes()
        resume_hash = hashlib.sha256(resume_raw).hexdigest()
        records = [json.loads(line) for line in resume_raw.splitlines()]
        assert records[0]["source_sha256"] == source_hash
        assert records[0]["merge_pair"] == [args.merge_column, 5]
        assert bool(records[0].get("uniform_five_column_endpoint")) == args.uniform_endpoint
        checkpoint = next(row for row in reversed(records) if row["event"] == "progress")
        t = mp.mpf(checkpoint["parameter"])
        values = list(map(mp.mpf, checkpoint.get("log_variables", checkpoint.get("log_state"))))
        state = values[:10]
        if len(values) == 11:
            # The earlier block-mass driver uses theta=log(w0/w1).
            log_ratios = [values[10]] * 6 + [mp.mpf(0)] * 5
        elif len(values) == 21:
            log_ratios = values[10:]
        else:
            assert len(values) == 10
    values = state + log_ratios
    controlled = list(range(11))
    background = [mp.mpf(0)] * 11 + [mp.mpf(1)]
    h = args.merge_column
    start_logs = [mp.log(row[5]) for row in K0]
    end_logs = [mp.log(row[h]) for row in K0]

    def kernel(parameter):
        if parameter == 0:
            return K0
        if parameter == 1:
            return [row[:5] + [row[h]] for row in K0]
        return [row[:5] + [mp.exp((1 - parameter) * a + parameter * b)]
                for row, a, b in zip(K0, start_logs, end_logs)]

    def correct(parameter, guess):
        return model.correct(kernel(parameter), column_masses(parameter, h, args.uniform_endpoint),
                             guess, background, controlled, tolerance)

    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omit = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omit}), flush=True)

        emit({"event": "start", "time_utc": utc(), "source": str(args.source),
              "source_sha256": source_hash, "checker_sha256": RUNTIME_SOURCE_SHA256,
              "model_sha256": MODEL_SHA256, "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256,
              "rows": 12, "source_columns": 6, "endpoint_columns": 5, "period": 6,
              "merge_pair": [h, 5], "variables": 21, "equations": 10,
              "dps": args.dps, "mpmath_version": mp.__version__,
              "resume_trace": str(args.resume_trace) if args.resume_trace else None,
              "resume_trace_sha256": resume_hash, "initial_parameter": str(t),
              "row_mass_model": "All eleven log ratios to the last row are free; raw last row=1",
              "uniform_five_column_endpoint": args.uniform_endpoint,
              "column_mass_path": ("unmerged:1/6+t/30, merging pair:1/6-t/15"
                                   if args.uniform_endpoint else "fixed uniform six"),
              "phase_guard": "Six pairwise log-direction gaps at least 1e-5",
              "scope": "Numerical guidance only; no certified five-column endpoint"})
        result, error, iterations, reason = correct(t, values[:])
        attempts, step = 0, mp.mpf("0.01")
        if result is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(),
                  "residual": str(error), "reason": reason})
        else:
            values = result
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                  "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values))})
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t + step)
                result, error, iterations, reason = correct(goal, values[:])
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal),
                          "new_step": str(step), "residual": str(error),
                          "iterations": iterations, "reason": reason})
                    if step < mp.mpf(2) ** -50:
                        break
                    continue
                values, t = result, goal
                emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                      "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values))})
                step = min(mp.mpf("0.05"), step * mp.mpf("1.35"))
            if t == 1:
                keep = [j for j in range(5) if j != h]
                kernel_q = [[row[j] for j in keep] + [2 * row[h]] for row in Kq]
                r = model.weights(values, background, controlled, 10)
                row_q = [Q(mp.nstr(x, args.dps)) for x in r]
                row_q = [x / sum(row_q) for x in row_q]
                column_q = [Q(1, 5)] * 5 if args.uniform_endpoint else [Q(1, 6)] * 4 + [Q(1, 3)]
                merged_state = [values[j] - values[h] for j in keep]
                merged_state += [values[5 + j] - values[5 + h] for j in keep]
                refined, error, iterations, reason = fixed.correct(
                    [list(map(fixed.number, row)) for row in kernel_q], list(map(fixed.number, row_q)),
                    list(map(fixed.number, column_q)), merged_state, tolerance)
                if refined is not None:
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [12, 5], "period": 6,
                          "kernel": [[str(x) for x in row] for row in kernel_q],
                          "row_marginals": list(map(str, row_q)), "column_marginals": list(map(str, column_q)),
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:4]] + ["1"],
                          "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[4:]] + ["1"],
                          "relative_log_residual": str(error),
                          "verification": "Approximate fixed-rational-kernel/marginal cycle; interval/phase/original checks required"})
                else:
                    emit({"event": "five_column_correction_failed", "time_utc": utc(),
                          "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite path only; no column lower bound or convergence inference"})


if __name__ == "__main__":
    main()
