#!/usr/bin/env python3
"""Resume six-row-block removal with four or five free profile coordinates.

Five free coordinates use an additional sum(q) anchor to keep the profile
nonconstant. These are high-precision searches, not existence certificates.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

from rotating_search import utc
from six_column_shape_continuation import correct
from six_column_uniform_row_search import response_q_jacobian

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def number(value):
    return mp.mpf(value.numerator) / value.denominator


def prepare(data, kept, controls):
    seeds = [[Q(v) for v in row] for row in data["seed_centers"]]
    seeds = [[number(v / row[0]) for v in row] for row in seeds]
    masses = [number(Q(v)) for v in data["weight_centers"]]
    q = [number(Q(v)) for v in data["q"]]
    assert len(seeds) == len(masses) == 3
    assert all(len(row) == 6 and min(row) > 0 for row in seeds)
    assert min(masses) > 0 and min(q) > 0 and q[4] == 1
    assert len(set(kept)) == len(kept) and len(kept) in (1, 2)
    assert all(i in range(3) for i in kept)
    assert controls in ([0, 1, 2, 3], [0, 1, 2, 3, 5])
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    raw = [z[j] / q[j] for j in range(6)]
    config = {"seeds": seeds, "masses": masses, "q": q, "kept": kept,
              "removed": [i for i in range(3) if i not in kept],
              "controls": controls, "seed_count": 6 * len(kept),
              "scale": [v / sum(raw) for v in raw], "anchor": None}
    values = []
    for i in kept:
        values += [mp.log(v) for v in seeds[i][1:]] + [mp.log(masses[i])]
    values += [mp.log(q[j]) for j in controls]
    return config, values


def profile(config, values):
    q = config["q"][:]
    for j, value in zip(config["controls"], values[config["seed_count"]:]):
        q[j] = mp.exp(value)
    return q


def evaluate(config, values, parameter):
    controls, seed_count, scale = config["controls"], config["seed_count"], config["scale"]
    q = profile(config, values)
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    raw = [z[j] / q[j] for j in range(6)]
    target = [v / sum(raw) for v in raw]
    total = [mp.mpf(0)] * 6
    dq = [[mp.mpf(0)] * len(controls) for _ in range(6)]
    J = mp.matrix(6 + int(config["anchor"] is not None), len(values))
    for index, i in enumerate(config["kept"]):
        offset = 6 * index
        seed = [mp.mpf(1)] + [mp.exp(values[offset + h]) for h in range(5)]
        mass = mp.exp(values[offset + 5])
        B, derivative, derivative_q = response_q_jacobian(seed, z, controls)
        for j in range(6):
            total[j] += mass * B[j]
            for h in range(5):
                J[j, offset + h] = mass * derivative[j][h] / scale[j]
            J[j, offset + 5] = mass * B[j] / scale[j]
            for h in range(len(controls)):
                dq[j][h] += mass * derivative_q[j][h]
    for i in config["removed"]:
        mass = (1 - parameter) * config["masses"][i]
        B, _, derivative_q = response_q_jacobian(config["seeds"][i], z, controls)
        for j in range(6):
            total[j] += mass * B[j]
            for h in range(len(controls)):
                dq[j][h] += mass * derivative_q[j][h]
    for h, control in enumerate(controls):
        features = [2 * int((j + 1) % 6 == control)
                    - int((j + 2) % 6 == control) - int(j == control)
                    for j in range(6)]
        mean = sum(target[j] * features[j] for j in range(6))
        for j in range(6):
            J[j, seed_count + h] = (dq[j][h] - target[j] * (features[j] - mean)) / scale[j]
    residual = [(total[j] - target[j]) / scale[j] for j in range(6)]
    if config["anchor"] is not None:
        anchor = config["anchor"]
        residual.append(sum(q) / anchor - 1)
        for h, control in enumerate(controls):
            J[6, seed_count + h] = q[control] / anchor
    residual = mp.matrix(residual)
    return max(abs(v) for v in residual), residual, J


def resume(config, values, path, source_hash):
    records = [json.loads(line) for line in path.read_text().splitlines() if line.strip()]
    start = records[0]
    assert start["source_sha256"] == source_hash
    assert start["retained_source_blocks"] == config["kept"]
    checkpoint = next(row for row in reversed(records) if row["event"] == "progress")
    old = list(map(mp.mpf, checkpoint["log_variables"]))
    seed_count = config["seed_count"]
    old_controls = start["q_controls"]
    assert len(old) == seed_count + len(old_controls)
    values[:seed_count] = old[:seed_count]
    for j, value in zip(old_controls, old[seed_count:]):
        if j in config["controls"]:
            values[seed_count + config["controls"].index(j)] = value
        else:
            assert mp.almosteq(mp.exp(value), config["q"][j])
    return values, mp.mpf(checkpoint["parameter"]), start


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--keep", required=True)
    parser.add_argument("--free-q-count", type=int, choices=(4, 5), required=True)
    parser.add_argument("--resume-trace", type=Path)
    parser.add_argument("--dps", type=int, default=120)
    parser.add_argument("--max-attempts", type=int, default=250)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    source_raw = args.source.read_bytes()
    source_hash = hashlib.sha256(source_raw).hexdigest()
    controls = [0, 1, 2, 3] + ([5] if args.free_q_count == 5 else [])
    config, values = prepare(json.loads(source_raw), list(map(int, args.keep.split(","))), controls)
    t, previous_start = mp.mpf(0), None
    if args.resume_trace:
        values, t, previous_start = resume(config, values, args.resume_trace, source_hash)
    if args.free_q_count == 5:
        # Decimal conversion fixes a reproducible rational anchor for future interval checks.
        old_anchor = previous_start.get("profile_sum_anchor") if previous_start else None
        config["anchor"] = mp.mpf(old_anchor) if old_anchor else mp.mpf(str(sum(profile(config, values))))
        assert config["anchor"] > 6
    else:
        assert config["q"][5] != 1
    tolerance = mp.mpf(10) ** (-(args.dps - 40))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    assert not args.output.exists(), "Preserve earlier traces; use a new output path"
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items()
                              if k not in ("log_variables", "seed_values", "q_values", "weights")}), flush=True)
        emit({"event": "start", "time_utc": utc(), "source": str(args.source),
              "source_sha256": source_hash, "checker_sha256": RUNTIME_SOURCE_SHA256,
              "shape": [6 * len(config["kept"]), 6], "period": 6,
              "retained_source_blocks": config["kept"], "removed_source_blocks": config["removed"],
              "variables": len(values), "equations": 6 + int(config["anchor"] is not None),
              "q_controls": controls, "profile_sum_anchor": str(config["anchor"]) if config["anchor"] else None,
              "resume_trace": str(args.resume_trace) if args.resume_trace else None,
              "resume_trace_sha256": hashlib.sha256(args.resume_trace.read_bytes()).hexdigest() if args.resume_trace else None,
              "initial_parameter": str(t), "dps": args.dps, "mpmath_version": mp.__version__,
              "scope": "Numerical guidance only; independent interval and original-start certification required"})
        attempts, step = 0, mp.mpf("0.025")
        corrected, error, iterations = correct(values[:], [], [], [], [], tolerance,
                                               lambda v: evaluate(config, v, t))
        if corrected is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(),
                  "residual": str(error), "iterations": iterations})
        else:
            values = corrected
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
                seeds = [["1"] + [mp.nstr(mp.exp(values[6 * i + h]), args.dps) for h in range(5)]
                         for i in range(len(config["kept"]))]
                masses = [mp.nstr(mp.exp(values[6 * i + 5]), args.dps) for i in range(len(config["kept"]))]
                emit({"event": "approximate_candidate", "time_utc": utc(),
                      "shape": [6 * len(config["kept"]), 6], "period": 6,
                      "seed_values": seeds, "weights": masses,
                      "q_values": [mp.nstr(q, args.dps) for q in profile(config, values)],
                      "relative_residual": str(error),
                      "verification": "Approximate only; independent interval/original-start/row-direction checks required"})
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite guidance only; no nonexistence or convergence inference"})


if __name__ == "__main__":
    main()
