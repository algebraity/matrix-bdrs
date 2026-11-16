#!/usr/bin/env python3
"""Directed-interval test that a certified periodic point is ATTRACTING.

Input: a point certificate accepted by code/general/periodic_state_interval/check.py.
1. Re-run that checker's `replay` (existence and uniqueness of the period-p point of the
   normalized pair map P in the box U, positivity, phase separation).
2. With the checker's own `system`, enclose A = D(P^p) on the whole box U in the scaled
   coordinates u = state/centre (the function returns D F = A - I).
3. For an exactly invertible rational T (default identity; optionally the rounded real
   eigenbasis of the midpoint), enclose B = T^-1 A T and square it k times in interval
   arithmetic. If some ||B^(2^k)||_inf has upper bound < 1, then every matrix in the
   enclosure, in particular A at the true root, has spectral radius
   <= bound^(1/2^k) < 1: the root is a linearly attracting fixed point of P^p.
Everything after step 1 is new here; the checker code is imported unchanged."""
import sys, json, importlib.util
from fractions import Fraction as Q
from datetime import datetime, timezone
import hashlib
import mpmath as mp

CHECK = str(__import__('pathlib').Path(__file__).resolve().parents[3] / 'code/general/periodic_state_interval/check.py')
spec = importlib.util.spec_from_file_location('team_check', CHECK); tc = importlib.util.module_from_spec(spec); spec.loader.exec_module(tc)
sys.set_int_max_str_digits(0)
path = sys.argv[1]; dps = int(sys.argv[2]) if len(sys.argv) > 2 else 330
use_T = len(sys.argv) > 3 and sys.argv[3] == 'eig'
started = datetime.now(timezone.utc).isoformat()
raw = open(path, 'rb').read(); data = json.loads(raw)
base = tc.replay(data, dps)                      # raises AssertionError unless the point certificate passes
mp.iv.dps = dps
kernel = [list(map(Q, row)) for row in data['kernel']]
r, c = list(map(Q, data['row_marginals'])), list(map(Q, data['column_marginals']))
centers = list(map(Q, data['state_centers'])); period = data['period']; D = len(centers)
radius = Q(data['normalized_state_radius'])
one = mp.iv.mpf(1); dx = mp.iv.mpf([-1, 1]) * tc.point(radius)
_, J, _ = tc.system(kernel, r, c, centers, [one + dx] * D, period)
A = [[J[i][j] + int(i == j) for j in range(D)] for i in range(D)]
up = lambda v: tc.dyadic(v._mpi_[1])
mul = lambda X, Y: [[sum(X[i][k] * Y[k][j] for k in range(D)) for j in range(D)] for i in range(D)]
norm = lambda X: max(up(sum(abs(v) for v in row)) for row in X)
mid = mp.matrix(D, D)
mp.mp.dps = 60
for i in range(D):
    for j in range(D): mid[i, j] = mp.mpf(A[i][j].mid)
eig = mp.eig(mid, left=False, right=False)
out = dict(certificate=path, certificate_sha256=hashlib.sha256(raw).hexdigest(), checker_sha256=hashlib.sha256(open(CHECK, 'rb').read()).hexdigest(),
           shape=data['shape'], period=period, interval_decimal_digits=dps, point_certificate='PASS',
           widest_entry_of_A=mp.nstr(max(mp.mpf(v.delta) for row in A for v in row), 3),
           numerical_multipliers_of_midpoint=[mp.nstr(x, 6) for x in sorted(eig, key=lambda x: -abs(x))],
           numerical_spectral_radius=mp.nstr(max(abs(x) for x in eig), 8))
B = A; similarity = 'identity'
if use_T:
    E, ER = mp.eig(mid)
    cols = []; k = 0; E = list(E)
    while k < D:                                  # real basis: (Re, Im) for complex pairs
        v = ER[:, k]
        if abs(mp.im(E[k])) > mp.mpf(10) ** (-30) * (1 + abs(E[k])):
            cols += [[mp.re(x) for x in v], [mp.im(x) for x in v]]; k += 2
        else:
            cols.append([mp.re(x) for x in v]); k += 1
    T = [[Q(mp.nstr(cols[j][i] / max(abs(x) for x in cols[j]), 25)) for j in range(D)] for i in range(D)]
    aug = [T[i][:] + [Q(int(i == j)) for j in range(D)] for i in range(D)]   # exact rational inverse
    for j in range(D):
        p = next(i for i in range(j, D) if aug[i][j] != 0); aug[j], aug[p] = aug[p], aug[j]
        aug[j] = [x / aug[j][j] for x in aug[j]]
        for i in range(D):
            if i != j and aug[i][j] != 0: aug[i] = [x - aug[i][j] * y for x, y in zip(aug[i], aug[j])]
    Ti = [row[D:] for row in aug]
    Tv = [[tc.point(x) for x in row] for row in T]; Tiv = [[tc.point(x) for x in row] for row in Ti]
    B = mul(mul(Tiv, A), Tv); similarity = 'rounded real eigenbasis of the midpoint, exact rational inverse'
    out['similarity_matrix'] = [[str(x) for x in row] for row in T]
out['similarity'] = similarity
norms = []; P = B; ok = None
for k in range(0, 13):
    nb = norm(P); norms.append(mp.nstr(mp.mpf(nb.numerator) / nb.denominator, 6))
    if nb < 1:
        ok = k; out['certified_power'] = 2 ** k
        out['certified_norm_upper'] = norms[-1]
        out['certified_spectral_radius_upper'] = mp.nstr((mp.mpf(nb.numerator) / nb.denominator) ** (mp.mpf(1) / 2 ** k), 8)
        break
    P = mul(P, P)
out['inf_norm_upper_of_powers_1_2_4_...'] = norms
out['status'] = 'ATTRACTING: PASS' if ok is not None else 'NOT CERTIFIED ATTRACTING'
out['started_utc'] = started; out['stopped_utc'] = datetime.now(timezone.utc).isoformat()
print(json.dumps(out, indent=1))
