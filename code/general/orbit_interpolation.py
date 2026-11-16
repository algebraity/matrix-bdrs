#!/usr/bin/env python3
"""Exact row-mass interpolation for unstructured prescribed periodic orbits.

Fixes positive rational orbit directions and row-entry seed pool, then asks
for positive active row masses. p(n-1)+1 equations include normalization.
80-digit simplex only guides: every answer has an exact Fraction check.
No general convergence follows from failure of an interpolation pool.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
from high_precision_lp import solve
from reduce_cycle import ORIGINAL
from rotating_search import encode,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--columns",type=int,default=3)
    ap.add_argument("--period",type=int,default=6)
    ap.add_argument("--trials",type=int,default=100)
    ap.add_argument("--seed-trials",type=int,default=192)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--directions",type=Path)
    ap.add_argument("--seed-spread",type=int)
    args=ap.parse_args()
    n,p=args.columns,args.period
    assert n==3
    rng=random.Random(args.rng_seed)
    supplied=json.loads(args.directions.read_text()) if args.directions else None
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            if obj["event"]!="query":
                print(json.dumps({k:encode(v) for k,v in obj.items() if k!="weights"}),flush=True)
        emit({"event":"start","time_utc":utc(),"columns":n,"period":p,
              "arithmetic":"80dps guide; exact rational primal/dual validation"})
        for trial in range(args.trials):
            if supplied:
                qexp=supplied["exponents"]
                assert len(qexp)==p and all(len(row)==n for row in qexp)
            elif p==6:
                a=[8,13,15,11,0,2] if trial==0 else [max(0,x+rng.choice([-2,-1,0,0,1,2])) for x in [8,13,15,11,0,2]]
                # Project alternate coordinates of a rotating six-state orbit.
                qexp=[[a[(2*j-k)%6] for j in range(n)] for k in range(p)]
            elif trial%2==0:
                a,b=rng.randrange(1,13),rng.randrange(1,13)
                qexp=[[a,0,0],[0,b,-b],[-a,0,0],[0,-b,b]]
                assert p==4
            else:
                qexp=[[rng.randrange(13) for j in range(n)] for k in range(p)]
            qexp=[[x-min(row) for x in row] for row in qexp]
            if any(all(qexp[k]==qexp[(k-h)%p] for k in range(p)) for h in range(1,p)):
                continue
            q=[[Q(2)**e for e in row] for row in qexp]
            c=list(map(Q,supplied["c"])) if supplied else [Q(1,n)]*n
            assert len(c)==n and min(c)>0
            z=[[q[k][j]**2/q[(k-1)%p][j] for j in range(n)] for k in range(p)]
            target=[]
            for k in range(p):
                ratio=[c[j]*z[k][j]/q[(k+1)%p][j] for j in range(n)]
                target.append([x/sum(ratio) for x in ratio])
            seeds=[[0,0,0]]
            for row in ORIGINAL:
                for k in range(6):
                    seeds.append([row[(2*j-k)%6] for j in range(n)])
            for k in range(args.seed_trials):
                spread=args.seed_spread or 4+2*(k%16)
                seeds.append([rng.randrange(spread+1) for j in range(n)])
            seeds=[list(row) for row in dict.fromkeys(tuple(x-min(row) for x in row) for row in seeds)]
            columns=[]
            for seed in seeds:
                row=[Q(2)**x for x in seed]
                response=[Q(1)]
                for k in range(p):
                    den=sum(row[j]*z[k][j] for j in range(n))
                    response.extend(row[j]*z[k][j]/den for j in range(n-1))
                columns.append(response)
            rhs=[Q(1)]+[target[k][j] for k in range(p) for j in range(n-1)]
            result=solve(columns,rhs,dps=80)
            emit({"event":"query","time_utc":utc(),"trial":trial,"q_exponents":qexp,"c":c,
                  "seeds":seeds,"solver":result,
                  "verification":"fixed finite row-pool interpolation only"})
            if result["status"]=="sat":
                emit({"event":"candidate","time_utc":utc(),"columns":n,"period":p,
                      "rows":len(result["support"]),"q_exponents":qexp,"c":c,
                      "seeds":[seeds[i] for i in result["support"]],"weights":result["weights"],
                      "verification":"exact interpolation; original algorithm/interval/Lean pending"})
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
