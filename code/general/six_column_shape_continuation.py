#!/usr/bin/env python3
"""High precision guidance toward 18x6 and 30x6 rotating cycles.

Remove selected auxiliary blocks continuously, varying positive full
circulant seeds and positive block weights. An approximate endpoint is
only guidance and must pass independent exact/interval certification.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path

import mpmath as mp

from reduce_cycle import basis, dot
from rotating_search import block_column, setup, utc


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def response(seed, z):
    size = len(seed)
    assert 6 % size == 0
    posteriors = []
    for i in range(size):
        row = [seed[(j - i) % size] * z[j] for j in range(6)]
        total = sum(row)
        posteriors.append([v / total for v in row])
    value = [sum(row[j] for row in posteriors) / size for j in range(6)]
    derivative = [[sum(row[j] * ((1 if (j - i) % size == h else 0)
                                 - sum(row[l] for l in range(6) if (l - i) % size == h))
                       for i, row in enumerate(posteriors)) / size
                   for h in range(1, size)] for j in range(6)]
    return value, derivative


def evaluate(variables, layout, z, target, scale):
    values = [mp.mpf(0)] * 6
    jacobian = mp.matrix(6, sum(layout))
    offset = 0
    for size in layout:
        seed = [mp.mpf(1)] + [mp.exp(variables[offset + h]) for h in range(size - 1)]
        weight = mp.exp(variables[offset + size - 1])
        column, derivative = response(seed, z)
        for j in range(6):
            values[j] += weight * column[j]
            for h in range(size - 1):
                jacobian[j, offset + h] = weight * derivative[j][h] / scale[j]
            jacobian[j, offset + size - 1] = weight * column[j] / scale[j]
        offset += size
    residual = mp.matrix([(values[j] - target[j]) / scale[j] for j in range(6)])
    error = max(abs(v) for v in residual)
    return error, residual, jacobian


def correct(variables, layout, z, target, scale, tolerance, evaluator=None):
    value_at = evaluator or (lambda v: evaluate(v, layout, z, target, scale))
    for iteration in range(80):
        error, residual, jacobian = value_at(variables)
        if error < tolerance:
            return variables, error, iteration
        try:
            multiplier = mp.lu_solve(jacobian * jacobian.T, residual)
        except (ZeroDivisionError, ValueError):
            return None, error, iteration
        delta = jacobian.T * multiplier
        maximum = max(abs(v) for v in delta)
        damping = min(mp.mpf(1), 2 / maximum) if maximum else mp.mpf(1)
        for _ in range(40):
            trial = [v - damping * d for v, d in zip(variables, delta)]
            if max(abs(v) for v in trial) < 1024:
                trial_error, _, _ = value_at(trial)
                if trial_error < error:
                    variables = trial
                    break
            damping /= 2
        else:
            return None, error, iteration
    return None, error, 80


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("witness", type=Path)
    ap.add_argument("--target-rows", type=int, choices=[18, 30], required=True)
    ap.add_argument("--dps", type=int, default=120)
    ap.add_argument("--mixed-18", action="store_true",
                    help="Use row-orbit lengths 6,3,3,3,2,1 instead of three full blocks")
    ap.add_argument("--keep-full-index", type=int, choices=[0, 1, 2], default=0)
    ap.add_argument("--drop-full-index", type=int, choices=[0, 1, 2],
                    help="For eighteen rows, remove one full block and retain the other five blocks")
    ap.add_argument("--free-q", action="store_true",
                    help="Also vary q coordinates 0,1,3; fixed coordinates 2,4,5 ensure full period six")
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    mp.mp.dps = args.dps
    data = json.loads(args.witness.read_text())
    initial = [seed[:] for seed in data["seed_exponents"]]
    zq, _, pq = setup([Q(2) ** e for e in data["q_exponents"]])
    inverse, wq = basis(initial, zq, pq)
    if args.drop_full_index is not None:
        assert args.target_rows == 18 and not args.mixed_18
        full = [i for i, seed in enumerate(initial) if len(seed) == 6]
        dropped = full[args.drop_full_index]
        kept = [i for i in range(len(initial)) if i != dropped]
    elif args.mixed_18:
        assert args.target_rows == 18
        for seed in ([0, 9, 17], [0, 23, 6]):
            direction = [dot(row, block_column(seed, zq)) for row in inverse]
            extra = min(wq[i] / value for i, value in enumerate(direction) if value > 0) / 8
            wq[:6] = [wq[i] - extra * direction[i] for i in range(6)]
            wq.append(extra)
            initial.append(list(seed))
        full = [i for i, seed in enumerate(initial) if len(seed) == 6]
        chosen_full = full[args.keep_full_index]
        kept = [i for i, seed in enumerate(initial) if len(seed) < 6 or i == chosen_full]
    elif args.target_rows == 18:
        kept = [i for i, seed in enumerate(initial) if len(seed) == 6]
    else:
        kept = [i for i, seed in enumerate(initial) if len(seed) > 1]
    layout = [len(initial[i]) if args.mixed_18 or args.drop_full_index is not None else 6 for i in kept]
    assert sum(layout) == args.target_rows
    z, p = list(map(number, zq)), list(map(number, pq))
    auxiliary = [mp.mpf(0)] * 6
    for i, seed in enumerate(initial):
        if i not in kept:
            col = block_column(seed, zq)
            for j in range(6):
                auxiliary[j] += number(wq[i] * col[j])
    variables = []
    for i, size in zip(kept, layout):
        seed = (initial[i] * (size // len(initial[i])))[:size]
        variables += [(seed[h] - seed[0]) * mp.log(2) for h in range(1, size)]
        variables.append(mp.log(number(wq[i])))
    seed_variable_count = len(variables)
    base_q = [mp.mpf(2) ** e for e in data["q_exponents"]]
    q_controls = [0, 1, 3]
    if args.free_q:
        variables += [mp.log(base_q[j]) for j in q_controls]

    def dynamic_core(vectors, parameter):
        q_values = base_q[:]
        for j, value in zip(q_controls, vectors[seed_variable_count:]):
            q_values[j] = mp.exp(value)
        dynamic_z = [q_values[(j + 1) % 6] ** 2 / q_values[(j + 2) % 6] for j in range(6)]
        ratios = [dynamic_z[j] / q_values[j] for j in range(6)]
        dynamic_p = [v / sum(ratios) for v in ratios]
        removed_response = [mp.mpf(0)] * 6
        for i, seed in enumerate(initial):
            if i not in kept:
                B, _ = response([mp.mpf(2) ** e for e in seed], dynamic_z)
                for j in range(6):
                    removed_response[j] += number(wq[i]) * B[j]
        dynamic_target = [dynamic_p[j] - (1 - parameter) * removed_response[j] for j in range(6)]
        return evaluate(vectors[:seed_variable_count], layout, dynamic_z, dynamic_target, p)

    def dynamic_evaluator(vectors, parameter):
        error, residual, seed_jacobian = dynamic_core(vectors, parameter)
        J = mp.matrix(6, len(vectors))
        for i in range(6):
            for j in range(seed_variable_count):
                J[i, j] = seed_jacobian[i, j]
        # Guidance only: high-precision centered differences for three q columns.
        difference_step = mp.mpf("1e-35")
        for h in range(3):
            plus, minus = vectors[:], vectors[:]
            plus[seed_variable_count + h] += difference_step
            minus[seed_variable_count + h] -= difference_step
            _, rp, _ = dynamic_core(plus, parameter)
            _, rm, _ = dynamic_core(minus, parameter)
            for i in range(6):
                J[i, seed_variable_count + h] = (rp[i] - rm[i]) / (2 * difference_step)
        return error, residual, J
    tolerance = mp.mpf(10) ** (-(args.dps - 40))
    t, step = mp.mpf(0), mp.mpf(1) / 20
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items() if k not in ("seed_values", "weights")}), flush=True)

        emit({"event": "start", "time_utc": utc(), "shape": [args.target_rows, 6],
              "period": 6, "mpmath_version": mp.__version__, "decimal_digits": args.dps,
              "source": str(args.witness), "variables": len(variables), "equations": 6,
              "row_orbit_lengths": layout,
              "q_exponents": data["q_exponents"],
              "free_q_coordinates": q_controls if args.free_q else [],
              "verification": "High precision guidance only; no certified numerical result"})
        attempts = 0
        while t < 1 and attempts < 500:
            attempts += 1
            goal = min(mp.mpf(1), t + step)
            target = [p[j] - (1 - goal) * auxiliary[j] for j in range(6)]
            evaluator = (lambda v: dynamic_evaluator(v, goal)) if args.free_q else None
            corrected, error, iterations = correct(variables[:], layout, z, target, p, tolerance, evaluator)
            if corrected is None:
                step /= 2
                emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal),
                      "new_step": str(step), "relative_residual": str(error), "iterations": iterations})
                if step < mp.mpf(2) ** -24:
                    break
                continue
            variables, t = corrected, goal
            emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                  "relative_residual": str(error), "iterations": iterations})
            step = min(mp.mpf(1) / 10, step * mp.mpf("1.4"))
        if t == 1:
            seeds, weights, offset = [], [], 0
            for size in layout:
                seeds.append(["1"] + [mp.nstr(mp.exp(variables[offset + h]), args.dps)
                                      for h in range(size - 1)])
                weights.append(mp.nstr(mp.exp(variables[offset + size - 1]), args.dps))
                offset += size
            candidate = {"event": "approximate_candidate", "time_utc": utc(), "shape": [args.target_rows, 6],
                  "period": 6, "q_exponents": data["q_exponents"], "seed_values": seeds,
                  "weights": weights, "relative_residual": str(error),
                  "verification": "Not certified; independent interval and actual-initialization checks required"}
            if args.free_q:
                q_values = base_q[:]
                for j, value in zip(q_controls, variables[seed_variable_count:]):
                    q_values[j] = mp.exp(value)
                candidate["q_values"] = [mp.nstr(v, args.dps) for v in q_values]
                candidate["source_q_exponents"] = candidate.pop("q_exponents")
            emit(candidate)
        emit({"event": "stop", "time_utc": utc(), "parameter_reached": str(t),
              "attempts": attempts, "shape": [args.target_rows, 6],
              "scope": "Finite high precision continuation only; no existence/nonexistence conclusion"})


if __name__ == "__main__":
    main()
