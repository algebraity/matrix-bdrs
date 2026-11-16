#!/usr/bin/env python3
"""Exact univariate coefficient-certificate sweep, fixed cycles only."""
import argparse
from fractions import Fraction as Q
import itertools
import json
from pathlib import Path
import random
import sys
from rotating_search import encode,utc
from two_row_polynomial_separator import find_separator


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--period",type=int,default=4)
    ap.add_argument("--trials",type=int,default=200)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    p=args.period
    patterns=[]
    for tail in itertools.permutations(range(1,p)):
        s=(0,)+tail
        if all(not(s[t]>=s[u] and s[(t-1)%p]<=s[(u-1)%p]) or s[(t+1)%p]>=s[(u+1)%p]
               for t in range(p) for u in range(p)):
            patterns.append(s)
    if p==4:
        patterns=[(0,1,3,2)]
    rng=random.Random(args.rng_seed)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
        emit({"event":"start","time_utc":utc(),"period":p,"trials":args.trials,
              "arithmetic":"exact rational polynomial/LRA and coefficient sign checks"})
        counts={}
        for trial in range(args.trials):
            levels=sorted(rng.sample(range(25),p))
            levels=[x-levels[0] for x in levels]
            pattern=rng.choice(patterns)
            exps=[levels[i] for i in pattern]
            rho=Q(1) if trial%2==0 else Q(2)**rng.randrange(-8,9)
            record=find_separator(z3,[Q(2)**e for e in exps],rho,True)
            record.update({"event":"query","trial":trial,"x_exponents":exps})
            counts[record["status"]]=counts.get(record["status"],0)+1
            emit(record)
        summary={"event":"stop","time_utc":utc(),"period":p,"counts":counts,
                 "scope":"fixed sampled scalar cycles only; no universal two-row convergence inference"}
        emit(summary)
        print(json.dumps(summary),flush=True)


if __name__=="__main__":
    main()
