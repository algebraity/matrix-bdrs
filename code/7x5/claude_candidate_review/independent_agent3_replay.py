#!/usr/bin/env python3
"""Finite high-precision replay of immutable stored guidance; not a certificate."""
from pathlib import Path
import argparse
import datetime
import hashlib
import json
import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def lse(values):
    maximum = max(values)
    return maximum+mp.log(sum(mp.exp(v-maximum) for v in values))


def text(x):
    return mp.nstr(x, 45)


def original_step(matrix, auxiliary, log_r, log_c):
    m, n = len(log_r), len(log_c)
    ru = [log_r[i]-lse([matrix[i][j]+auxiliary[j] for j in range(n)]) for i in range(m)]
    nv = [log_c[j]-lse([matrix[i][j]+ru[i] for i in range(m)]) for j in range(n)]
    return [[matrix[i][j]+ru[i]+nv[j] for j in range(n)] for i in range(m)], nv


def pair_step(kernel, log_r, log_c, current, previous):
    m, n = len(log_r), len(log_c)
    d = n-1
    cur, prev = current+[mp.mpf(0)], previous+[mp.mpf(0)]
    z = [2*a-b for a, b in zip(cur, prev)]
    den = [lse([kernel[i][j]+z[j] for j in range(n)]) for i in range(m)]
    contributions = [[log_r[i]+kernel[i][j]-den[i] for j in range(n)] for i in range(m)]
    grad = [lse([contributions[i][j] for i in range(m)]) for j in range(n)]
    output = [log_c[j]-grad[j] for j in range(n)]
    nxt = [output[j]-output[-1] for j in range(d)]
    row_p = [[mp.exp(kernel[i][j]+z[j]-den[i]) for j in range(n)] for i in range(m)]
    col_w = [[mp.exp(contributions[i][j]-grad[j]) for j in range(n)] for i in range(m)]
    A = mp.matrix([[sum((col_w[i][j]-col_w[i][-1])*row_p[i][h] for i in range(m))
                    for h in range(d)] for j in range(d)])
    derivative = mp.zeros(2*d)
    for j in range(d):
        for h in range(d):
            derivative[j, h] = 2*A[j, h]
            derivative[j, d+h] = -A[j, h]
        derivative[d+j, j] = 1
    return nxt, current, derivative


def numerical_rank(matrix, tolerance):
    a = matrix.copy()
    rows, cols = a.rows, a.cols
    pivot_row = 0
    pivots = []
    for j in range(cols):
        i = max(range(pivot_row, rows), key=lambda i: abs(a[i, j]), default=0)
        if pivot_row == rows or abs(a[i, j]) <= tolerance:
            continue
        if i != pivot_row:
            for k in range(cols):
                a[i, k], a[pivot_row, k] = a[pivot_row, k], a[i, k]
        pivot = a[pivot_row, j]
        pivots.append(abs(pivot))
        for i in range(pivot_row+1, rows):
            factor = a[i, j]/pivot
            for k in range(j, cols):
                a[i, k] -= factor*a[pivot_row, k]
        pivot_row += 1
    return pivot_row, pivots


def replay(data, digits):
    mp.mp.dps = digits
    X = [[mp.mpf(x) for x in row] for row in data['X']]
    lr = list(map(mp.mpf, data['log_r']))
    lc = list(map(mp.mpf, data['log_c']))
    auxiliary = list(map(mp.mpf, data['log_v']))
    m, n = data['shape']
    assert m == 7 and n == 5 and len(X) == m and all(len(row) == n for row in X)
    assert len(lr) == m and len(lc) == len(auxiliary) == n
    log_r = [x-lse(lr) for x in lr]
    log_c = [x-lse(lc) for x in lc]
    assert abs(sum(mp.exp(x) for x in log_r)-1) < mp.mpf(10)**(-digits+5)
    assert abs(sum(mp.exp(x) for x in log_c)-1) < mp.mpf(10)**(-digits+5)

    # Replay literal original updates with separately normalized probability
    # marginals. Their common normalizations leave projective dynamics intact.
    matrix, aux = [row[:] for row in X], auxiliary[:]
    phases = []
    auxiliaries = []
    errors = []
    for t in range(18):
        matrix, aux = original_step(matrix, aux, log_r, log_c)
        phases.append([row[:] for row in matrix])
        auxiliaries.append([x-aux[-1] for x in aux])
        row_mass = [sum(mp.exp(v) for v in row) for row in matrix]
        errors.append(sum(abs(a-mp.exp(b)) for a, b in zip(row_mass, log_r)))
        for j in range(n):
            assert abs(lse([matrix[i][j] for i in range(m)])-log_c[j]) < mp.mpf(10)**(-digits+6)
    distance = lambda a, b: max(abs(a[i][j]-b[i][j]) for i in range(m) for j in range(n))
    return_errors = [distance(phases[t+6], phases[t]) for t in range(12)]
    separation = min(distance(phases[a], phases[b]) for a in range(6) for b in range(a))
    aux_return = max(abs(auxiliaries[t+6][j]-auxiliaries[t][j]) for t in range(12) for j in range(n))

    # K=exp(stored X), current=1, previous=exp(-stored log_v) is precisely
    # the original-realization convention. Analytic quotient/posterior Jacobian
    # is independently assembled here, with no production map import.
    current = [mp.mpf(0)]*(n-1)
    previous = [-v+auxiliary[-1] for v in auxiliary[:-1]]
    start = current+previous
    monodromy = mp.eye(2*(n-1))
    normalized_phases = []
    for _ in range(6):
        normalized_phases.append(current[:])
        current, previous, jacobian = pair_step(X, log_r, log_c, current, previous)
        monodromy = jacobian*monodromy
    pair_error = max(abs(a-b) for a, b in zip(current+previous, start))
    pair_separation = min(max(abs(a-b) for a, b in zip(normalized_phases[i], normalized_phases[j]))
                          for i in range(6) for j in range(i))
    return_derivative = monodromy-mp.eye(2*(n-1))
    rank, pivots = numerical_rank(return_derivative, mp.mpf(10)**(-digits//2))
    condition = {}
    try:
        inverse = return_derivative**-1
        inverse_norm = max(sum(abs(inverse[i, j]) for j in range(inverse.cols)) for i in range(inverse.rows))
        correction = inverse*mp.matrix([a-b for a, b in zip(current+previous, start)])
        condition = {'inverse_infinity_norm_guidance': text(inverse_norm),
                     'linear_newton_correction_guidance': text(max(abs(v) for v in correction))}
    except (ZeroDivisionError, ValueError) as error:
        condition = {'inverse_guidance_error': repr(error)}
    cross_ratio = max(abs(X[i][j]+X[k][l]-X[i][l]-X[k][j])
                      for i in range(m) for k in range(i) for j in range(n) for l in range(j))
    row_direction_sep = min(max(abs((X[i][j]-X[i][0])-(X[k][j]-X[k][0])) for j in range(n))
                            for i in range(m) for k in range(i))
    return dict(decimal_digits=digits, literal_original_updates=18,
                matrix_log_return_error_max=text(max(return_errors)),
                first_six_matrix_log_phase_separation=text(separation),
                normalized_auxiliary_log_return_error=text(aux_return),
                normalized_pair_log_return_error=text(pair_error),
                normalized_pair_log_phase_separation=text(pair_separation),
                row_marginal_L1_error_max=text(max(errors)),
                min_row_probability_log10=text(min(log_r)/mp.log(10)),
                min_column_probability_log10=text(min(log_c)/mp.log(10)),
                physical_log2_cross_ratio_max=text(cross_ratio/mp.log(2)),
                stored_row_direction_log_separation=text(row_direction_sep),
                return_derivative_numerical_rank=rank,
                numerical_rank_tolerance=text(mp.mpf(10)**(-digits//2)),
                smallest_detected_elimination_pivot=text(min(pivots)) if pivots else None,
                normalized_probability_marginals=True, **condition)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--snapshot', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = utc()
    records = []
    files = sorted(args.snapshot.glob('realcand_7x5_seed*.json'))
    assert len(files) == 6
    for path in files:
        raw = path.read_bytes()
        data = json.loads(raw)
        record = dict(file=path.name, sha256=hashlib.sha256(raw).hexdigest(),
                      replays=[replay(data, digits) for digits in [80, 150]])
        records.append(record)
        print(json.dumps(record), flush=True)
    out = dict(status='HIGH_PRECISION_GUIDANCE_REPLAY_ONLY', started_utc=started,
               stopped_utc=utc(), source='Read-only stored 40-digit log data; no Newton refinement',
               method='Independent mpmath log-sum-exp original updates and posterior analytic pair Jacobian',
               records=records, solver_checks=0, search_launches=0,
               auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
               scope='Numerical reproducibility only. No directed interval existence, literal rational-model identity, formal root or true neutral-eigenvalue claim.')
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k: v for k, v in out.items() if k != 'records'}), flush=True)


if __name__ == '__main__':
    main()
