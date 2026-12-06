import os, sys, time, pickle, math
from fractions import Fraction as Q
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mirror import *

CENTER = [round(Q(c) * U) for c in seed['state_center']]
RAD = U // 10 ** 69
THR = 900

def zdual(h, c, R):
    t = [ZERO] * 4; t[h] = ONE
    return (False, (c - R, c + R)) + tuple(t)
def chartEnc(c, R):
    z = [zdual(h, c[h], R) for h in range(4)]
    return (Dsmul(lamIv, z[0]), Dsmul(lamIv, z[1]), Dsmul(hIv, z[2]), Dsmul(hIv, z[3]))
def unchartEnc(e):
    return (Ddiv(e[0], const(lamIv)), Ddiv(e[1], const(lamIv)), Ddiv(e[2], const(hIv)), Ddiv(e[3], const(hIv)))

def top_of(e):
    y = [(e[0][1][0] + e[0][1][1]) // 2, (e[1][1][0] + e[1][1][1]) // 2, 0]
    return max(range(3), key=lambda i: y[i])
def plan_bulk(m, e, remaining):
    y = [e[0][1][0], e[1][1][0], 0]; v = [e[2][1][0], e[3][1][0], 0]
    aa = [aPlat(m, 0)[0], aPlat(m, 1)[0], 0]
    best = remaining
    for l in range(3):
        if l == m: continue
        g0 = Q(y[m] - y[l], U); dv = Q(v[m] - v[l], U); da = Q(aa[m] - aa[l], U)
        A2, B1, C0 = da / 2, dv + da / 2, g0 - THR
        if C0 < 0: return 0
        roots = []
        if A2 == 0:
            if B1 < 0: roots.append(-C0 / B1)
        else:
            disc = B1 * B1 - 4 * A2 * C0
            if disc >= 0:
                sq = Q(math.isqrt(int(disc * 10 ** 200)), 10 ** 100)
                roots += [t for t in ((-B1 - sq) / (2 * A2), (-B1 + sq) / (2 * A2)) if t > 0]
        if roots: best = min(best, int(min(roots)) - 1)
    return max(best, 0)

def run(R, sched=None, keep=False):
    e0 = chartEnc(CENTER, R); e = e0; n = 0; plan = []; idx = 0; snaps = [e0]
    while n < period:
        if sched is None:
            m = top_of(e); N = plan_bulk(m, e, period - n)
            item = ('bulk', m, N) if N > 1 else ('local', m); plan.append(item)
        else:
            item = sched[idx]; idx += 1
        if item[0] == 'bulk':
            e = bulkEnc(item[1], item[2], e); n += item[2]
        else:
            e = stepEnc(item[1], e); n += 1
        assert encOk(e), ('bad at', n, item)
        if keep: snaps.append(e)
    return unchartEnc(e), plan, snaps

if __name__ == '__main__':
    t = time.time()
    Rc, plan, _ = run(0)
    print('center run %.1fs items %d local %d' % (time.time() - t, len(plan), sum(1 for p in plan if p[0] == 'local')))
    print('regionBound', {m: (rb[0], float(Q(rb[1], U)), float(Q(rb[2], U))) for m, rb in __import__("mirror")._rb.items()})
    print('Ret(c)-c', [float(Q(Rc[k][1][0] - CENTER[k], U)) for k in range(4)], 'widths', [float(Q(Rc[k][1][1] - Rc[k][1][0], U)) for k in range(4)])
    t = time.time()
    Rb, _, _ = run(RAD, plan)
    print('box run %.1fs' % (time.time() - t))
    pickle.dump((Rc, Rb, plan), open(os.path.join(os.environ.get('A34_WORK', '.'), 'mirror_runs.pkl'), 'wb'))
