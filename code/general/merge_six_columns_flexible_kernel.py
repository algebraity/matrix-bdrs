#!/usr/bin/env python3
"""Physical six-to-five merging with all row masses and live kernel ratios free.

There are69 variables and10 periodicity equations. Intermediate homotopy
parameters are guidance; the actual column gap is logged independently.
Only a fixed-rational five-column recorrection can emit a candidate.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
from merge_six_columns_individual_weights import column_masses, RUNTIME_SOURCE_SHA256 as MASS_PATH_SHA256
import periodic_kernel_controls as model
from rotating_search import utc

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--merge-column", type=int, choices=range(5), required=True)
    parser.add_argument("--resume-trace", type=Path, required=True)
    parser.add_argument("--uniform-endpoint", action="store_true")
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=300)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    raw = args.source.read_bytes()
    source = json.loads(raw)
    source_hash = hashlib.sha256(raw).hexdigest()
    base = []
    for seed in source["seed_centers"]:
        seed = list(map(Q, seed))
        assert len(seed) == 6 and min(seed) > 0
        for shift in range(6):
            row = [seed[(j - shift) % 6] for j in range(6)]
            base.append([fixed.number(x / sum(row)) for x in row])
    assert len(base) == 12
    resume_raw = args.resume_trace.read_bytes()
    records = [json.loads(line) for line in resume_raw.splitlines()]
    assert records[0]["source_sha256"] == source_hash
    assert records[0]["merge_pair"] == [args.merge_column, 5]
    assert bool(records[0].get("uniform_five_column_endpoint")) == args.uniform_endpoint
    checkpoint = next(row for row in reversed(records) if row["event"] == "progress")
    values = list(map(mp.mpf, checkpoint["log_variables"]))
    assert len(values) in (21, 69)
    if len(values) == 21:
        values += [mp.mpf(0)] * 48
    t = mp.mpf(checkpoint["parameter"])
    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    h = args.merge_column

    def correct(parameter, guess):
        return model.correct(base, column_masses(parameter, h, args.uniform_endpoint), h, parameter, guess, tolerance)

    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omitted = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omitted}), flush=True)

        def progress(error, iterations):
            r, K = model.weights(values), model.kernel(base, h, t, values)
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                  "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values)),
                  "physical_log_column_gap": str(max(abs(mp.log(row[h] / row[5])) for row in K)),
                  "minimum_row_probability": str(min(r)),
                  "largest_row_log_spread": str(max(mp.log(max(row) / min(row)) for row in K))})

        emit({"event": "start", "time_utc": utc(), "source": str(args.source), "source_sha256": source_hash,
              "checker_sha256": RUNTIME_SOURCE_SHA256, "model_sha256": MODEL_SHA256,
              "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256, "mass_path_sha256": MASS_PATH_SHA256,
              "rows": 12, "source_columns": 6, "endpoint_columns": 5, "period": 6,
              "variables": 69, "equations": 10, "dps": args.dps, "mpmath_version": mp.__version__,
              "merge_pair": [h, 5], "uniform_five_column_endpoint": args.uniform_endpoint,
              "resume_trace": str(args.resume_trace), "resume_trace_sha256": hashlib.sha256(resume_raw).hexdigest(),
              "initial_parameter": str(t), "free_kernel_coordinates": model.controls(h),
              "row_mass_model": "Eleven log ratios; last raw row weight=1",
              "kernel_path": "First5 live; one reference entry per row fixed; col5=base5^(1-t)*live_h^t",
              "phase_guard": "All six current log directions have pairwise gaps at least1e-5",
              "scope": "Numerical guidance only; t alone is not a measure of column coincidence"})
        result, error, iterations, reason = correct(t, values[:])
        attempts, step = 0, mp.mpf("0.01")
        if result is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        else:
            values = result
            progress(error, iterations)
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t + step)
                result, error, iterations, reason = correct(goal, values[:])
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal), "new_step": str(step),
                          "residual": str(error), "iterations": iterations, "reason": reason})
                    if step < mp.mpf(2) ** -50:
                        break
                    continue
                values, t = result, goal
                progress(error, iterations)
                step = min(mp.mpf("0.05"), step * mp.mpf("1.35"))
            if t == 1:
                r, K = model.weights(values), model.kernel(base, h, t, values)
                keep = [j for j in range(5) if j != h]
                Kq = [[Q(mp.nstr(row[j], args.dps)) for j in keep]
                      + [2 * Q(mp.nstr(row[h], args.dps))] for row in K]
                Kq = [[x / sum(row) for x in row] for row in Kq]
                rq = [Q(mp.nstr(x, args.dps)) for x in r]
                rq = [x / sum(rq) for x in rq]
                cq = [Q(1, 5)] * 5 if args.uniform_endpoint else [Q(1, 6)] * 4 + [Q(1, 3)]
                state = [values[j] - values[h] for j in keep] + [values[5 + j] - values[5 + h] for j in keep]
                refined, error, iterations, reason = fixed.correct(
                    [list(map(fixed.number, row)) for row in Kq], list(map(fixed.number, rq)),
                    list(map(fixed.number, cq)), state, tolerance)
                if refined is not None:
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [12, 5], "period": 6,
                          "kernel": [[str(x) for x in row] for row in Kq], "row_marginals": list(map(str, rq)),
                          "column_marginals": list(map(str, cq)),
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:4]] + ["1"],
                          "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[4:]] + ["1"],
                          "relative_log_residual": str(error), "verification": "Approximate only; interval/phase/original binding required"})
                else:
                    emit({"event": "endpoint_recorrection_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite path only; no row/column minimum or convergence conclusion"})


if __name__ == "__main__":
    main()
