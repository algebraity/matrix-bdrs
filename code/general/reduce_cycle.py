#!/usr/bin/env python3
"""Exact block-basis exchanges reducing the row count of Ma's six-cycle.

Candidate data only until separate original-iteration, interval, and Lean
verification. All mathematical operations are unbounded rational arithmetic.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
from rotating_search import block_column, encode, setup, utc


ORIGINAL = [[20,0,18,10,16,18], [0,21,24,26,29,16],
            [0,28,3,28,11,28], [0,0,1,21,34,10],
            [3,10,0,20,26,32], [1,4,0,1,2,3]]
QEXP = [8,13,15,11,0,2]


def dot(a, b):
    return sum((x*y for x,y in zip(a,b)), Q(0))


def invert(A):
    n = len(A)
    mat = [[Q(x) for x in row]+[Q(i==j) for j in range(n)]
           for i, row in enumerate(A)]
    for j in range(n):
        pivot = next(i for i in range(j,n) if mat[i][j])
        mat[j], mat[pivot] = mat[pivot], mat[j]
        pivot_value = mat[j][j]
        mat[j] = [x/pivot_value for x in mat[j]]
        for i in range(n):
            if i == j:
                continue
            coeff = mat[i][j]
            if coeff:
                mat[i] = [x-coeff*y for x,y in zip(mat[i],mat[j])]
    return [row[n:] for row in mat]


def basis(seeds, z, p, base=Q(2)):
    cols = [block_column(seed,z,base) for seed in seeds]
    B = [list(row) for row in zip(*cols)]
    C = invert(B)
    w = [dot(row,p) for row in C]
    assert min(w)>0 and sum(w)==1
    assert all(dot(row,w)==pj for row,pj in zip(B,p))
    return C, w


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--range", type=int, default=24)
    ap.add_argument("--trials", type=int, default=20)
    ap.add_argument("--rng-seed", type=int, default=314)
    args = ap.parse_args()
    q = [Q(2)**e for e in QEXP]
    z, alpha, p = setup(q)
    pool = [[0]]+[[0,a] for a in range(1,args.range+1)]+[[a,0] for a in range(1,args.range+1)]
    pool += [[0,a,b] for a in range(args.range+1) for b in range(args.range+1)]
    pool += [[a,0,b] for a in range(1,args.range+1) for b in range(args.range+1)]
    pool += [[a,b,0] for a in range(1,args.range+1) for b in range(1,args.range+1)]
    pool = [list(row) for row in dict.fromkeys(map(tuple,pool))]
    cols = {tuple(seed): block_column(seed,z) for seed in pool}
    rng = random.Random(args.rng_seed)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    best = 36
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            print(json.dumps({k:encode(v) for k,v in obj.items() if k!="weights"}),flush=True)
        emit({"event":"start","time_utc":utc(),"pool_count":len(pool),
              "arithmetic":"unbounded exact rational","q_exponents":QEXP})
        for trial in range(args.trials):
            seeds = [list(row) for row in ORIGINAL]
            C,w = basis(seeds,z,p)
            candidates = list(pool)
            if trial:
                rng.shuffle(candidates)
            exchanges = []
            for attempt in range(6):
                changed = False
                for seed in candidates:
                    if seed in seeds:
                        continue
                    y = [dot(row,cols[tuple(seed)]) for row in C]
                    assert sum(y)==1
                    t,k = min((w[i]/yi,i) for i,yi in enumerate(y) if yi>0)
                    if len(seed)>=len(seeds[k]):
                        continue
                    proposed = [row[:] for row in seeds]
                    proposed[k] = seed
                    # Handle exact ties conservatively; a later general checker can remove zeros.
                    wnew = [wi-t*yi for wi,yi in zip(w,y)]
                    wnew[k] = t
                    if min(wnew)<=0:
                        continue
                    old = seeds[k]
                    seeds=proposed
                    C,w = basis(seeds,z,p)
                    assert w==wnew
                    exchanges.append({"old":old,"new":seed,"removed_index":k})
                    rows=sum(map(len,seeds))
                    emit({"event":"exchange","time_utc":utc(),"trial":trial,
                          "rows":rows,"old_size":len(old),"new_size":len(seed)})
                    changed=True
                    if rows<best:
                        best=rows
                        emit({"event":"candidate","time_utc":utc(),"trial":trial,
                              "rows":rows,"columns":6,"period":6,
                              "q_exponents":QEXP,"seeds":seeds,"weights":w,
                              "exchanges":exchanges,
                              "verification":"positive exact interpolation; independent orbit/Krawczyk/Lean pending"})
                    break
                if not changed:
                    break
        emit({"event":"stop","time_utc":utc(),"best_rows":best})


if __name__=="__main__":
    main()
