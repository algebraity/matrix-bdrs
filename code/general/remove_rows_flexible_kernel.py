#!/usr/bin/env python3
"""Delete prescribed row probabilities while all retained kernels can change.

The exact endpoint is an arbitrary positive retained-row kernel, with
fixed rational data recorrected before any numerical candidate is emitted.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
import periodic_row_kernel_controls as model
from rotating_search import utc

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--retain", required=True, help="Comma-separated distinct row indices in0,...,11")
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=300)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    group = list(map(int, args.retain.split(",")))
    assert 2 <= len(group) < 12 and len(set(group)) == len(group)
    assert all(0 <= i < 12 for i in group)
    raw = args.source.read_bytes()
    data = json.loads(raw)
    seeds = [list(map(Q, row)) for row in data["seed_centers"]]
    masses = list(map(Q, data["weight_centers"]))
    assert len(seeds) == len(masses) == 2 and min(masses) > 0
    masses = [x / sum(masses) for x in masses]
    Kq, rq = [], []
    for seed, mass in zip(seeds, masses):
        assert len(seed) == 6 and min(seed) > 0
        for shift in range(6):
            row = [seed[(j - shift) % 6] for j in range(6)]
            Kq.append([x / sum(row) for x in row])
            rq.append(mass / 6)
    base = [list(map(fixed.number, row)) for row in Kq]
    r0 = list(map(fixed.number, rq))
    c = [mp.mpf(1) / 6] * 6
    q = list(map(Q, data["q"]))
    cur, prev = q[1:] + q[:1], q[2:] + q[:2]
    values = [mp.log(fixed.number(x / cur[-1])) for x in cur[:-1]]
    values += [mp.log(fixed.number(x / prev[-1])) for x in prev[:-1]]
    values += [mp.log(r0[i] / r0[group[-1]]) for i in group[:-1]]
    values += [mp.mpf(0)] * (5 * len(group))
    removed = [i for i in range(12) if i not in group]

    def background(parameter):
        return [mp.mpf(0) if i in group else (1 - parameter) * r0[i] for i in range(12)]

    def correct(parameter, guess):
        return model.correct(base, c, group, background(parameter), guess, tolerance)

    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omitted = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omitted}), flush=True)

        def progress(error, iterations):
            r, _ = model.weights(group, background(t), values)
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                  "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values)),
                  "actual_removed_probability_total": str(sum(r[i] for i in removed)),
                  "actual_retained_probability_total": str(sum(r[i] for i in group)),
                  "minimum_retained_probability": str(min(r[i] for i in group))})

        emit({"event": "start", "time_utc": utc(), "source": str(args.source),
              "source_sha256": hashlib.sha256(raw).hexdigest(), "checker_sha256": RUNTIME_SOURCE_SHA256,
              "model_sha256": MODEL_SHA256, "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256,
              "source_shape": [12, 6], "endpoint_shape": [len(group), 6], "period": 6,
              "variables": len(values), "equations": 10, "retained_rows": group, "removed_rows": removed,
              "dps": args.dps, "mpmath_version": mp.__version__,
              "path": "Each auxiliary probability=(1-t)*source; retained total fixed to remainder",
              "retained_model": "Conditional probability ratios and first5 kernel log ratios to fixed col5 are free",
              "phase_guard": "All six current log directions separated pairwise by at least1e-5",
              "scope": "Numerical guidance only; no certified smaller-row endpoint"})
        t, step, attempts = mp.mpf(0), mp.mpf("0.025"), 0
        result, error, iterations, reason = correct(t, values[:])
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
                    if step < mp.mpf(2) ** -80:
                        break
                    continue
                values, t = result, goal
                progress(error, iterations)
                step = min(mp.mpf("0.1"), step * mp.mpf("1.35"))
            if t == 1:
                K = model.kernel(base, group, values)
                r, _ = model.weights(group, background(t), values)
                kernel = [[Q(mp.nstr(x, args.dps)) for x in K[i]] for i in group]
                kernel = [[x / sum(row) for x in row] for row in kernel]
                row_q = [Q(mp.nstr(r[i], args.dps)) for i in group]
                row_q = [x / sum(row_q) for x in row_q]
                refined, error, iterations, reason = fixed.correct(
                    [list(map(fixed.number, row)) for row in kernel], list(map(fixed.number, row_q)), c, values[:10], tolerance)
                if refined is not None:
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [len(group), 6], "period": 6,
                          "kernel": [[str(x) for x in row] for row in kernel], "row_marginals": list(map(str, row_q)),
                          "column_marginals": ["1/6"] * 6,
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:5]] + ["1"],
                          "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[5:]] + ["1"],
                          "relative_log_residual": str(error), "verification": "Approximate fixed-rational endpoint only; interval/phase/original checks required"})
                else:
                    emit({"event": "endpoint_recorrection_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite path only; no minimum row count or convergence conclusion"})


if __name__ == "__main__":
    main()
