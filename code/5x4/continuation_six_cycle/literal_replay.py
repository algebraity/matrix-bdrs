#!/usr/bin/env python3
"""High-precision replay of a positive periodic-state point certificate.

Written separately from the search scripts and from the interval checkers in
code/general/periodic_state_interval. Reads only the exact rational model
(kernel, marginals) and the approximate state centre from the certificate.
1. exact checks with Fractions: positivity, probability marginals, rank, pairwise
   non-proportional rows, largest cross-ratio;
2. Newton polish of the period-p state at high precision (finite differences);
3. literal BDRS replay (u = r/(Xv), v = c/(X^T u), X <- diag(u) X diag(v)) for
   four periods from M = K diag(current), v^{-1} = current/previous.
Multi-precision arithmetic, not interval arithmetic: this is a consistency check
and a measurement of the oscillation size, not the existence proof.

usage: literal_replay.py CERTIFICATE.json [decimal digits, default 140]"""
import sys, json, itertools
from fractions import Fraction as Q
import mpmath as mp

sys.set_int_max_str_digits(0)
mp.mp.dps = int(sys.argv[2]) if len(sys.argv) > 2 else 140
d = json.load(open(sys.argv[1]))
K = [[Q(x) for x in row] for row in d['kernel']]
r = [Q(x) for x in d['row_marginals']]; c = [Q(x) for x in d['column_marginals']]
st = [Q(x) for x in d['state_centers']]; p = d['period']
m, n = len(K), len(K[0])
out = dict(file=sys.argv[1], shape=[m, n], period=p, dps=mp.mp.dps)
out['exact_positive'] = min(min(row) for row in K) > 0 and min(r) > 0 and min(c) > 0
out['exact_marginal_sums_one'] = sum(r) == 1 and sum(c) == 1


def rank(A):
    A = [row[:] for row in A]; rk = 0
    for j in range(len(A[0])):
        piv = next((i for i in range(rk, len(A)) if A[i][j] != 0), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        for i in range(rk + 1, len(A)):
            f = A[i][j] / A[rk][j]
            if f: A[i] = [x - f * y for x, y in zip(A[i], A[rk])]
        rk += 1
    return rk


out['exact_rank'] = rank(K)
out['exact_rows_pairwise_nonproportional'] = all(
    any(K[i][j] * K[k][0] != K[k][j] * K[i][0] for j in range(1, n)) for i in range(m) for k in range(i))
f = lambda q: mp.mpf(q.numerator) / q.denominator
lK = [[mp.log(f(x)) for x in row] for row in K]
out['log2_max_cross_ratio'] = float(max(abs(lK[i][j] + lK[k][l] - lK[i][l] - lK[k][j])
                                        for i in range(m) for k in range(i) for j in range(n) for l in range(j)) / mp.log(2))
Km = [[f(x) for x in row] for row in K]; rm = [f(x) for x in r]; cm = [f(x) for x in c]
out['min_r'] = mp.nstr(min(rm), 3); out['min_c'] = mp.nstr(min(cm), 3)


def step(X, v):
    u = [rm[i] / sum(X[i][j] * v[j] for j in range(n)) for i in range(m)]
    w = [cm[j] / sum(X[i][j] * u[i] for i in range(m)) for j in range(n)]
    return [[u[i] * X[i][j] * w[j] for j in range(n)] for i in range(m)], w


def start(z):
    cur = [mp.exp(x) for x in z[:n - 1]] + [mp.mpf(1)]; prev = [mp.exp(x) for x in z[n - 1:]] + [mp.mpf(1)]
    return [[Km[i][j] * cur[j] for j in range(n)] for i in range(m)], [cur[j] / prev[j] for j in range(n)]


def F(z):
    """log-state after p literal steps minus log-state before; state = (current, previous) directions."""
    X, v = start(z)
    cum = [mp.exp(x) for x in z[:n - 1]] + [mp.mpf(1)]
    prevcum = [mp.exp(x) for x in z[n - 1:]] + [mp.mpf(1)]
    for _ in range(p):
        X, w = step(X, v); prevcum = cum; cum = [cum[j] * w[j] for j in range(n)]; v = w
    a = [mp.log(cum[j] / cum[n - 1]) for j in range(n - 1)]; b = [mp.log(prevcum[j] / prevcum[n - 1]) for j in range(n - 1)]
    return [x - y for x, y in zip(a + b, z)]


z = [mp.log(f(x)) for x in st]; D = 2 * (n - 1); h = mp.mpf(10) ** (-mp.mp.dps // 3)
for it in range(12):
    Fz = F(z); nrm = max(abs(x) for x in Fz)
    if nrm < mp.mpf(10) ** (-(mp.mp.dps - 25)): break
    J = mp.zeros(D)
    for a in range(D):
        z2 = z[:]; z2[a] += h; Fa = F(z2)
        for b in range(D): J[b, a] = (Fa[b] - Fz[b]) / h
    dz = mp.lu_solve(J, mp.matrix([-x for x in Fz])); z = [z[a] + dz[a] for a in range(D)]
out['newton_iterations'] = it; out['newton_residual'] = mp.nstr(nrm, 3)
out['state_shift_from_certificate_centre_log'] = mp.nstr(max(abs(z[a] - mp.log(f(st[a]))) for a in range(D)), 3)

X, v = start(z)
tot = sum(sum(row) for row in X); X = [[x / tot for x in row] for row in X]   # harmless scalar gauge: total mass one
periods = 4; ph = []
for k in range(periods * p + 1):
    ph.append(X); X, v = step(X, v)
ph = ph[1:]   # ph[k] = X^{k+1}: every phase after at least one update (column sums exact)
labs = lambda A, B: max(abs(A[i][j] - B[i][j]) for i in range(m) for j in range(n))
llog = lambda A, B: max(abs(mp.log(A[i][j] / B[i][j])) for i in range(m) for j in range(n))
base = (periods - 2) * p
out['return_error_log_last_period'] = mp.nstr(max(llog(ph[base + k], ph[base - p + k]) for k in range(p)), 3)
pairs = list(itertools.combinations(range(p), 2))
out['min_phase_separation_log_entries'] = mp.nstr(min(llog(ph[base + a], ph[base + b]) for a, b in pairs), 6)
out['min_phase_separation_abs_entries'] = mp.nstr(min(labs(ph[base + a], ph[base + b]) for a, b in pairs), 3)
rowerr = [sum(abs(sum(ph[base + k][i]) - rm[i]) for i in range(m)) for k in range(p)]
colerr = [sum(abs(sum(ph[base + k][i][j] for i in range(m)) - cm[j]) for j in range(n)) for k in range(p)]
out['L1_row_marginal_error_by_phase'] = [mp.nstr(x, 3) for x in rowerr]
out['max_L1_column_marginal_error'] = mp.nstr(max(colerr), 3)
out['oscillation'] = 'macroscopic' if max(rowerr) > mp.mpf('1e-3') else 'microscopic'
print(json.dumps(out, indent=1))
