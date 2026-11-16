#!/usr/bin/env python3
"""Independent integer-minor/raw-quotient replay including the nine-by-five packet.

No production evaluator, mechanism checker or packet exporter is imported.
Determinants use integer row clearing and cycle-count parity; posterior
columns use the direct raw quotient rather than weighted row posteriors.
"""
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction as F
from itertools import permutations
from math import factorial, lcm, prod
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.set_int_max_str_digits(0)
CASES = {
    '9x5': (
        'db5a67ec6d2b0652eeed3d8803ec28677592170bb1de4015ce9e7ed036c30862',
        '7d038481087040956d233660b7d8aaf73c8eded93273f0df80d40b9789af318d'),
    '7x6': (
        '9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8',
        '6f9016ad3a05f0853de1482c6934963cf55015ae44764b64ef93be9df922ce18'),
    '12x5': (
        '00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e',
        '77fc3ca82a0bb3a843343974c207c696621595bfe76be04a8859bdda2943f8da'),
}


def cycle_sign(sigma):
    seen = set()
    cycles = 0
    for i in range(len(sigma)):
        if i in seen:
            continue
        cycles += 1
        while i not in seen:
            seen.add(i)
            i = sigma[i]
    return (-1) ** (len(sigma) - cycles)


def integer_minor(q, phases, radius):
    n = len(phases)
    scales = [lcm(*(q[t][j].denominator for t in phases)) for j in range(n)]
    matrix = [[int(q[t][j] * scales[j]) for t in phases] for j in range(n)]
    positive = negative = 0
    for sigma in permutations(range(n)):
        term = prod(matrix[j][sigma[j]] for j in range(n))
        if cycle_sign(sigma) > 0:
            positive += term
        else:
            negative += term
    denominator = prod(scales)
    a, b = radius.numerator, radius.denominator
    power = n - 1
    lo = F(positive * (b-a)**power-negative * (b+a)**power,
           denominator * b**power)
    hi = F(positive * (b+a)**power-negative * (b-a)**power,
           denominator * b**power)
    return F(positive, denominator), F(negative, denominator), lo, hi


def products_separated(left, right, q, radius, relation, cancel=False):
    """Cross-multiply positive integers, optionally cancel common factors."""
    if cancel:
        lc, rc = Counter(left), Counter(right)
        common = lc & rc
        left, right = list((lc-common).elements()), list((rc-common).elements())
    cl = prod((q[t][j] for t, j in left), start=F(1))
    cr = prod((q[t][j] for t, j in right), start=F(1))
    kl = sum(j != len(q[0])-1 for _, j in left)
    kr = sum(j != len(q[0])-1 for _, j in right)
    a, b = radius.numerator, radius.denominator
    if relation == 'left<right':
        return (cl.numerator*cr.denominator*(b+a)**kl*b**kr <
                cr.numerator*cl.denominator*(b-a)**kr*b**kl)
    assert relation == 'right<left'
    return (cr.numerator*cl.denominator*(b+a)**kr*b**kl <
            cl.numerator*cr.denominator*(b-a)**kl*b**kr)


def outward(low, high):
    return (low.numerator*1024//low.denominator,
            (high.numerator*1024+high.denominator-1)//high.denominator)


def top_check(values, item, tau):
    k = item['index']
    assert 0 <= k < len(values)
    low, high = values[k]/tau, min(F(1), values[k]*tau)
    assert all(low > v*tau for i, v in enumerate(values) if i != k)
    assert item['strict_on_whole_cube'] is True
    assert outward(low, high) == (item['lower_1024'], item['upper_1024'])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('case', choices=CASES)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    base = Path('results')/args.case
    source_path = base/'compact_state_six_cycle/shooting_packet.json'
    certificate_path = base/'phase_advance_structure/certificate.json'
    source_sha = hashlib.sha256(source_path.read_bytes()).hexdigest()
    cert_sha = hashlib.sha256(certificate_path.read_bytes()).hexdigest()
    assert (source_sha, cert_sha) == CASES[args.case]
    data = json.loads(source_path.read_text())
    cert = json.loads(certificate_path.read_text())
    m, n = data['shape']; p = data['period']
    q = [[F(x) for x in row] for row in data['phase_centers']]
    K = [[F(x) for x in row] for row in data['kernel']]
    r = list(map(F, data['row_marginals']))
    c = list(map(F, data['column_marginals']))
    radius = F(data['normalized_shooting_radius'])
    assert len(q) == p and all(len(row) == n and row[-1] == 1 for row in q)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    assert all(len(row) == n and min(row) > 0 for row in K)
    tau = F((radius.denominator+radius.numerator)**3,
            (radius.denominator-radius.numerator)**3)
    assert F(cert['posterior_relative_factor']) == tau

    dets = {}
    for item in cert['current_phase_minors']:
        phases = item['phases']
        positive, negative, lo, hi = integer_minor(q, phases, radius)
        assert (positive, negative, lo, hi) == tuple(F(item[k]) for k in
            ('positive_sum', 'negative_sum', 'lower', 'upper'))
        assert lo > 0 and item['sign'] == 1
        dets[tuple(phases)] = positive-negative
    assert len(dets) == (1 if args.case == '7x6' else 6)
    assert cert['current_phase_rank_full'] is True

    witnesses = cert['weighted_permutation_witnesses']
    assert {tuple(w['permutation']) for w in witnesses} == set(permutations(range(n)))
    for w in witnesses:
        sigma, t, j = w['permutation'], w['phase'], w['column']
        assert t == 1 and 0 <= j < n-1
        left = [((t+1) % p, j), (t, sigma[-1]), (0, sigma[j])]
        right = [(1, j), (0, sigma[-1]), (t, sigma[j])]
        assert products_separated(left, right, q, radius, w['relation'])
        assert products_separated(left, right, q, radius, w['relation'], cancel=True)
    assert len(witnesses) == factorial(n) == cert['weighted_permutations_excluded']
    assert not cert['weighted_permutations_surviving']
    assert cert['nonnegative_fixed_advance_excluded'] is True

    all_W = []
    top_counts = [0]*m
    strict_maxima = 0
    for t in range(p):
        z = [q[t][j]*q[t][j]/q[(t-1) % p][j] for j in range(n)]
        den = [sum(K[i][j]*z[j] for j in range(n)) for i in range(m)]
        grad = [sum(r[i]*K[i][j]/den[i] for i in range(m)) for j in range(n)]
        P = [[K[i][j]*z[j]/den[i] for j in range(n)] for i in range(m)]
        W = [[r[i]*K[i][j]/(den[i]*grad[j]) for j in range(n)] for i in range(m)]
        assert P == [[F(x) for x in row] for row in data['row_posteriors'][t]]
        assert W == [[F(x) for x in row] for row in data['column_posteriors'][t]]
        assert all(min(row) > 0 and sum(row) == 1 for row in P)
        assert all(sum(W[i][j] for i in range(m)) == 1 for j in range(n))
        d = cert['dominance'][t]
        assert d['phase'] == t
        for row, item in zip(P, d['row_probability_top_column'], strict=True):
            top_check(row, item, tau); strict_maxima += 1
        for j, item in enumerate(d['column_posterior_top_row']):
            top_check([W[i][j] for i in range(m)], item, tau)
            top_counts[item['index']] += 1; strict_maxima += 1
        all_W.append(W)

    for i, item in enumerate(cert['row_summaries']):
        assert item['row'] == i
        exponent = item['mass_floor_log2']
        assert F(2)**exponent <= r[i] < F(2)**(exponent+1)
        value = max(all_W[t][i][j] for t in range(p) for j in range(n))
        t, j = item['max_center_posterior_cell']
        assert all_W[t][i][j] == value
        low, high = value/tau, min(F(1), value*tau)
        assert outward(low, high) == (item['some_posterior_lower_1024'],
                                      item['every_posterior_upper_1024'])
        assert (low > F(1023, 1024)) == item['some_posterior_strictly_above_1023_over_1024']
        assert top_counts[i] == item['winning_cells']
        assert F(item['next_matrix_row_mass_lower']) == c[j]*F(outward(low, high)[0], 1024)

    extra = {}
    if args.case == '7x6':
        for t, i, j, e in [(1, 0, 5, -51), (3, 2, 1, -49), (5, 4, 3, -54)]:
            assert F(2)**e <= r[i] < F(2)**(e+1)
            assert all_W[t][i][j]/tau > F(1023, 1024)
            assert c[j]*all_W[t][i][j]/tau-r[i] > F(1, 7)
            assert top_counts[i] == 1
        assert all(max(all_W[t][i][j] for t in range(p) for j in range(n))/tau >
                   F(1023, 1024) for i in range(m))
        extra['updated_rows_with_error_gt_one_seventh'] = [[2, 0], [4, 2], [6, 4]]
    else:
        coefficients = [(-1)**t*dets[tuple(s for s in range(p) if s != t)] for t in range(p)]
        assert all(sum(coefficients[t]*q[t][j] for t in range(p)) == 0 for j in range(n))
        alpha = [-coefficients[(t+1) % p]/coefficients[t] for t in range(p)]
        assert min(alpha) > 0 and prod(alpha) == 1
        assert cert['signed_advance_observation']['strictly_alternating'] is True
        if args.case == '12x5':
            assert max(all_W[t][1][j]*tau for t in range(p) for j in range(n)) <= F(62, 1024) < F(1, 16)
            assert top_counts[1] == 0
        else:
            assert args.case == '9x5'
            for t, i, j, e in [(0, 0, 4, -29), (2, 1, 0, -48),
                                (4, 2, 2, -32), (5, 3, 3, -27)]:
                assert r[i] < F(2)**e
                assert all_W[t][i][j]/tau > F(1023, 1024)
                assert c[j]*all_W[t][i][j]/tau-r[i] > F(1, 6)
            assert all(max(all_W[t][i][j] for t in range(p) for j in range(n))/tau >
                       F(1023, 1024) for i in range(m))
            deletion_path = base/'phase_advance_structure/deletion_certificate.json'
            deletion = json.loads(deletion_path.read_text())
            assert hashlib.sha256(deletion_path.read_bytes()).hexdigest() == 'd29635bfc3019d49b9a2977e1c30c6a4ea9e264dd0aaf6587f9bbe8b72263895'
            pairs = deletion['witnesses']
            assert {item['deleted_row'] for item in pairs} == set(range(m))
            checks = 0
            for item in pairs:
                i, t = item['deleted_row'], item['phase_input']
                j, ell, other = item['high_column'], item['low_column'], item['competitor_row_in_low_column']
                assert i != other and j != ell
                # Use exact integer cross products after canceling the common
                # relative-factor denominator; no Fraction interval helpers.
                def above_threshold(x):
                    return x.numerator*tau.denominator*1024 > 1023*x.denominator*tau.numerator
                assert above_threshold(all_W[t][i][j])
                assert above_threshold(all_W[t][other][ell])
                high = all_W[t][i][j]/tau
                low_upper = 1-all_W[t][other][ell]/tau
                assert 0 < high < 1 and 0 < low_upper < F(1, 1024)
                assert 1-low_upper > 1023*(1-high)
                # Directly delete the row and recompute the unnormalized raw
                # gradient; this is separate from the posterior quotient formula.
                z = [q[t][h]**2/q[(t-1) % p][h] for h in range(n)]
                den = [sum(K[v][h]*z[h] for h in range(n)) for v in range(m)]
                grad = [sum(r[v]*K[v][h]/den[v] for v in range(m)) for h in range(n)]
                deleted_grad = [sum(r[v]/(1-r[i])*K[v][h]/den[v]
                                    for v in range(m) if v != i) for h in range(n)]
                ratio = [grad[h]/deleted_grad[h] for h in range(n)]
                for h in range(n):
                    assert ratio[h] == (1-r[i])/(1-all_W[t][i][h])
                    checks += 1
                assert max(ratio)/min(ratio) > 1023
            extra['deleted_rows_with_strict_frozen_input_distance'] = len(pairs)
            extra['direct_deleted_gradient_identities'] = checks
        extra['positive_signed_advance_gauges_product'] = str(prod(alpha))

    result = {'status': 'PASS', 'started_utc': started,
        'stopped_utc': datetime.now(timezone.utc).isoformat(), 'shape': [m, n],
        'source_sha256': source_sha, 'certificate_sha256': cert_sha,
        'checker_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'integer_row_cleared_minors': len(dets), 'integer_determinant_terms': len(dets)*factorial(n),
        'cross_multiplied_permutation_exclusions': len(witnesses),
        'canceled_common_factor_exclusions': len(witnesses),
        'raw_quotient_probabilities_matched': 2*p*m*n, 'strict_maxima_matched': strict_maxima,
        'row_summaries_matched': m, **extra,
        'method': 'Integer row clearing/cycle parity; direct raw column quotient; integer cross products and common-factor cancellation; no production imports',
        'scope': 'Conditional whole-cube arithmetic and mechanism/application audit; source roots and new specialized Lean closure separately tracked'}
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
