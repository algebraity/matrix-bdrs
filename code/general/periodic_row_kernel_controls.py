#!/usr/bin/env python3
"""Fixed-total row deletion with individual retained masses and live kernels.

All auxiliary probabilities are externally prescribed. Five log kernel
ratios per retained row use the last column as a fixed reference. This
does not allow the raw-weight common-scale escape of the old path.
"""
import mpmath as mp

from merge_six_columns import log_step


def parameters(group):
    return [(i, j) for i in group for j in range(5)]


def kernel(base, group, values):
    offset = 10 + len(group) - 1
    assert len(values) == 6 * len(group) + 9
    K = [row[:] for row in base]
    for (i, j), x in zip(parameters(group), values[offset:]):
        K[i][j] *= mp.exp(x)
    return K


def weights(group, background, values):
    assert len(set(group)) == len(group) and len(group) >= 2
    assert min(background) >= 0 and sum(background) < 1
    assert all(background[i] == 0 for i in group)
    raw = [mp.exp(x) for x in values[10:10 + len(group) - 1]] + [mp.mpf(1)]
    p = [x / sum(raw) for x in raw]
    total = 1 - sum(background)
    r = background[:]
    for i, probability in zip(group, p):
        r[i] = total * probability
    return r, p


def evaluate(base, c, group, background, values):
    K = kernel(base, group, values)
    r, conditional = weights(group, background, values)
    count = len(values) - 10
    A, V = mp.eye(10), mp.matrix(10, count)
    cur, prev, phases = values[:5], values[5:10], []
    for _ in range(6):
        phases.append(cur[:])
        nxt, old_cur, L = log_step(K, r, c, cur, prev)
        z = [mp.exp(2 * a - b) for a, b in zip(cur, prev)] + [mp.mpf(1)]
        den = [sum(a * b for a, b in zip(row, z)) for row in K]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(len(K))) for j in range(6)]
        posterior = {i: [r[i] * K[i][j] / (den[i] * D[j]) for j in range(6)] for i in group}
        group_posterior = [sum(posterior[i][j] for i in group) for j in range(6)]
        B = mp.matrix(10, count)
        for a, i in enumerate(group[:-1]):
            for j in range(5):
                B[j, a] = (posterior[i][-1] - posterior[i][j]
                           - conditional[a] * (group_posterior[-1] - group_posterior[j]))
        for a, (i, column) in enumerate(parameters(group)):
            mean = K[i][column] * z[column] / den[i]
            for j in range(5):
                B[j, len(group) - 1 + a] = -posterior[i][-1] * mean - posterior[i][j] * (int(j == column) - mean)
        A, V = L * A, L * V + B
        cur, prev = nxt, old_cur
    F = mp.matrix([x - y for x, y in zip(cur + prev, values[:10])])
    J = mp.matrix(10, len(values))
    for i in range(10):
        for j in range(10):
            J[i, j] = A[i, j] - int(i == j)
        for j in range(count):
            J[i, 10 + j] = V[i, j]
    return max(abs(x) for x in F), F, J, phases, r, K


def correct(base, c, group, background, values, tolerance):
    for iteration in range(80):
        error, F, J, phases, _, _ = evaluate(base, c, group, background, values)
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
            if max(abs(x) for x in trial) < 1024 and evaluate(base, c, group, background, trial)[0] < error:
                values = trial
                break
            step /= 2
        else:
            return None, error, iteration, "line search stalled"
    return None, error, 80, "iteration limit"
