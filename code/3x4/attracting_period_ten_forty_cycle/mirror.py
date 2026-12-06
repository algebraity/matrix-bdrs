"""Bit-exact Python mirror of A34Fixed/A34Eval/A34Bulk (Lean). Int '/' = floor for b>0."""
import json, os
from fractions import Fraction as Q

U = 2 ** 768
def cdiv(a, b): return -((-a) // b)
def iabs(a): return -a if a < 0 else a
def ediv(a, b):  # Lean Int.ediv (Euclidean); b may be negative only in no call here
    assert b > 0
    return a // b

# ---- Iv ----
def add(a, b): return (a[0] + b[0], a[1] + b[1])
def sub(a, b): return (a[0] - b[1], a[1] - b[0])
def neg(a): return (-a[1], -a[0])
def mul(a, b):
    p1, p2, p3, p4 = a[0]*b[0], a[0]*b[1], a[1]*b[0], a[1]*b[1]
    return (ediv(min(min(p1, p2), min(p3, p4)), U), cdiv(max(max(p1, p2), max(p3, p4)), U))
def dvi(a, b):
    x, y = a[0] * U, a[1] * U
    # Lean ediv with possibly nonpositive divisor only occurs when flagged bad; mirror Euclid
    def ed(p, q): return p // q if q > 0 else (-(p // -q) if q < 0 else 0)
    def cd(p, q): return -ed(-p, q)
    return (min(min(ed(x, b[0]), ed(x, b[1])), min(ed(y, b[0]), ed(y, b[1]))),
            max(max(cd(x, b[0]), cd(x, b[1])), max(cd(y, b[0]), cd(y, b[1]))))
def divn(a, k): return (ediv(a[0], k), cdiv(a[1], k))
def sqPos(a):
    l = max(a[0], 0); return (ediv(l * l, U), cdiv(a[1] * a[1], U))
ONE = (U, U); ZERO = (0, 0)
def magn(a): return max(iabs(a[0]), iabs(a[1]))
def taylorLoop(u, n, i, term, s):
    for _ in range(n):
        t = divn(mul(term, u), i); term = t; s = add(s, t); i += 1
    return s
def sqLoop(n, s):
    for _ in range(n): s = sqPos(s)
    return s
_expcache = {}
def expPt(x):
    if x in _expcache: return _expcache[x]
    u = (ediv(x, 1048576), cdiv(x, 1048576))
    s = taylorLoop(u, 59, 1, ONE, ONE)
    r = sqLoop(20, (max(s[0] - 1, 0), s[1] + 1)); _expcache[x] = r; return r
def expOk(a): return a[1] <= 1024 * U
def expIv(a):
    return (0 if a[0] <= -600 * U else expPt(a[0])[0], 1 if a[1] <= -600 * U else expPt(a[1])[1])
def logLoop(y, n, k, term, s):
    for _ in range(n):
        t = mul(term, y); term = t; s = add(s, divn(t, k)); k += 1
    return s
def neglogPt(y):
    s = logLoop((y, y), 13, 1, ONE, ZERO); return (s[0] - 1, s[1] + 1)
logBound = ediv(U, 1152921504606846976)
def neglogOk(a): return iabs(a[0]) <= logBound and iabs(a[1]) <= logBound
def neglogIv(a): return (neglogPt(a[0])[0], neglogPt(a[1])[1])

# ---- Dl: (bad, v, t0, t1, t2, t3) ----
def tan(d): return d[2:]
def const(a): return (False, a, ZERO, ZERO, ZERO, ZERO)
def map2(bad, v, f, a, b): return (bad, v) + tuple(f(x, y) for x, y in zip(tan(a), tan(b)))
def Dadd(a, b): return map2(a[0] or b[0], add(a[1], b[1]), add, a, b)
def Dsub(a, b): return map2(a[0] or b[0], sub(a[1], b[1]), sub, a, b)
def Dneg(a): return (a[0], neg(a[1])) + tuple(neg(x) for x in tan(a))
def Dmul(a, b): return map2(a[0] or b[0], mul(a[1], b[1]), lambda x, y: add(mul(a[1], y), mul(x, b[1])), a, b)
def Ddiv(a, b):
    q = dvi(a[1], b[1])
    return map2(a[0] or b[0] or not (0 < b[1][0]), q, lambda x, y: dvi(sub(x, mul(q, y)), b[1]), a, b)
def Dsmul(c, a): return (a[0], mul(c, a[1])) + tuple(mul(c, x) for x in tan(a))
def Dexp(a):
    e = expIv(a[1]); return (a[0] or not expOk(a[1]), e) + tuple(mul(e, x) for x in tan(a))
def Dneglog(a):
    den = sub(ONE, a[1])
    return (a[0] or not neglogOk(a[1]) or not (0 < den[0]), neglogIv(a[1])) + tuple(dvi(x, den) for x in tan(a))

# ---- data ----
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data', 'attracting_three_row_cycle.json')
seed = json.load(open(D))
def fr(s): f = Q(s); return f.numerator, f.denominator
period = 10 ** 40
TqN, TqD = fr(seed['clock']['period']); r0N, r0D = fr(seed['masses'][0]); r1N, r1D = fr(seed['masses'][1])
b0N, b0D = fr(seed['bias'][0]); b1N, b1D = fr(seed['bias'][1]); lN, lD = fr(seed['lambda_value'])
def qIv(n, d): return (ediv(n * U, d), cdiv(n * U, d))
sIv = qIv(TqN, TqD * period); lamIv = qIv(lN, lD); hIv = mul(lamIv, sIv)
LIv = dvi((50000 * U, 50000 * U), hIv)
def rIv(i): return [qIv(r0N, r0D), qIv(r1N, r1D), sub(sub(ONE, qIv(r0N, r0D)), qIv(r1N, r1D))][i]
def bIv(i): return [qIv(b0N, b0D), qIv(b1N, b1D), sub(sub(ONE, qIv(b0N, b0D)), qIv(b1N, b1D))][i]
def cIv(j): return sub(rIv(j), mul(hIv, bIv(j)))
def crIv(j, i): return dvi(cIv(j), rIv(i))
def hrIv(i): return dvi(hIv, rIv(i))
oA = [1, 0, 0]; oB = [2, 2, 1]
one_ = const(ONE)
def leak(a): return Dexp(Dsub(a, const(LIv)))
def eta(d, j): return Dadd(leak(Dsub(d[oA[j]], d[j])), leak(Dsub(d[oB[j]], d[j])))
def G(d, w, j):
    n = eta(d, j)
    return Ddiv(Dadd(one_, eta([Dsub(d[l], w[l]) for l in range(3)], j)), Dmul(Dadd(one_, n), Dadd(one_, n)))
def ex1(m, d, l): return one_ if l == m else Dexp(d[l])
def ewn1(m, w, l): return one_ if l == m else Ddiv(one_, Dexp(w[l]))
def Z(m, d): return Dadd(Dadd(ex1(m, d, 0), ex1(m, d, 1)), ex1(m, d, 2))
def B(m, d, w):
    return Dadd(Dadd(Dmul(ex1(m, d, 0), ewn1(m, w, 0)), Dmul(ex1(m, d, 1), ewn1(m, w, 1))), Dmul(ex1(m, d, 2), ewn1(m, w, 2)))
def P(m, d, w, i):
    z = Z(m, d); return Ddiv(Dmul(Dmul(ex1(m, d, i), ex1(m, w, i)), B(m, d, w)), Dmul(z, z))
def Ei(d, w, i, j): return leak(Dadd(Dsub(d[i], d[j]), Dsub(w[i], w[j])))
def leakTerms(d, w, i):
    return Dadd(Dsmul(crIv(oA[i], i), Dmul(Ei(d, w, i, oA[i]), G(d, w, oA[i]))),
                Dsmul(crIv(oB[i], i), Dmul(Ei(d, w, i, oB[i]), G(d, w, oB[i]))))
def Phi(m, d, w, i):
    return Dadd(Dadd(Dsmul(crIv(i, i), G(d, w, i)), Dsmul(hrIv(i), P(m, d, w, i))), leakTerms(d, w, i))
def accel(m, d, w, i): return Dneglog(Dsub(one_, Phi(m, d, w, i)))
def rel(m, x0, x1, l):
    if l == m: return const(ZERO)
    xs = [x0, x1, const(ZERO)]
    return Dsub(xs[l], xs[m])
def stepEnc(m, e):
    y0, y1, v0, v1 = e
    d = [rel(m, y0, y1, l) for l in range(3)]; w = [rel(m, v0, v1, l) for l in range(3)]
    A2 = accel(m, d, w, 2)
    a0 = Dsub(accel(m, d, w, 0), A2); a1 = Dsub(accel(m, d, w, 1), A2)
    nv0 = Dadd(v0, a0); nv1 = Dadd(v1, a1)
    return (Dadd(y0, nv0), Dadd(y1, nv1), nv0, nv1)
def encOk(e): return not any(x[0] for x in e)

# ---- bulk ----
GAPc, SPRc, Wc = 650, 10 ** 41, 40
def ind(b): return ONE if b else ZERO
TWO = (2 * U, 2 * U)
def platArg(m, i): return dvi(mul(hIv, sub(bIv(i), ind(i == m))), rIv(i))
def platPhi(m, i): return sub(ONE, platArg(m, i))
def aPlat(m, k): return sub(neglogIv(platArg(m, k)), neglogIv(platArg(m, 2)))
def platOk(m): return neglogOk(platArg(m, 0)) and neglogOk(platArg(m, 1)) and neglogOk(platArg(m, 2))
def regVar(m, l, lo, hi, vel):
    c = [sub(ind(l == k), ind(m == k)) for k in range(3)]
    return (False, (lo, hi), ZERO, ZERO, c[0], c[1]) if vel else (False, (lo, hi), c[0], c[1], ZERO, ZERO)
def Gm1(d, w, j):
    n = eta(d, j)
    return Ddiv(Dsub(Dsub(eta([Dsub(d[l], w[l]) for l in range(3)], j), Dsmul(TWO, n)), Dmul(n, n)),
                Dmul(Dadd(one_, n), Dadd(one_, n)))
def Pdev(m, d, w, i):
    if i == m:
        a, b = oA[m], oB[m]
        s = Dadd(ex1(m, d, a), ex1(m, d, b)); z = Z(m, d)
        return Ddiv(Dsub(Dsub(Dadd(Dmul(ex1(m, d, a), ewn1(m, w, a)), Dmul(ex1(m, d, b), ewn1(m, w, b))), Dsmul(TWO, s)),
                         Dmul(s, s)), Dmul(z, z))
    return P(m, d, w, i)
def Dev(m, d, w, i):
    return Dadd(Dadd(Dsmul(crIv(i, i), Gm1(d, w, i)), Dsmul(hrIv(i), Pdev(m, d, w, i))), leakTerms(d, w, i))
def delta(m, d, w, i): return Dneglog(Dneg(Ddiv(Dev(m, d, w, i), const(platPhi(m, i)))))
def regionDuals(m):
    d = [const(ZERO) if l == m else regVar(m, l, -SPRc * U, -GAPc * U, False) for l in range(3)]
    w = [const(ZERO) if l == m else regVar(m, l, -Wc * U, Wc * U, True) for l in range(3)]
    d2 = delta(m, d, w, 2)
    return Dsub(delta(m, d, w, 0), d2), Dsub(delta(m, d, w, 1), d2)
def tanMax(a): return max(max(magn(a[2]), magn(a[3])), max(magn(a[4]), magn(a[5])))
_rb = {}
def regionBound(m):
    if m not in _rb:
        r = regionDuals(m)
        _rb[m] = (not r[0][0] and not r[1][0] and platOk(m), max(magn(r[0][1]), magn(r[1][1])), max(tanMax(r[0]), tanMax(r[1])))
    return _rb[m]
def lowQ(g0, sp, ac, N):
    b = min(g0, g0 + N * sp + N * N * ac)
    if 0 < ac and sp < 0 and -sp <= 2 * ac * N: return min(b, g0 - cdiv(sp * sp, 4 * ac))
    return b
def pathLow(g, dv, da, N): return lowQ(g[0], ediv(2 * dv[0] + da[0], 2), ediv(da[0], 2), N)
def ycoord(e, l): return [e[0][1], e[1][1], ZERO][l]
def vcoord(e, l): return [e[2][1], e[3][1], ZERO][l]
def acoord(m, l): return [aPlat(m, 0), aPlat(m, 1), ZERO][l]
def scaleN(a, N): return (a[0] * N, a[1] * N)
def pad(a, e): return (a[0] - e, a[1] + e)
def guardOk(m, l, e, N, ex, ev):
    g = sub(ycoord(e, m), ycoord(e, l)); dv = sub(vcoord(e, m), vcoord(e, l)); da = sub(acoord(m, m), acoord(m, l))
    w0 = sub(vcoord(e, l), vcoord(e, m)); wN = add(w0, scaleN(neg(da), N))
    return (GAPc * U + 2 * ex <= pathLow(g, dv, da, N) and SPRc * U >= -pathLow(neg(g), neg(dv), neg(da), N) + 2 * ex
            and magn(w0) + 2 * ev <= Wc * U and magn(wN) + 2 * ev <= Wc * U)
def tanMag(d, h): return magn(d[2 + h])
def tanLoad(e, N, h): return tanMag(e[0], h) + tanMag(e[1], h) + (N + 1) * (tanMag(e[2], h) + tanMag(e[3], h))
def advY(y, v, a, N, T2, ex, Ey):
    return (y[0] or v[0], pad(add(add(y[1], scaleN(v[1], N)), scaleN(a, T2)), ex)) + \
        tuple(pad(add(y[2 + h], scaleN(v[2 + h], N)), Ey) for h in range(4))
def advV(v, a, N, ev, Ev): return (v[0], pad(add(v[1], scaleN(a, N)), ev)) + tuple(pad(v[2 + h], Ev) for h in range(4))
def bulkEnc(m, N, e):
    ok0, eps, epsd = regionBound(m)
    T2 = N * (N + 1) // 2; ex = eps * T2 + 1; ev = eps * N + 1
    M = max(max(tanLoad(e, N, 0), tanLoad(e, N, 1)), max(tanLoad(e, N, 2), tanLoad(e, N, 3)))
    E = 2 * cdiv(epsd * M, U) * T2 + 1
    beta = cdiv(epsd * (M + 4 * E), U)
    Ey, Ev = beta * T2, beta * N
    ok = ok0 and encOk(e) and 0 < N and beta * T2 <= E and guardOk(m, oA[m], e, N, ex, ev) and guardOk(m, oB[m], e, N, ex, ev)
    out = (advY(e[0], e[2], aPlat(m, 0), N, T2, ex, Ey), advY(e[1], e[3], aPlat(m, 1), N, T2, ex, Ey),
           advV(e[2], aPlat(m, 0), N, ev, Ev), advV(e[3], aPlat(m, 1), N, ev, Ev))
    if ok: return out
    return tuple((True,) + x[1:] for x in out)

def lean_iv(a): return '⟨%d, %d⟩' % a
def lean_dl(d): return '⟨%s, %s, %s, %s, %s, %s⟩' % ((('true' if d[0] else 'false'),) + tuple(lean_iv(x) for x in d[1:]))
def lean_enc(e): return '⟨%s, %s, %s, %s⟩' % tuple(lean_dl(d) for d in e)
