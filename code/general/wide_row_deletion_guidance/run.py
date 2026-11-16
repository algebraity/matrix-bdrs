#!/usr/bin/env python3
"""Reduce any fixed rational periodic-state six-cycle to fewer rows.

Uses the unchanged dimension-generic physical evaluator with an explicit
wide log-coordinate guard and QR corrections, including at the endpoint.
The frozen six-column driver and helper are preserved unchanged.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import wide_model as model
import merge_six_columns as fixed
from rotating_search import utc

CORE_MODEL_SHA256 = hashlib.sha256(Path(model.full.__file__).read_bytes()).hexdigest()
QR_SHA256 = hashlib.sha256((Path(model.GENERAL)/"minimum_norm_qr.py").read_bytes()).hexdigest()

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source_certificate", type=Path)
    parser.add_argument("--retain", required=True)
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=300)
    parser.add_argument("--log-bound", type=int, default=8192)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    assert args.dps >= 120 and args.log_bound > 0 and args.max_attempts >= 1
    mp.mp.dps = args.dps
    raw = args.source_certificate.read_bytes()
    data = json.loads(raw)
    Kq = [list(map(Q, row)) for row in data["kernel"]]
    rq, cq = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n = len(rq), len(cq)
    dimension, state_dim = n - 1, 2 * (n - 1)
    assert n >= 2 and data["shape"] == [m, n] and data["period"] == 6
    assert len(Kq) == m and all(len(row) == n and min(row) > 0 for row in Kq)
    assert len(cq) == n and min(rq) > 0 and min(cq) > 0 and sum(rq) == sum(cq) == 1
    group = list(map(int, args.retain.split(",")))
    assert 2 <= len(group) < m and len(set(group)) == len(group) and all(0 <= i < m for i in group)
    removed = [i for i in range(m) if i not in group]
    base = [list(map(fixed.number, row)) for row in Kq]
    r0, c = list(map(fixed.number, rq)), list(map(fixed.number, cq))
    centers = list(map(Q, data["state_centers"]))
    assert len(centers) == state_dim and min(centers) > 0
    values = [mp.log(fixed.number(x)) for x in centers]
    values += [mp.log(r0[i] / r0[group[-1]]) for i in group[:-1]]
    values += [mp.mpf(0)] * (dimension * len(group))
    tolerance = mp.mpf(10) ** (-(args.dps - 50))

    def background(parameter):
        return [mp.mpf(0) if i in group else (1 - parameter) * r0[i] for i in range(m)]

    def correct(parameter, guess):
        return model.correct(base, c, group, background(parameter), guess, tolerance, args.log_bound)

    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omitted = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omitted}), flush=True)

        def progress(error, iterations):
            r, _ = model.weights(group, background(t), values, dimension)
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t), "residual": str(error),
                  "iterations": iterations, "log_variables": list(map(str, values)),
                  "actual_removed_probability_total": str(sum(r[i] for i in removed)),
                  "actual_retained_probability_total": str(sum(r[i] for i in group)),
                  "minimum_retained_probability": str(min(r[i] for i in group))})

        emit({"event": "start", "time_utc": utc(), "source": str(args.source_certificate),
              "source_sha256": hashlib.sha256(raw).hexdigest(), "checker_sha256": RUNTIME_SOURCE_SHA256,
              "model_sha256": MODEL_SHA256, "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256,
              "core_model_sha256": CORE_MODEL_SHA256, "qr_sha256": QR_SHA256,
              "log_coordinate_bound": args.log_bound,
              "initial_max_log_coordinate": str(max(map(abs, values))),
              "correction": "Thin minimum-norm QR; positive finite log-coordinate guard",
              "source_shape": [m, n], "endpoint_shape": [len(group), n], "period": 6,
              "retained_rows": group, "removed_rows": removed, "variables": len(values), "equations": state_dim,
              "dps": args.dps, "mpmath_version": mp.__version__,
              "path": "Removed actual probabilities=(1-t)*source; retained total fixed, conditional masses and n-1 kernel ratios per retained row free",
              "scope": "Numerical guidance only; no certified endpoint or source root identification"})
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
                r, _ = model.weights(group, background(t), values, dimension)
                kernel = [[Q(mp.nstr(x, args.dps)) for x in K[i]] for i in group]
                kernel = [[x / sum(row) for x in row] for row in kernel]
                row_q = [Q(mp.nstr(r[i], args.dps)) for i in group]
                row_q = [x / sum(row_q) for x in row_q]
                refined, error, iterations, reason = model.correct_fixed(
                    [list(map(fixed.number, row)) for row in kernel], list(map(fixed.number, row_q)),
                    list(map(fixed.number, cq)), values[:state_dim], tolerance, args.log_bound)
                if refined is not None:
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [len(group), n], "period": 6,
                          "kernel": [[str(x) for x in row] for row in kernel], "row_marginals": list(map(str, row_q)),
                          "column_marginals": list(map(str, cq)),
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:dimension]] + ["1"],
                          "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[dimension:]] + ["1"],
                          "relative_log_residual": str(error), "verification": "Approximate only; independent interval/phase/original binding required"})
                else:
                    emit({"event": "endpoint_recorrection_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite path only; no convergence or minimum-row conclusion"})


if __name__ == "__main__":
    main()
