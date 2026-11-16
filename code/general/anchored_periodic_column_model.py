#!/usr/bin/env python3
"""Add three consecutive retained-coordinate anchors to column merging.

This is numerical guidance, with the same physical model and endpoint
compression as merge_periodic_cycle_columns. At the merged endpoint the
omitted pair coordinates are zero and the anchors fix three full target
directions. No existence, compactness of parameters, or exclusion follows
from a failed continuation.
"""
import mpmath as mp

import merge_periodic_cycle_columns as physical


def first_step(base, c0, h, parameter, values):
    """Return the first log direction and its full parameter derivative."""
    m, n = len(base), len(c0)
    d, state_dim = n - 1, 2 * (n - 1)
    controls = physical.coordinate_pairs(m, n, h)
    K, r, c = physical.physical_data(base, c0, h, parameter, values)
    cur, prev = values[:d], values[d:state_dim]
    following, _, L = physical.fixed.log_step(K, r, c, cur, prev)
    z = [mp.exp(2 * a - b) for a, b in zip(cur, prev)] + [mp.mpf(1)]
    den = [sum(x * y for x, y in zip(row, z)) for row in K]
    D = [sum(r[i] * K[i][j] / den[i] for i in range(m)) for j in range(n)]
    P = [[r[i] * K[i][j] / (den[i] * D[j]) for j in range(n)] for i in range(m)]
    probability = [[K[i][j] * z[j] / den[i] for j in range(n)] for i in range(m)]
    J = mp.matrix(d, len(values))
    for j in range(d):
        for k in range(state_dim):
            J[j, k] = L[j, k]
        for i in range(m - 1):
            J[j, state_dim + i] = P[i][-1] - P[i][j]
        for a, (i, column) in enumerate(controls):
            last_derivative = parameter if column == h else mp.mpf(0)
            mean = probability[i][column] + last_derivative * probability[i][-1]
            J[j, state_dim + m - 1 + a] = (
                P[i][-1] * (last_derivative - mean)
                - P[i][j] * (int(j == column) - mean)
            )
    return following, J


def source_targets(base, c0, h, values):
    d = len(c0) - 1
    keep = [j for j in range(d) if j != h]
    following, _ = first_step(base, c0, h, mp.mpf(0), values)
    return [[values[j] for j in keep], [values[d + j] for j in keep],
            [following[j] for j in keep]]


def evaluate(base, c0, h, parameter, values, targets):
    d, state_dim = len(c0) - 1, 2 * (len(c0) - 1)
    keep = [j for j in range(d) if j != h]
    assert len(targets) == 3 and all(len(row) == len(keep) for row in targets)
    _, F, J, phases = physical.evaluate(base, c0, h, parameter, values)
    following, Dnext = first_step(base, c0, h, parameter, values)
    result = mp.matrix(state_dim + 3 * len(keep), 1)
    derivative = mp.matrix(len(result), len(values))
    for i in range(state_dim):
        result[i] = F[i]
        for k in range(len(values)):
            derivative[i, k] = J[i, k]
    for a, j in enumerate(keep):
        i = state_dim + a
        result[i] = values[j] - targets[0][a]
        derivative[i, j] = 1
        i += len(keep)
        result[i] = values[d + j] - targets[1][a]
        derivative[i, d + j] = 1
        i += len(keep)
        result[i] = following[j] - targets[2][a]
        for k in range(len(values)):
            derivative[i, k] = Dnext[j, k]
    return max(abs(x) for x in result), result, derivative, phases


def correct(base, c0, h, parameter, values, tolerance, targets):
    for iteration in range(80):
        error, F, J, phases = evaluate(base, c0, h, parameter, values, targets)
        if error < tolerance:
            gap = min(max(abs(x - y) for x, y in zip(phases[i], phases[j]))
                      for i in range(6) for j in range(i))
            if gap < mp.mpf("1e-5"):
                return None, error, iteration, "phase collapse"
            return values, error, iteration, "corrected"
        try:
            delta = J.T * mp.lu_solve(J * J.T, F)
        except (ZeroDivisionError, ValueError):
            return None, error, iteration, "rank loss"
        size = max(abs(x) for x in delta)
        step = min(mp.mpf(1), 2 / size) if size else mp.mpf(1)
        for _ in range(35):
            trial = [v - step * x for v, x in zip(values, delta)]
            if max(abs(x) for x in trial) < 1024 and evaluate(
                    base, c0, h, parameter, trial, targets)[0] < error:
                values = trial
                break
            step /= 2
        else:
            return None, error, iteration, "line search stalled"
    return None, error, 80, "iteration limit"
