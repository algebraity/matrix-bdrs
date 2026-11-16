#!/usr/bin/env python3
"""Exact whole-cube phase rank, monomial exclusion and p/w dominance.

No production evaluator, interval root checker or Lean generator is imported.
The existence of an actual root in the declared phase cube is a separate premise.
"""
from pathlib import Path
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import prod, factorial
from datetime import datetime, timezone
import argparse, hashlib, json, sys

sys.set_int_max_str_digits(0)
ap = argparse.ArgumentParser()
ap.add_argument('folder', type=Path)
ap.add_argument('--out', type=Path, required=True)
ap.add_argument('--shooting-sha', required=True)
args = ap.parse_args()
start = datetime.now(timezone.utc).isoformat()
data_path = args.folder / 'shooting_packet.json'
assert hashlib.sha256(data_path.read_bytes()).hexdigest() == args.shooting_sha
data = json.loads(data_path.read_text())
m, n = data['shape']; p = data['period']
K = [list(map(Q, row)) for row in data['kernel']]
r = list(map(Q, data['row_marginals']))
c = list(map(Q, data['column_marginals']))
assert min(r)>0 and sum(r)==1 and min(c)>0 and sum(c)==1
assert len(K)==m and all(len(row)==n and min(row)>0 for row in K)
q = [list(map(Q, row)) for row in data['phase_centers']]
rho = Q(data['normalized_shooting_radius'])
assert 0 < rho < Q(1,100)
assert len(q) == p and all(len(row)==n and min(row)>0 and row[-1] == 1 for row in q)
tau = ((1 + rho) / (1 - rho)) ** 3

def sign(perm):
    return (-1) ** sum(perm[i] > perm[j] for i in range(len(perm)) for j in range(i+1, len(perm)))

def determinant_box(phases):
    positive = negative = Q(0)
    for perm in permutations(range(n)):
        term = prod(q[t][j] for t, j in zip(phases, perm))
        if sign(perm) == 1: positive += term
        else: negative += term
    lo = positive * (1-rho)**(n-1) - negative * (1+rho)**(n-1)
    hi = positive * (1+rho)**(n-1) - negative * (1-rho)**(n-1)
    return {'phases':list(phases), 'positive_sum':str(positive), 'negative_sum':str(negative),
            'lower':str(lo), 'upper':str(hi), 'sign': 1 if lo > 0 else (-1 if hi < 0 else 0)}

minors = [determinant_box(t) for t in combinations(range(p), n)] if p >= n else []
full_rank = any(x['sign'] for x in minors)

def product_box(indices):
    center = prod(q[t][j] for t, j in indices)
    count = sum(j != n-1 for _, j in indices)
    return center*(1-rho)**count, center*(1+rho)**count

exclusions, surviving = [], []
for perm in permutations(range(n)):
    witness = None
    for t in range(1,p):
        for j in range(n-1):
            left = product_box([((t+1)%p,j),(t,perm[-1]),(0,perm[j])])
            right = product_box([(1,j),(0,perm[-1]),(t,perm[j])])
            if left[1] < right[0] or right[1] < left[0]:
                witness={'permutation':list(perm),'phase':t,'column':j,
                         'relation':'left<right' if left[1] < right[0] else 'right<left'}
                break
        if witness: break
    if witness: exclusions.append(witness)
    else: surviving.append(list(perm))

dominance=[]
for t in range(p):
    z=[q[t][j]**2/q[(t-1)%p][j] for j in range(n)]
    den=[sum(K[i][j]*z[j] for j in range(n)) for i in range(m)]
    P=[[K[i][j]*z[j]/den[i] for j in range(n)] for i in range(m)]
    H=[sum(r[i]*P[i][j] for i in range(m)) for j in range(n)]
    W=[[r[i]*P[i][j]/H[j] for j in range(n)] for i in range(m)]
    assert P == [list(map(Q,row)) for row in data['row_posteriors'][t]]
    assert W == [list(map(Q,row)) for row in data['column_posteriors'][t]]
    assert all(min(row)>0 and sum(row)==1 for row in P)
    assert all(min(W[i][j] for i in range(m))>0 and
               sum(W[i][j] for i in range(m))==1 for j in range(n))
    def maximum(values):
        k=max(range(len(values)),key=values.__getitem__)
        low,high=values[k]/tau,min(Q(1),values[k]*tau)
        strict=all(low>v*tau for h,v in enumerate(values) if h!=k)
        return {'index':k,'strict_on_whole_cube':strict,
                'lower_1024':(1024*low).numerator//(1024*low).denominator,
                'upper_1024':-((-1024*high).numerator//(-1024*high).denominator)}
    dominance.append({'phase':t,'row_probability_top_column':[maximum(row) for row in P],
                      'column_posterior_top_row':[maximum([W[i][j] for i in range(m)]) for j in range(n)]})

assert full_rank and not surviving
assert len(exclusions)==factorial(n)
assert all(v['strict_on_whole_cube'] for a in dominance for key in ('row_probability_top_column','column_posterior_top_row') for v in a[key])

row_summaries=[]
for i in range(m):
    entries=[(Q(data['column_posteriors'][t][i][j]),t,j) for t in range(p) for j in range(n)]
    value,t,j=max(entries)
    low,high=value/tau,min(Q(1),value*tau)
    e=0
    while r[i]<Q(2)**e: e-=1
    assert Q(2)**e<=r[i]<Q(2)**(e+1)
    lower=(1024*low).numerator//(1024*low).denominator
    upper=-((-1024*high).numerator//(-1024*high).denominator)
    row_summaries.append({'row':i,'mass_floor_log2':e,'max_center_posterior_cell':[t,j],
       'some_posterior_lower_1024':lower,'every_posterior_upper_1024':upper,
       'some_posterior_strictly_above_1023_over_1024':low>Q(1023,1024),
       'next_matrix_row_mass_lower':str(c[j]*Q(lower,1024)),
       'winning_cells':sum(v['index']==i for a in dominance for v in a['column_posterior_top_row'])})

circuit=None
if p==n+1 and all(x['sign'] for x in minors):
    by_omission={next(t for t in range(p) if t not in x['phases']):x['sign'] for x in minors}
    signs=[(-1)**t*by_omission[t] for t in range(p)]
    alternating=all(signs[(t+1)%p]==-signs[t] for t in range(p))
    circuit={'coefficient_signs':signs,'strictly_alternating':alternating,
             'all_positive_gauge_signed_advances_excluded':not alternating}

result={'status':'PASS','shape':[m,n],'period':p,'started_utc':start,
        'stopped_utc':datetime.now(timezone.utc).isoformat(),
        'shooting_sha256':hashlib.sha256(data_path.read_bytes()).hexdigest(),
        'normalized_shooting_radius':str(rho),'posterior_relative_factor':str(tau),
        'current_phase_rank_full':full_rank,'current_phase_minors':minors,
        'weighted_permutations_excluded':len(exclusions),'weighted_permutations_surviving':surviving,
        'weighted_permutation_witnesses':exclusions,
        'nonnegative_fixed_advance_excluded':full_rank and not surviving,
        'signed_advance_observation': ('exists for every phase basis via cyclic basis shift' if p==n and full_rank else circuit),
        'dominance':dominance,'row_summaries':row_summaries,
        'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'arithmetic':'Exact unbounded integers and Fractions; complete finite permutation/determinant enumeration',
        'solver':None,'solver_variables':0,'solver_assertions':0,
        'scope':'Whole phase-cube rank, weighted-monomial exclusion and strict p/w dominance; root existence and full analytic/Lean association separate'}
args.out.parent.mkdir(parents=True,exist_ok=True)
args.out.write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({k:result[k] for k in ('shape','period','current_phase_rank_full','weighted_permutations_excluded','weighted_permutations_surviving','nonnegative_fixed_advance_excluded','signed_advance_observation')}))
for d in dominance:
    print(json.dumps({'phase':d['phase'],'P_top':[v['index'] for v in d['row_probability_top_column']],
                      'P_lower1024':[v['lower_1024'] for v in d['row_probability_top_column']],
                      'W_top':[v['index'] for v in d['column_posterior_top_row']],
                      'W_lower1024':[v['lower_1024'] for v in d['column_posterior_top_row']]}))
