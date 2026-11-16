#!/usr/bin/env python3
"""Positive six-phase states with individual masses and flexible physical kernels.

The first five columns have four free log ratios per row, fixing one
reference entry. Column five geometrically approaches the live target
column h. Thus the exact endpoint always has a duplicate column pair.
"""
import mpmath as mp

from merge_six_columns import log_step


def controls(h):
    reference = (h + 1) % 5
    return [(i, j) for i in range(12) for j in range(5) if j != reference]


def kernel(base, h, parameter, values):
    assert len(values) == 69 and len(base) == 12 and all(len(row) == 6 for row in base)
    shifts = [[mp.mpf(0)] * 5 for _ in range(12)]
    for (i, j), value in zip(controls(h), values[21:]):
        shifts[i][j] = value
    K = [[row[j] * mp.exp(shifts[i][j]) for j in range(5)] for i, row in enumerate(base)]
    for i, row in enumerate(K):
        if parameter == 0:
            row.append(base[i][5])
        elif parameter == 1:
            row.append(row[h])
        else:
            row.append(mp.exp((1 - parameter) * mp.log(base[i][5]) + parameter * mp.log(row[h])))
    return K


def weights(values):
    raw = [mp.exp(x) for x in values[10:21]] + [mp.mpf(1)]
    return [x / sum(raw) for x in raw]


def evaluate(base, c, h, parameter, values):
    K, r = kernel(base, h, parameter, values), weights(values)
    A, V = mp.eye(10), mp.matrix(10, 59)
    cur, prev, phases = values[:5], values[5:10], []
    for _ in range(6):
        phases.append(cur[:])
        nxt, old_cur, L = log_step(K, r, c, cur, prev)
        z = [mp.exp(2 * a - b) for a, b in zip(cur, prev)] + [mp.mpf(1)]
        den = [sum(a * b for a, b in zip(row, z)) for row in K]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(12)) for j in range(6)]
        posterior = [[r[i] * K[i][j] / (den[i] * D[j]) for j in range(6)] for i in range(12)]
        probability = [[K[i][j] * z[j] / den[i] for j in range(6)] for i in range(12)]
        B = mp.matrix(10, 59)
        for i in range(11):
            for j in range(5):
                B[j, i] = posterior[i][-1] - posterior[i][j]
        for index, (i, a) in enumerate(controls(h)):
            last_derivative = parameter if a == h else mp.mpf(0)
            mean = probability[i][a] + last_derivative * probability[i][-1]
            for j in range(5):
                B[j, 11 + index] = (posterior[i][-1] * (last_derivative - mean)
                                     - posterior[i][j] * (int(j == a) - mean))
        V, A = L * V + B, L * A
        cur, prev = nxt, old_cur
    residual = mp.matrix([a - b for a, b in zip(cur + prev, values[:10])])
    J = mp.matrix(10, 69)
    for i in range(10):
        for j in range(10):
            J[i, j] = A[i, j] - int(i == j)
        for j in range(59):
            J[i, 10 + j] = V[i, j]
    return max(abs(x) for x in residual), residual, J, phases, r, K


def correct(base, c, h, parameter, values, tolerance):
    for iteration in range(80):
        error, residual, J, phases, _, _ = evaluate(base, c, h, parameter, values)
        if error < tolerance:
            gap = min(max(abs(a - b) for a, b in zip(phases[i], phases[j]))
                      for i in range(6) for j in range(i))
            if gap < mp.mpf("1e-5"):
                return None, error, iteration, "phase collapse"
            return values, error, iteration, "corrected"
        try:
            delta = J.T * mp.lu_solve(J * J.T, residual)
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
