#!/usr/bin/env python3
"""Numerical illustration (not a proof) of openness: perturb EVERY entry of the input matrix M and of
the start v by independent factors exp(eps*N(0,1)), keep r and c, run literal BDRS at 80 digits and
report whether the run settles on a period-6 cycle with distinct phases."""
import sys, json, random, itertools, mpmath as mp
from fractions import Fraction as Q
sys.set_int_max_str_digits(0); mp.mp.dps = 80
d = json.load(open(sys.argv[1])); eps = float(sys.argv[2]); periods = int(sys.argv[3]); seed = int(sys.argv[4])
f = lambda s: mp.mpf(Q(s).numerator) / Q(s).denominator
K = [[f(x) for x in r] for r in d['kernel']]; r = [f(x) for x in d['row_marginals']]; c = [f(x) for x in d['column_marginals']]
st = [f(x) for x in d['state_centers']]; m, n = len(K), len(K[0]); p = d['period']
cur = st[:n-1] + [mp.mpf(1)]; prev = st[n-1:] + [mp.mpf(1)]
rng = random.Random(seed); g = lambda: mp.exp(mp.mpf(eps * rng.gauss(0, 1)))
X = [[K[i][j] * cur[j] * g() for j in range(n)] for i in range(m)]; v = [cur[j] / prev[j] * g() for j in range(n)]
hist = []
for k in range(periods * p):
    u = [r[i] / sum(X[i][j] * v[j] for j in range(n)) for i in range(m)]
    v = [c[j] / sum(X[i][j] * u[i] for i in range(m)) for j in range(n)]
    X = [[u[i] * X[i][j] * v[j] for j in range(n)] for i in range(m)]; hist.append(X); hist = hist[-2 * p:]
    if (k + 1) % (p * max(1, periods // 5)) == 0 and len(hist) == 2 * p:
        ret = max(abs(mp.log(hist[-1][i][j] / hist[-1 - p][i][j])) for i in range(m) for j in range(n))
        print(f'  after {(k+1)//p} periods: max|log X(k+6)-log X(k)| = {mp.nstr(ret, 3)}', flush=True)
P = hist[-p:]
sep = min(max(abs(mp.log(P[a][i][j] / P[b][i][j])) for i in range(m) for j in range(n)) for a, b in itertools.combinations(range(p), 2))
rowerr = max(sum(abs(sum(P[a][i]) - r[i]) for i in range(m)) for a in range(p))
print(f'  eps={eps} seed={seed}: final min phase separation {mp.nstr(sep, 5)} nats, max L1 row error {mp.nstr(rowerr, 3)}')
