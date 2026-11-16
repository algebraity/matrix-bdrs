#!/usr/bin/env python3
"""Exact-rational base continuation with flexible rotating seed pools.

Changes the common rational base in both matrix and orbit exponent tables.
80-digit LP is guidance; every candidate/nonexistence-in-pool is checked
over exact rationals. Full original orbit/interval/Lean checks are separate.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
from high_precision_lp import solve
from reduce_cycle import ORIGINAL,QEXP
from optimize_cycle import diameter_exponent
from rotating_search import block_column,encode,setup,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--denominator",type=int,default=40)
    ap.add_argument("--minimum-numerator",type=int,default=45)
    ap.add_argument("--maximum-numerator",type=int,default=80)
    ap.add_argument("--rng-seed",type=int,default=701)
    ap.add_argument("--output",type=Path,required=True)
    args=ap.parse_args()
    rng=random.Random(args.rng_seed)
    seeds=[[0]]+[[0,e] for e in range(1,19)]+[[e,0] for e in range(1,19)]
    seeds+=[[0,a,b] for a in range(0,19,3) for b in range(0,19,3)]
    seeds+=[row[:] for row in ORIGINAL]
    for row in ORIGINAL:
        for j in range(6):
            for delta in [-4,-2,-1,1,2,4]:
                new=row[:]
                new[j]+=delta
                seeds.append([x-min(new) for x in new])
    for k in range(256):
        row=[rng.randrange(36) for _ in range(6)]
        seeds.append([x-min(row) for x in row])
    seeds=[list(row) for row in dict.fromkeys(map(tuple,seeds))]
    args.output.parent.mkdir(parents=True,exist_ok=True)
    best=Q(2)**68
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            if obj["event"]!="query":
                print(json.dumps({k:encode(v) for k,v in obj.items() if k!="weights"}),flush=True)
        emit({"event":"start","time_utc":utc(),"seed_count":len(seeds),
              "q_exponents":QEXP,"arithmetic":"80digit guide; exact rational basis verification"})
        for numerator in range(args.maximum_numerator,args.minimum_numerator-1,-1):
            base=Q(numerator,args.denominator)
            assert base>1
            q=[base**e for e in QEXP]
            z,alpha,p=setup(q)
            columns=[block_column(row,z,base) for row in seeds]
            result=solve(columns,p,80)
            emit({"event":"query","time_utc":utc(),"base":base,"q_exponents":QEXP,
                  "seeds":seeds,"solver":result,
                  "verification":"fixed finite seed pool only"})
            if result["status"]=="sat":
                active=[seeds[i] for i in result["support"]]
                exponent=diameter_exponent(active,6)
                crossratio=base**exponent
                if crossratio<best:
                    best=crossratio
                    emit({"event":"candidate","time_utc":utc(),"base":base,"seeds":active,
                          "q_exponents":QEXP,"weights":result["weights"],
                          "rows":sum(map(len,active)),"columns":6,"period":6,
                          "crossratio_exponent":exponent,"crossratio":crossratio,
                          "verification":"positive rational interpolation; original orbit/Krawczyk/Lean pending"})
        emit({"event":"stop","time_utc":utc(),"best_crossratio":best})


if __name__=="__main__":
    main()
