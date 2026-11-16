#!/usr/bin/env python3
"""Search for a smaller-column six-cycle with three retained-direction anchors."""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import anchored_periodic_column_model as anchored
import merge_periodic_cycle_columns as physical
from rotating_search import utc

fixed = physical.fixed
coordinate_pairs = physical.coordinate_pairs
physical_data = physical.physical_data
RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
PHYSICAL_SHA256 = hashlib.sha256(Path(physical.__file__).read_bytes()).hexdigest()
ANCHOR_SHA256 = hashlib.sha256(Path(anchored.__file__).read_bytes()).hexdigest()
ANCHOR_TARGETS = None


def correct(base, c0, h, parameter, values, tolerance):
    assert ANCHOR_TARGETS is not None
    return anchored.correct(base, c0, h, parameter, values, tolerance, ANCHOR_TARGETS)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source_certificate", type=Path)
    parser.add_argument("--merge-column", type=int, required=True)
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
    assert n >= 3 and data["shape"] == [m, n] and data["period"] == 6
    assert min(rq) > 0 and min(cq) > 0 and sum(rq) == sum(cq) == 1
    assert all(len(row) == n and min(row) > 0 for row in Kq)
    h, d, state_dim = args.merge_column, n - 1, 2 * (n - 1)
    assert 0 <= h < n - 1
    base = [list(map(fixed.number, row)) for row in Kq]
    r0, c0 = list(map(fixed.number, rq)), list(map(fixed.number, cq))
    centers = list(map(Q, data["state_centers"]))
    assert len(centers) == state_dim and min(centers) > 0
    values = [mp.log(fixed.number(x)) for x in centers]
    values += [mp.log(x / r0[-1]) for x in r0[:-1]]
    values += [mp.mpf(0)] * len(coordinate_pairs(m, n, h))
    tolerance = mp.mpf(10) ** (-(args.dps - 50))
    global ANCHOR_TARGETS
    ANCHOR_TARGETS = anchored.source_targets(base, c0, h, values)
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            omitted = ("log_variables", "kernel", "row_marginals", "column_marginals", "current", "previous")
            print(json.dumps({k: v for k, v in record.items() if k not in omitted}), flush=True)

        def progress(error, iterations):
            K, r, _ = physical_data(base, c0, h, t, values)
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t), "residual": str(error),
                  "iterations": iterations, "log_variables": list(map(str, values)),
                  "physical_log_column_gap": str(max(abs(mp.log(row[h] / row[-1])) for row in K)),
                  "minimum_row_probability": str(min(r))})

        emit({"event": "start", "time_utc": utc(), "source": str(args.source_certificate),
              "source_sha256": hashlib.sha256(raw).hexdigest(), "checker_sha256": RUNTIME_SOURCE_SHA256,
              "base_evaluator_sha256": fixed.RUNTIME_SOURCE_SHA256, "source_shape": [m, n],
              "endpoint_shape": [m, n - 1], "period": 6, "variables": len(values), "equations": state_dim + 3 * (n - 2),
              "physical_model_sha256": PHYSICAL_SHA256, "anchor_model_sha256": ANCHOR_SHA256,
              "anchor_target_log_coordinates": [[str(x) for x in row] for row in ANCHOR_TARGETS],
              "merge_pair": [h, n - 1], "uniform_endpoint": True, "dps": args.dps, "mpmath_version": mp.__version__,
              "path": "Inherited live physical column merger; current/previous/first-next coordinates outside the merged pair are fixed to source values",
              "scope": "Numerical guidance only; positive final rational data, independent interval/original checks required"})
        t, step, attempts = mp.mpf(0), mp.mpf("0.025"), 0
        result, error, iterations, reason = correct(base, c0, h, t, values[:], tolerance)
        if result is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        else:
            values = result
            progress(error, iterations)
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t + step)
                result, error, iterations, reason = correct(base, c0, h, goal, values[:], tolerance)
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal), "new_step": str(step),
                          "residual": str(error), "iterations": iterations, "reason": reason})
                    if step < mp.mpf(2) ** -50:
                        break
                    continue
                values, t = result, goal
                progress(error, iterations)
                step = min(mp.mpf("0.1"), step * mp.mpf("1.35"))
            if t == 1:
                K, r, _ = physical_data(base, c0, h, t, values)
                keep = [j for j in range(d) if j != h]
                kernel = [[Q(mp.nstr(row[j], args.dps)) for j in keep]
                          + [2 * Q(mp.nstr(row[h], args.dps))] for row in K]
                kernel = [[x / sum(row) for x in row] for row in kernel]
                row_q = [Q(mp.nstr(x, args.dps)) for x in r]
                row_q = [x / sum(row_q) for x in row_q]
                column_q = [Q(1, n - 1)] * (n - 1)
                state = [values[j] - values[h] for j in keep] + [values[d + j] - values[d + h] for j in keep]
                refined, error, iterations, reason = fixed.correct(
                    [list(map(fixed.number, row)) for row in kernel], list(map(fixed.number, row_q)),
                    list(map(fixed.number, column_q)), state, tolerance)
                if refined is not None:
                    dimension = n - 2
                    emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [m, n - 1], "period": 6,
                          "kernel": [[str(x) for x in row] for row in kernel], "row_marginals": list(map(str, row_q)),
                          "column_marginals": list(map(str, column_q)),
                          "current": [mp.nstr(mp.exp(x), args.dps) for x in refined[:dimension]] + ["1"],
                          "previous": [mp.nstr(mp.exp(x), args.dps) for x in refined[dimension:]] + ["1"],
                          "relative_log_residual": str(error), "verification": "Approximate fixed-rational endpoint; independent interval/phase/original checks required"})
                else:
                    emit({"event": "endpoint_recorrection_failed", "time_utc": utc(), "residual": str(error), "reason": reason})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite path only; no global convergence or minimal shape conclusion"})


if __name__ == "__main__":
    main()
