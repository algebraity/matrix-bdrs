"""Independent non-interval integration of the attracting-cycle candidate (own code)."""
import json, os
import mpmath as mp
mp.mp.dps = 400
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data') + '/'
seed = json.load(open(D + 'attracting_three_row_cycle.json'))
P = int(seed['period'])
s = mp.mpf(seed['clock']['period']) / P
r = [mp.mpf(a) for a in seed['masses']]; r.append(1 - sum(r))
b = [mp.mpf(a) for a in seed['bias']]; b.append(1 - sum(b))
lam = mp.mpf(seed['lambda_value'])
h = lam * s
GAP = 1000

def to_actual(u):   # u = (x0~, x1~, w0, w1) -> actual y, v (row 2 = 0)
    return [lam * u[0], lam * u[1], mp.mpf(0)], [lam * s * u[2], lam * s * u[3], mp.mpf(0)]
def to_chart(y, v):
    return [y[0] / lam, y[1] / lam, v[0] / (lam * s), v[1] / (lam * s)]

def acc_exact(x, v):
    m = max(x); p = [mp.exp(a - m) for a in x]; Z = sum(p); p = [a / Z for a in p]
    back = sum(p[l] * mp.exp(-v[l]) for l in range(3))
    A = [-mp.log(1 - h * (b[i] - p[i] * mp.exp(v[i]) * back) / r[i]) for i in range(3)]
    return [a - A[2] for a in A]
def acc_plat(top):
    A = [-mp.log(1 - h * (b[i] - (1 if i == top else 0)) / r[i]) for i in range(3)]
    return [a - A[2] for a in A]
def bulk_len(x, v, a, top, limit):
    best = limit
    for l in range(3):
        if l == top: continue
        A2 = (a[top] - a[l]) / 2; B1 = (v[top] - v[l]) + (a[top] - a[l]) / 2; C0 = x[top] - x[l] - GAP
        if C0 < 0: return 0
        roots = []
        if A2 == 0:
            if B1 < 0: roots.append(-C0 / B1)
        else:
            disc = B1 * B1 - 4 * A2 * C0
            if disc >= 0:
                sq = mp.sqrt(disc)
                roots += [t for t in ((-B1 - sq) / (2 * A2), (-B1 + sq) / (2 * A2)) if t > 0]
        if roots: best = min(best, int(mp.floor(min(roots))))
    return max(best, 0)

def ret(u, record=False):
    x, v = to_actual(u); n = 0; win = []
    while n < P:
        top = max(range(3), key=lambda i: x[i])
        if not win or win[-1] != top: win.append(top)
        a = acc_plat(top); N = bulk_len(x, v, a, top, P - n)
        if N > 1:
            v = [v[i] + N * a[i] for i in range(3)]
            x = [x[i] + N * (v[i] - N * a[i]) + a[i] * N * (N + 1) / 2 for i in range(3)]
            n += N
        else:
            a = acc_exact(x, v); v = [v[i] + a[i] for i in range(3)]; x = [x[i] + v[i] for i in range(3)]; n += 1
    out = to_chart(x, v)
    return (out, win) if record else out

if __name__ == '__main__':
    c = [mp.mpf(a) for a in seed['state_center']]
    out, win = ret(c, True)
    print('winner sequence:', win)
    print('residual at Codex center (chart):', [mp.nstr(o - q, 6) for o, q in zip(out, c)])
    d = mp.mpf('1e-120')
    def jac(u):
        cols = []
        for j in range(4):
            up = list(u); um = list(u); up[j] += d; um[j] -= d
            cols.append([(p - q) / (2 * d) for p, q in zip(ret(up), ret(um))])
        return mp.matrix([[cols[j][i] for j in range(4)] for i in range(4)])
    J = jac(c)
    z = mp.matrix(c)
    for it in range(2):
        res = mp.matrix(ret(list(z))) - z
        z = z - mp.lu_solve(J - mp.eye(4), res)
    res = mp.matrix(ret(list(z))) - z
    print('Newton residual:', [mp.nstr(t, 5) for t in res])
    print('|fixed point - Codex center|:', [mp.nstr(z[i] - c[i], 5) for i in range(4)], ' Codex radius 1e-69')
    J = jac(list(z))
    E, _ = mp.eig(J)
    for e in E:
        print('multiplier', mp.nstr(e, 20), ' 1-|m| =', mp.nstr(1 - abs(e), 8))
    print('det =', mp.nstr(mp.det(J), 40), ' 1-det =', mp.nstr(1 - mp.det(J), 8))
