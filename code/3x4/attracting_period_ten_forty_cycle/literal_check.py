import os, sys
import mpmath as mp
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import attr_map as A
mp.mp.dps = 400
h = A.h; r = A.r; c = [r[i] - h * A.b[i] for i in range(3)] + [h]; OFF = -50000 / h
logK = [[mp.mpf(0) if (j == i or j == 3) else OFF for j in range(4)] for i in range(3)]
def lse(v): m = max(v); return m + mp.log(sum(mp.exp(t - m) for t in v))
def q(x): return [mp.log(c[j]) - lse([logK[i][j] + x[i] for i in range(3)]) for j in range(4)]
def bdrs(logX, logv, n):
    out = []
    for _ in range(n):
        lu = [mp.log(r[i]) - lse([logX[i][j] + logv[j] for j in range(4)]) for i in range(3)]
        logv = [mp.log(c[j]) - lse([logX[i][j] + lu[i] for i in range(3)]) for j in range(4)]
        logX = [[logX[i][j] + lu[i] + logv[j] for j in range(4)] for i in range(3)]
        out.append([logX[i][3] - logX[2][3] for i in range(3)])
    return out
x, v = A.to_actual([mp.mpf(t) for t in A.seed['state_center']])
n = 0; worst = 0; segs = 0
while n < A.P and segs < 5:
    top = max(range(3), key=lambda i: x[i]); a = A.acc_plat(top); N = A.bulk_len(x, v, a, top, A.P - n)
    if N > 1:
        v = [v[i] + N * a[i] for i in range(3)]; x = [x[i] + N * (v[i] - N * a[i]) + a[i] * N * (N + 1) / 2 for i in range(3)]; n += N; continue
    q0 = q(x); qm = q([x[i] - v[i] for i in range(3)])
    lit = bdrs([[logK[i][j] + q0[j] for j in range(4)] for i in range(3)], [q0[j] - qm[j] for j in range(4)], 260)
    xx, vv = list(x), list(v)
    for k in range(260):
        aa = A.acc_exact(xx, vv); vv = [vv[i] + aa[i] for i in range(3)]; xx = [xx[i] + vv[i] for i in range(3)]
        worst = max(worst, max(abs(lit[k][i] - xx[i]) for i in range(2)))
    segs += 1
    while True:   # advance through this crossing with exact steps
        top = max(range(3), key=lambda i: x[i]); a = A.acc_plat(top)
        if A.bulk_len(x, v, a, top, A.P - n) > 1: break
        aa = A.acc_exact(x, v); v = [v[i] + aa[i] for i in range(3)]; x = [x[i] + v[i] for i in range(3)]; n += 1
print('crossings checked', segs, ' max |literal BDRS - recurrence| over 260 steps each:', mp.nstr(worst, 5))
