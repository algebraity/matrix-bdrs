#!/usr/bin/env python3
"""Merge one physical column of a certified positive six-cycle into another.

Arbitrary row count and at least three source columns are supported.
All row probabilities and remaining row kernel ratios are free. The
endpoint has one fewer column and uniform column probabilities.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
from rotating_search import utc

RUNTIME_SOURCE_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def coordinate_pairs(m, n, h):
    reference = (h + 1) % (n - 1)
    return [(i, j) for i in range(m) for j in range(n - 1) if j != reference]


def physical_data(base, c0, h, parameter, values):
    m, n = len(base), len(c0)
    state_dim = 2 * (n - 1)
    controls = coordinate_pairs(m, n, h)
    assert len(values) == state_dim + m - 1 + len(controls)
    r = [mp.exp(x) for x in values[state_dim:state_dim + m - 1]] + [mp.mpf(1)]
    r = [x / sum(r) for x in r]
    K = [row[:-1] for row in base]
    for (i, j), theta in zip(controls, values[state_dim + m - 1:]):
        K[i][j] *= mp.exp(theta)
    for i, row in enumerate(K):
        last = (base[i][-1] if parameter == 0 else row[h] if parameter == 1 else
                mp.exp((1 - parameter) * mp.log(base[i][-1]) + parameter * mp.log(row[h])))
        row.append(last)
    target = [mp.mpf(1) / ((2 if j in (h, n - 1) else 1) * (n - 1)) for j in range(n)]
    c = [(1 - parameter) * x + parameter * y for x, y in zip(c0, target)]
    return K, r, c


def evaluate(base, c0, h, parameter, values):
    m, n = len(base), len(c0)
    d, state_dim = n - 1, 2 * (n - 1)
    controls = coordinate_pairs(m, n, h)
    K, r, c = physical_data(base, c0, h, parameter, values)
    A, V = mp.eye(state_dim), mp.matrix(state_dim, m - 1 + len(controls))
    cur, prev, phases = values[:d], values[d:state_dim], []
    for _ in range(6):
        phases.append(cur[:])
        nxt, old_cur, L = fixed.log_step(K, r, c, cur, prev)
        z = [mp.exp(2 * a - b) for a, b in zip(cur, prev)] + [mp.mpf(1)]
        den = [sum(x * y for x, y in zip(row, z)) for row in K]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(m)) for j in range(n)]
        P = [[r[i] * K[i][j] / (den[i] * D[j]) for j in range(n)] for i in range(m)]
        probability = [[K[i][j] * z[j] / den[i] for j in range(n)] for i in range(m)]
        B = mp.matrix(state_dim, m - 1 + len(controls))
        for i in range(m - 1):
            for j in range(d):
                B[j, i] = P[i][-1] - P[i][j]
        for a, (i, column) in enumerate(controls):
            last_derivative = parameter if column == h else mp.mpf(0)
            mean = probability[i][column] + last_derivative * probability[i][-1]
            for j in range(d):
                B[j, m - 1 + a] = (P[i][-1] * (last_derivative - mean)
                                    - P[i][j] * (int(j == column) - mean))
        A, V = L * A, L * V + B
        cur, prev = nxt, old_cur
    F = mp.matrix([x - y for x, y in zip(cur + prev, values[:state_dim])])
    J = mp.matrix(state_dim, len(values))
    for i in range(state_dim):
        for j in range(state_dim):
            J[i, j] = A[i, j] - int(i == j)
        for j in range(m - 1 + len(controls)):
            J[i, state_dim + j] = V[i, j]
    return max(abs(x) for x in F), F, J, phases


def correct(base, c, h, parameter, values, tolerance):
    for iteration in range(80):
        error, F, J, phases = evaluate(base, c, h, parameter, values)
        if error < tolerance:
            gap = min(max(abs(x - y) for x, y in zip(phases[i], phases[j]))
                      for i in range(6) for j in range(i))
            return (values, error, iteration, "corrected") if gap >= mp.mpf("1e-5") else (None, error, iteration, "phase collapse")
        try:
            delta = J.T * mp.lu_solve(J * J.T, F)
        except (ZeroDivisionError, ValueError):
            return None, error, iteration, "rank loss"
        size = max(abs(x) for x in delta)
        step = min(mp.mpf(1), 2 / size) if size else mp.mpf(1)
        for _ in range(35):
            trial = [v - step * x for v, x in zip(values, delta)]
            if max(abs(x) for x in trial) < 1024 and evaluate(base, c, h, parameter, trial)[0] < error:
                values = trial
                break
            step /= 2
        else:
            return None, error, iteration, "line search stalled"
    return None, error, 80, "iteration limit"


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
              "endpoint_shape": [m, n - 1], "period": 6, "variables": len(values), "equations": state_dim,
              "merge_pair": [h, n - 1], "uniform_endpoint": True, "dps": args.dps, "mpmath_version": mp.__version__,
              "path": "Live first n-1 kernel entries, one fixed reference per row; last=base_last^(1-t)*live_h^t; column masses interpolate to uniform merged endpoint",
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
