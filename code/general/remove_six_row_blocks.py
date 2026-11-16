#!/usr/bin/env python3
"""High-precision guidance removing full six-row blocks from the18-row root.

Interpolate removed block masses to zero, varying the retained positive
seeds/masses and three q coordinates. An endpoint is only an approximate
candidate until independent intervals and original-start checks pass.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp
from six_column_shape_continuation import correct
from six_column_uniform_row_search import response_q_jacobian
from rotating_search import utc


def number(value):
    return mp.mpf(value.numerator)/value.denominator


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("source", type=Path)
    ap.add_argument("--keep", required=True, help="Comma-separated retained block indices")
    ap.add_argument("--dps", type=int, default=120)
    ap.add_argument("--max-attempts", type=int, default=250)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    mp.mp.dps = args.dps
    data = json.loads(args.source.read_text())
    seeds = [[Q(v) for v in row] for row in data["seed_centers"]]
    seeds = [[v/row[0] for v in row] for row in seeds]
    masses = list(map(Q, data["weight_centers"]))
    q0 = list(map(Q, data["q"]))
    assert len(seeds) == len(masses) == 3 and all(len(row) == 6 for row in seeds)
    assert min(masses)>0 and min(q0)>0 and all(min(row)>0 for row in seeds)
    kept = list(map(int, args.keep.split(",")))
    assert len(set(kept)) == len(kept) and len(kept) in (1, 2)
    assert all(0 <= i < 3 for i in kept)
    removed = [i for i in range(3) if i not in kept]
    controls = [0, 1, 3]
    assert q0[2] != q0[4] and q0[2] != q0[5]
    z0 = [q0[(j+1)%6]**2/q0[(j+2)%6] for j in range(6)]
    ratios0 = [z0[j]/q0[j] for j in range(6)]
    scale = [number(v/sum(ratios0)) for v in ratios0]
    values = []
    for i in kept:
        values += [mp.log(number(v)) for v in seeds[i][1:]]
        values += [mp.log(number(masses[i]))]
    parameter_count = len(values)
    values += [mp.log(number(q0[j])) for j in controls]
    initial_seeds = [[number(v) for v in row] for row in seeds]
    initial_masses = [number(v) for v in masses]
    tolerance = mp.mpf(10)**(-(args.dps-40))

    def evaluate(v, parameter):
        q = list(map(number, q0))
        for j, value in zip(controls, v[parameter_count:]):
            q[j] = mp.exp(value)
        z = [q[(j+1)%6]**2/q[(j+2)%6] for j in range(6)]
        raw = [z[j]/q[j] for j in range(6)]
        p = [a/sum(raw) for a in raw]
        total = [mp.mpf(0)]*6
        dq = [[mp.mpf(0)]*len(controls) for _ in range(6)]
        J = mp.matrix(6, len(v))
        for index, i in enumerate(kept):
            offset = 6*index
            seed = [mp.mpf(1)]+[mp.exp(v[offset+h]) for h in range(5)]
            mass = mp.exp(v[offset+5])
            B, derivative, derivative_q = response_q_jacobian(seed, z, controls)
            for j in range(6):
                total[j] += mass*B[j]
                for h in range(5):
                    J[j, offset+h] = mass*derivative[j][h]/scale[j]
                J[j, offset+5] = mass*B[j]/scale[j]
                for h in range(len(controls)):
                    dq[j][h] += mass*derivative_q[j][h]
        for i in removed:
            mass = (1-parameter)*initial_masses[i]
            B, _, derivative_q = response_q_jacobian(initial_seeds[i], z, controls)
            for j in range(6):
                total[j] += mass*B[j]
                for h in range(len(controls)):
                    dq[j][h] += mass*derivative_q[j][h]
        for h, control in enumerate(controls):
            log_features = [2*int((j+1)%6 == control)-int((j+2)%6 == control)
                            -int(j == control) for j in range(6)]
            mean = sum(p[j]*log_features[j] for j in range(6))
            for j in range(6):
                J[j, parameter_count+h] = (dq[j][h]-p[j]*(log_features[j]-mean))/scale[j]
        residual = mp.matrix([(total[j]-p[j])/scale[j] for j in range(6)])
        return max(abs(a) for a in residual), residual, J

    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(record)+"\n")
            out.flush()
            print(json.dumps({k: v for k, v in record.items()
                              if k not in ("log_variables", "seed_values", "q_values", "weights")}), flush=True)
        emit({"event": "start", "time_utc": utc(), "source": str(args.source),
              "source_sha256": hashlib.sha256(args.source.read_bytes()).hexdigest(),
              "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "shape": [6*len(kept), 6], "period": 6,
              "retained_source_blocks": kept, "removed_source_blocks": removed,
              "variables": len(values), "equations": 6, "q_controls": controls,
              "dps": args.dps, "mpmath_version": mp.__version__,
              "scope": "Numerical guidance only; no certified endpoint or exclusion"})
        t, step, attempts = mp.mpf(0), mp.mpf("0.05"), 0
        corrected, error, iterations = correct(values[:], [], [], [], [], tolerance,
                                               lambda v: evaluate(v, t))
        if corrected is None:
            emit({"event": "initial_correction_failed", "time_utc": utc(),
                  "residual": str(error), "iterations": iterations})
        else:
            values = corrected
            while t < 1 and attempts < args.max_attempts:
                attempts += 1
                goal = min(mp.mpf(1), t+step)
                result, error, iterations = correct(values[:], [], [], [], [], tolerance,
                                                      lambda v: evaluate(v, goal))
                if result is None:
                    step /= 2
                    emit({"event": "step_failed", "time_utc": utc(), "parameter": str(goal),
                          "new_step": str(step), "residual": str(error), "iterations": iterations})
                    if step < mp.mpf(2)**-24:
                        break
                    continue
                values, t = result, goal
                emit({"event": "progress", "time_utc": utc(), "parameter": str(t),
                      "residual": str(error), "iterations": iterations,
                      "log_variables": list(map(str, values))})
                step = min(mp.mpf("0.1"), step*mp.mpf("1.4"))
            if t == 1:
                endpoint_seeds, endpoint_masses = [], []
                for i in range(len(kept)):
                    endpoint_seeds.append(["1"]+[mp.nstr(mp.exp(values[6*i+h]), args.dps)
                                                   for h in range(5)])
                    endpoint_masses.append(mp.nstr(mp.exp(values[6*i+5]), args.dps))
                q = list(map(number, q0))
                for j, value in zip(controls, values[parameter_count:]):
                    q[j] = mp.exp(value)
                emit({"event": "approximate_candidate", "time_utc": utc(),
                      "shape": [6*len(kept), 6], "period": 6,
                      "seed_values": endpoint_seeds, "weights": endpoint_masses,
                      "q_values": [mp.nstr(a, args.dps) for a in q],
                      "retained_source_blocks": kept, "relative_residual": str(error),
                      "verification": "Approximate only; independent interval/original-start/row-direction checks required"})
        emit({"event": "stop", "time_utc": utc(), "shape": [6*len(kept), 6],
              "parameter_reached": str(t), "attempts": attempts,
              "scope": "Finite guidance only; no nonexistence or convergence inference"})


if __name__ == "__main__":
    main()
