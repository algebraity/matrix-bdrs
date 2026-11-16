#!/usr/bin/env python3
"""Five free q coordinates, guarded by q2=1+2^-20+exp(v) and q4=1.

This removes the fixed profile-sum restriction of the earlier five-q
continuations. All outputs remain numerical guidance pending certificates.
"""
import argparse
import hashlib
import inspect
import json
from pathlib import Path

import mpmath as mp

import remove_six_row_blocks_flexible as previous
from rotating_search import utc
from six_column_shape_continuation import correct

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def log_coordinates(config, values):
    decoded = values[:]
    index = config["seed_count"] + config["controls"].index(2)
    floor = 1 + mp.mpf(2)**-20
    decoded[index] = mp.log(floor + mp.exp(values[index]))
    return decoded, index


def profile(config, values):
    decoded, _ = log_coordinates(config, values)
    return previous.profile(config, decoded)


def evaluate(config, values, parameter):
    assert config["anchor"] is None
    decoded, index = log_coordinates(config, values)
    error, residual, jacobian = previous.evaluate(config, decoded, parameter)
    # Stable chain rule d log(floor+exp(v))/dv = exp(v)/q2.
    factor = mp.exp(values[index] - decoded[index])
    for row in range(jacobian.rows):
        jacobian[row, index] *= factor
    return error, residual, jacobian


def main(prepare_model=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--keep", required=True)
    parser.add_argument("--resume-trace", type=Path)
    parser.add_argument("--dps", type=int, default=120)
    parser.add_argument("--max-attempts", type=int, default=250)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    source_raw = args.source.read_bytes()
    source_hash = hashlib.sha256(source_raw).hexdigest()
    controls = [0, 1, 2, 3, 5]
    kept = list(map(int, args.keep.split(",")))
    if prepare_model is None:
        prepare_model = previous.prepare
    config, values = prepare_model(json.loads(source_raw), kept, controls)
    t = mp.mpf(0)
    if args.resume_trace:
        # Earlier traces store ordinary log(q); only convert after mapping.
        values, t, old_start = previous.resume(config, values, args.resume_trace, source_hash)
        assert "profile_guard" not in old_start, "Resume an ordinary-log trace"
    index = config["seed_count"] + controls.index(2)
    floor = 1 + mp.mpf(2)**-20
    assert mp.exp(values[index]) > floor
    values[index] = mp.log(mp.exp(values[index]) - floor)
    assert config["q"][4] == 1 and config["anchor"] is None
    tolerance = mp.mpf(10) ** (-(args.dps - 40))
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items()
                              if k not in ("log_variables", "seed_values", "weights", "q_values")}), flush=True)
        emit({"event": "start", "time_utc": utc(), "source": str(args.source),
              "source_sha256": source_hash, "checker_sha256": RUNTIME_SOURCE_SHA256,
              "dependency_sha256": previous.RUNTIME_SOURCE_SHA256,
              "preparer_source": inspect.getsourcefile(prepare_model),
              "preparer_sha256": hashlib.sha256(Path(inspect.getsourcefile(prepare_model)).read_bytes()).hexdigest(),
              "shape": [6 * len(kept), 6], "period": 6,
              "retained_source_blocks": kept, "removed_source_blocks": config["removed"],
              "variables": len(values), "equations": 6, "q_controls": controls,
              "profile_guard": "q2=1+2^-20+exp(v),q4=1; no profile-sum equation",
              "resume_trace": str(args.resume_trace) if args.resume_trace else None,
              "resume_trace_sha256": hashlib.sha256(args.resume_trace.read_bytes()).hexdigest() if args.resume_trace else None,
              "initial_parameter": str(t), "dps": args.dps, "mpmath_version": mp.__version__,
              "scope": "Numerical guidance only; independent interval/original-start checks required"})
        attempts, step = 0, mp.mpf("0.025")
        result, error, iterations = correct(values[:], [], [], [], [], tolerance,
                                            lambda v: evaluate(config, v, t))
        if result is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(),
                  "residual": str(error), "iterations": iterations})
        else:
            values = result
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                  "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values))})
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t + step)
                result, error, iterations = correct(values[:], [], [], [], [], tolerance,
                                                     lambda v: evaluate(config, v, goal))
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal),
                          "new_step": str(step), "residual": str(error), "iterations": iterations})
                    if step < mp.mpf(2) ** -24:
                        break
                    continue
                values, t = result, goal
                emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                      "residual": str(error), "iterations": iterations, "log_variables": list(map(str, values))})
                step = min(mp.mpf("0.1"), step * mp.mpf("1.4"))
            if t == 1:
                seeds = [["1"] + [mp.nstr(mp.exp(values[6*i+h]), args.dps) for h in range(5)]
                         for i in range(len(kept))]
                weights = [mp.nstr(mp.exp(values[6*i+5]), args.dps) for i in range(len(kept))]
                emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [6*len(kept), 6],
                      "period": 6, "seed_values": seeds, "weights": weights,
                      "q_values": [mp.nstr(v, args.dps) for v in profile(config, values)],
                      "relative_residual": str(error),
                      "verification": "Approximate only; independent interval/original-start/phase checks required"})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite guidance only; no nonexistence or convergence inference"})


if __name__ == "__main__":
    main()
