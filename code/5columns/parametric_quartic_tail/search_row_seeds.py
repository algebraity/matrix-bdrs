#!/usr/bin/env python3
"""High-precision column generation for positive C4 row-orbit mixtures.

Exact finite-pool primal/dual checks decide each interpolation query.
Numerical minimization only suggests additional positive rational seeds.
An exact interpolation candidate still needs original-algorithm checks.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import random
import sys

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "general"))
from high_precision_lp import solve
from rotating_search import encode, utc


def number(value):
    return mp.mpf(value.numerator) / value.denominator


def setup(t, moving_mass):
    q = [2*t, t, Q(1), t/8, Q(1)]
    d, e = q[1:4] + q[:1] + q[4:], q[2:4] + q[:2] + q[4:]
    z = [a*a/b for a, b in zip(d, e)]
    c = [moving_mass]*4 + [1-4*moving_mass]
    raw = [cj*zj/qj for cj, zj, qj in zip(c, z, q)]
    alpha = sum(raw)
    return q, z, c, alpha, [v/alpha for v in raw]


def response(seed, z):
    rows = [[seed[(j-i) % 4 if j<4 else 4] * z[j] for j in range(5)] for i in range(4)]
    totals = [sum(row) for row in rows]
    return [sum(row[j]/total for row, total in zip(rows, totals))/4 for j in range(5)]


def objective(values, z, y):
    seed = [mp.mpf(1)] + [mp.exp(v) for v in values]
    rows = [[seed[(j-i) % 4 if j<4 else 4] * z[j] for j in range(5)] for i in range(4)]
    posterior = [[v/sum(row) for v in row] for row in rows]
    score = sum(y[j]*row[j] for row in posterior for j in range(5))/4
    gradient = []
    for h in range(1,5):
        derivative = mp.mpf(0)
        for i, row in enumerate(posterior):
            selected = [int(((j-i) % 4 if j<4 else 4) == h) for j in range(5)]
            mean = sum(row[j]*selected[j] for j in range(5))
            derivative += sum(y[j]*row[j]*(selected[j]-mean) for j in range(5))/4
        gradient.append(derivative)
    return score, mp.matrix(gradient)


def minimize(initial, z, y, iterations):
    v = mp.matrix(initial)
    H = mp.eye(4)
    limit = 128*mp.log(2)
    value, gradient = objective(v, z, y)
    for _ in range(iterations):
        direction = -H*gradient
        if mp.fdot(direction, gradient) >= 0:
            H, direction = mp.eye(4), -gradient
        maximum = max(abs(x) for x in direction)
        if not maximum or max(abs(x) for x in gradient) < mp.mpf('1e-90'):
            break
        direction *= min(mp.mpf(1), 2/maximum)
        accepted = False
        step = mp.mpf(1)
        for _ in range(30):
            trial = mp.matrix([max(-limit, min(limit, x+step*d)) for x,d in zip(v,direction)])
            trial_value, trial_gradient = objective(trial, z, y)
            if trial_value < value:
                accepted = True
                break
            step /= 2
        if not accepted:
            break
        delta, change = trial-v, trial_gradient-gradient
        curvature = mp.fdot(delta, change)
        if curvature > mp.mpf('1e-100'):
            rho = 1/curvature
            transform = mp.eye(4)-rho*delta*change.T
            H = transform*H*transform.T+rho*delta*delta.T
        v, value, gradient = trial, trial_value, trial_gradient
    return value, list(v)


def initial_seeds(z, target, rng):
    seeds = [[Q(2)**rng.randrange(41) for _ in range(5)] for _ in range(96)]
    for exponent in (0,4,12,24,40):
        h = Q(2)**exponent
        for moving in ([1,1+h,1+2*h,1+3*h], [1,1+h,2+3*h,2+2*h]):
            for a in (list(map(Q,moving)), list(map(Q,[moving[0],moving[3],moving[2],moving[1]]))):
                den = [sum(a[(j-i)%4]*z[j] for j in range(4)) for i in range(4)]
                for D in (min(den)/2, (min(den)+max(den))/2, 2*max(den)):
                    fixed = target[4]*D/((1-target[4])*z[4])
                    seeds.append(a+[fixed])
    return [[v/seed[0] for v in seed] for seed in seeds]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--thresholds', default='2048,512,128')
    parser.add_argument('--moving-mass', default='1/6')
    parser.add_argument('--rounds', type=int, default=16)
    parser.add_argument('--starts', type=int, default=10)
    parser.add_argument('--minimize-iterations', type=int, default=80)
    parser.add_argument('--dps', type=int, default=120)
    parser.add_argument('--rng-seed', type=int, default=20261116)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    mp.mp.dps = args.dps
    a = Q(args.moving_mass)
    assert 0<a<Q(1,4) and args.dps>=100
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True,exist_ok=True)
    rng = random.Random(args.rng_seed)
    source_hash = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(encode(record))+'\n');out.flush()
            print(json.dumps(encode({k:v for k,v in record.items() if k not in ('solver','seed_values','weights')})),flush=True)
        emit({'event':'start','time_utc':utc(),'columns':5,'period':4,'moving_mass':a,
              'dps':args.dps,'mpmath_version':mp.__version__,'rng_seed':args.rng_seed,
              'evaluator_sha256':source_hash,'arithmetic':'mpmath seed guidance; exact Fraction row responses and primal/dual replay',
              'scope':'Finite interpolation and local seed optimization only; no global UNSAT'})
        for t in map(Q,args.thresholds.split(',')):
            q,z,c,alpha,target = setup(t,a)
            seeds = initial_seeds(z,target,rng)
            emit({'event':'profile_start','time_utc':utc(),'t':t,'q':q,'z':z,'c':c,
                  'alpha':alpha,'target':target,'seed_values':seeds})
            seen = set(map(tuple,seeds))
            zn = list(map(number,z))
            for turn in range(args.rounds):
                columns = [response(seed,z) for seed in seeds]
                assert all(sum(column)==1 for column in columns)
                result = solve(columns,target,args.dps)
                emit({'event':'query','time_utc':utc(),'t':t,'q':q,'c':c,'round':turn,
                      'pool_columns':len(seeds),'equations':5,'solver':result,
                      'interpolation_status':result['status']})
                if result['status']=='sat':
                    support=result['support']
                    emit({'event':'candidate','time_utc':utc(),'shape':[4*len(support),5],
                          'period':4,'q':q,'c':c,'alpha':alpha,
                          'seed_values':[seeds[i] for i in support],'weights':result['weights'],
                          'verification':'Exact positive finite interpolation; original-start/phase and independent checks required'})
                    return
                if result['status']!='unsat':
                    break
                yq=result['separator']; yn=list(map(number,yq)); normalization=max(abs(v) for v in yn)
                yn=[v/normalization for v in yn]
                order=sorted(range(len(seeds)),key=lambda i:sum(yq[j]*columns[i][j] for j in range(5)))
                starts=[[mp.log(number(x)) for x in seeds[i][1:]] for i in order[:args.starts//2]]
                starts += [[mp.mpf(rng.randrange(-40,41))*mp.log(2) for _ in range(4)]
                           for _ in range(args.starts-len(starts))]
                additions=[]
                for initial in starts:
                    _,optimum=minimize(initial,zn,yn,args.minimize_iterations)
                    seed=[Q(1)]+[Q(mp.nstr(mp.exp(v),40)) for v in optimum]
                    if tuple(seed) not in seen and sum(v*w for v,w in zip(yq,response(seed,z)))<0:
                        seen.add(tuple(seed));additions.append(seed)
                emit({'event':'add_rows','time_utc':utc(),'t':t,'round':turn,
                      'exact_violating_positive_seeds':len(additions),'seed_values':additions})
                if not additions:
                    break
                seeds.extend(additions)
        emit({'event':'stop','time_utc':utc(),'scope':'Finite adaptive pools only; no universal exclusion or convergence inference'})


if __name__=='__main__':
    main()
