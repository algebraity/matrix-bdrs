#!/usr/bin/env python3
"""High precision uniform-row-marginal probes at the requested shapes.

Positive seeds and three q coordinates vary. The orbit masses are fixed
to block_length/row_count, making every row marginal exactly 1/m.
All outputs are guidance pending independent interval certification.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import random

import mpmath as mp

from rotating_search import setup, utc
from six_column_shape_continuation import correct, response

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def response_q_jacobian(seed, z, controls):
    """Response and analytic derivatives in seed logs and controlled q logs."""
    size = len(seed)
    posteriors = []
    for i in range(size):
        row = [seed[(j-i)%size]*z[j] for j in range(6)]
        total = sum(row)
        posteriors.append([v/total for v in row])
    value = [sum(row[j] for row in posteriors)/size for j in range(6)]
    derivative = [[sum(row[j]*((1 if (j-i)%size == h else 0)
                     -sum(row[l] for l in range(6) if (l-i)%size == h))
                     for i, row in enumerate(posteriors))/size
                   for h in range(1, size)] for j in range(6)]
    q_derivative = [[mp.mpf(0)]*len(controls) for _ in range(6)]
    for h, control in enumerate(controls):
        dz = [2*int((j+1)%6 == control)-int((j+2)%6 == control) for j in range(6)]
        for row in posteriors:
            average = sum(row[j]*dz[j] for j in range(6))
            for j in range(6):
                q_derivative[j][h] += row[j]*(dz[j]-average)/size
    return value, derivative, q_derivative


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("source", type=Path)
    ap.add_argument("--rows", type=int, choices=[18, 30, 42, 44, 48], required=True)
    ap.add_argument("--dps", type=int, default=120)
    ap.add_argument("--q-max-exponent", type=int,
                    help="Rescale initial integer q exponents to this maximum, keeping full period six")
    ap.add_argument("--rng-seed", type=int, default=1)
    ap.add_argument("--seed-jitter-exponents", type=int, default=0)
    ap.add_argument("--max-attempts", type=int, default=500)
    ap.add_argument("--residual-digits", type=int)
    ap.add_argument("--path", choices=("response", "masses", "direct"), default="response",
                    help="Move the response target, or move known positive block masses toward uniform rows")
    ap.add_argument("--q-jitter-exponents", type=int, default=0)
    ap.add_argument("--free-q-count", type=int, choices=(3, 4), default=3)
    ap.add_argument("--fixed-q5-exponent", type=int, default=1,
                    help="With four free q entries, keep q4=1 and q5=2^this positive exponent")
    ap.add_argument("--q-jacobian", choices=("analytic", "difference"), default="analytic")
    ap.add_argument("--save-checkpoints", action="store_true")
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    mp.mp.dps = args.dps
    data = json.loads(args.source.read_text())
    if "seed_centers" in data:
        initial = [list(map(Q, seed)) for seed in data["seed_centers"]]
    else:
        assert args.rows == 18
        initial = [[Q(2) ** e for e in seed] for seed in data["seed_exponents"] if len(seed) == 6]
    rng = random.Random(args.rng_seed)
    if args.seed_jitter_exponents:
        spread = args.seed_jitter_exponents
        initial = [[v * Q(2) ** rng.randrange(-spread, spread + 1) for v in seed] for seed in initial]
    initial = [[v / seed[0] for v in seed] for seed in initial]
    layout = list(map(len, initial))
    assert sum(layout) == args.rows and all(6 % d == 0 for d in layout)
    weights = [number(Q(d, args.rows)) for d in layout]
    q_exponents = data.get("q_exponents")
    if args.q_max_exponent is not None:
        assert q_exponents is not None, "q exponent rescaling requires an exponent source"
        assert args.q_max_exponent >= 3
        old_max = max(q_exponents)
        q_exponents = [(e * args.q_max_exponent + old_max // 2) // old_max for e in q_exponents]
    q_base = ([Q(2)**e for e in q_exponents] if q_exponents is not None
              else list(map(Q, data["q"])))
    q_controls = [0, 1, 3] if args.free_q_count == 3 else [0, 1, 2, 3]
    if args.free_q_count == 4:
        assert q_base[4] == 1 and args.fixed_q5_exponent > 0
        q_base[5] = Q(2)**args.fixed_q5_exponent
        if q_exponents is not None:
            q_exponents[5] = args.fixed_q5_exponent
    if args.q_jitter_exponents:
        for j in q_controls:
            delta = rng.randrange(-args.q_jitter_exponents, args.q_jitter_exponents+1)
            q_base[j] *= Q(2)**delta
            if q_exponents is not None:
                q_exponents[j] += delta
    if args.free_q_count == 3:
        assert q_base[2] != q_base[4] and q_base[2] != q_base[5]
    else:
        assert q_base[4] != q_base[5]
    _, _, pq = setup(q_base)
    scale = list(map(number, pq))
    initial_weights = list(map(Q, data["weight_centers"])) if args.path == "masses" else []
    if initial_weights:
        assert len(initial_weights) == len(layout) and min(initial_weights)>0
        initial_total = sum(initial_weights)
        initial_weights = [number(w/initial_total) for w in initial_weights]
    variables = [mp.log(number(v)) for seed in initial for v in seed[1:]]
    seed_count = len(variables)
    variables += [mp.log(number(q_base[j])) for j in q_controls]
    requested_digits = args.residual_digits if args.residual_digits is not None else args.dps - 40
    assert 0 < requested_digits < args.dps and args.max_attempts > 0
    tolerance = mp.mpf(10) ** -requested_digits

    def core(values, parameter):
        q = list(map(number, q_base))
        for j, value in zip(q_controls, values[seed_count:]):
            q[j] = mp.exp(value)
        z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
        ratios = [z[j] / q[j] for j in range(6)]
        p = [v / sum(ratios) for v in ratios]
        current_weights = ([(1-parameter)*old+parameter*new
                            for old, new in zip(initial_weights, weights)]
                           if args.path == "masses" else weights)
        current, baseline = [mp.mpf(0)] * 6, [mp.mpf(0)] * 6
        current_q = [[mp.mpf(0)]*len(q_controls) for _ in range(6)]
        baseline_q = [[mp.mpf(0)]*len(q_controls) for _ in range(6)]
        J = mp.matrix(5, len(values))
        offset = 0
        for b, d in enumerate(layout):
            seed = [mp.mpf(1)] + [mp.exp(values[offset + h]) for h in range(d - 1)]
            if args.q_jacobian == "analytic":
                B, derivative, dq = response_q_jacobian(seed, z, q_controls)
                if args.path == "response":
                    B0, _, dq0 = response_q_jacobian(list(map(number, initial[b])), z, q_controls)
            else:
                B, derivative = response(seed, z)
                if args.path == "response":
                    B0, _ = response(list(map(number, initial[b])), z)
            for j in range(6):
                current[j] += current_weights[b] * B[j]
                if args.path == "response":
                    baseline[j] += weights[b] * B0[j]
                if args.q_jacobian == "analytic":
                    for h in range(len(q_controls)):
                        current_q[j][h] += current_weights[b]*dq[j][h]
                        if args.path == "response":
                            baseline_q[j][h] += weights[b]*dq0[j][h]
                if j < 5:
                    for h in range(d - 1):
                        J[j, offset + h] = current_weights[b] * derivative[j][h] / scale[j]
            offset += d - 1
        residual = mp.matrix([(current[j] - p[j] if args.path in ("masses", "direct")
                              else current[j] - (1-parameter)*baseline[j] - parameter*p[j]) / scale[j]
                              for j in range(5)])
        if args.q_jacobian == "analytic":
            for h, control in enumerate(q_controls):
                dr = [2*int((j+1)%6 == control)-int((j+2)%6 == control)
                      -int(j == control) for j in range(6)]
                average = sum(p[j]*dr[j] for j in range(6))
                for j in range(5):
                    dp = p[j]*(dr[j]-average)
                    value = (current_q[j][h]-dp if args.path in ("masses", "direct")
                             else current_q[j][h]-(1-parameter)*baseline_q[j][h]-parameter*dp)
                    J[j, seed_count+h] = value/scale[j]
        return max(abs(v) for v in residual), residual, J

    def evaluate(values, parameter):
        error, residual, J = core(values, parameter)
        if args.q_jacobian == "analytic":
            return error, residual, J
        epsilon = mp.mpf("1e-35")
        for h in range(len(q_controls)):
            plus, minus = values[:], values[:]
            plus[seed_count + h] += epsilon
            minus[seed_count + h] -= epsilon
            _, rp, _ = core(plus, parameter)
            _, rm, _ = core(minus, parameter)
            for j in range(5):
                J[j, seed_count + h] = (rp[j] - rm[j]) / (2 * epsilon)
        return error, residual, J

    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record) + "\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items()
                              if k not in ("seed_values", "q_values", "log_variables")}), flush=True)

        emit({"event": "start", "time_utc": utc(), "shape": [args.rows, 6], "period": 6,
              "variables": len(variables), "independent_equations": 5, "row_orbit_lengths": layout,
              "row_marginals": (f"uniform 1/{args.rows}" if args.path != "masses"
                                else f"positive interpolating masses; target uniform 1/{args.rows}"),
              "column_marginals": "uniform 1/6",
              "mpmath_version": mp.__version__, "decimal_digits": args.dps,
              "free_q_coordinates": q_controls, "source": str(args.source),
              "initial_q_exponents": q_exponents,
              "initial_q": list(map(str, q_base)), "path": args.path,
              "q_jacobian": args.q_jacobian,
              "checker_sha256": RUNTIME_SOURCE_SHA256,
              "rng_seed": args.rng_seed, "seed_jitter_exponents": args.seed_jitter_exponents,
              "q_jitter_exponents": args.q_jitter_exponents,
              "max_attempts": args.max_attempts, "residual_digits": requested_digits,
              "verification": "High precision guidance only; no certified SAT/UNSAT"})
        t, step, attempts = mp.mpf(0), mp.mpf(1) if args.path == "direct" else mp.mpf("0.05"), 0
        if args.path == "masses":
            corrected, error, iterations = correct(variables[:], [], [], [], [], tolerance,
                                                   lambda v: evaluate(v, t))
            if corrected is None:
                emit({"event": "initial_correction_failed", "time_utc": utc(),
                      "relative_residual": str(error), "iterations": iterations})
                emit({"event": "stop", "time_utc": utc(), "shape": [args.rows, 6],
                      "parameter_reached": "0", "attempts": 0,
                      "scope": "Initial correction failed; no existence/nonexistence conclusion"})
                return
            variables = corrected
        while t < 1 and attempts < args.max_attempts:
            attempts += 1
            goal = min(mp.mpf(1), t + step)
            result, error, iterations = correct(variables[:], [], [], [], [], tolerance,
                                                 lambda v: evaluate(v, goal))
            if result is None:
                step /= 2
                emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal),
                      "new_step": str(step), "relative_residual": str(error), "iterations": iterations})
                if args.path == "direct":
                    break
                if step < mp.mpf(2) ** -24:
                    break
                continue
            variables, t = result, goal
            progress = {"event": "progress", "time_utc": utc(), "parameter": str(t),
                        "relative_residual": str(error), "iterations": iterations}
            if args.save_checkpoints:
                progress["log_variables"] = list(map(str, variables))
            emit(progress)
            step = min(mp.mpf("0.1"), step * mp.mpf("1.4"))
        if t == 1:
            seeds, offset = [], 0
            for d in layout:
                seeds.append(["1"] + [mp.nstr(mp.exp(variables[offset + h]), args.dps) for h in range(d - 1)])
                offset += d - 1
            q = list(map(number, q_base))
            for j, value in zip(q_controls, variables[seed_count:]):
                q[j] = mp.exp(value)
            emit({"event": "approximate_candidate", "time_utc": utc(), "shape": [args.rows, 6],
                  "period": 6, "seed_values": seeds, "q_values": [mp.nstr(v, args.dps) for v in q],
                  "row_marginals": f"uniform 1/{args.rows}", "column_marginals": "uniform 1/6",
                  "relative_residual": str(error), "verification": "Not certified; interval and original-start binding required"})
        emit({"event": "stop", "time_utc": utc(), "shape": [args.rows, 6],
              "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite guidance only; no inference from failure to find an endpoint"})


if __name__ == "__main__":
    main()
