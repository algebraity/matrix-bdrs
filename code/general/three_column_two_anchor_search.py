#!/usr/bin/env python3
"""Six-cycle search with 3-column symmetry and two independent anchors.

q^(2k)=R^k a, q^(2k+1)=R^k b. Two transitions, normalization, and
circulant three-row blocks reduce interpolation to five linear equations.
Fixed finite pools only; exact rational certificates check every LP answer.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
from high_precision_lp import solve
from reduce_cycle import ORIGINAL
from rotating_search import block_column,encode,rotate,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--trials",type=int,default=200)
    ap.add_argument("--seed-trials",type=int,default=256)
    ap.add_argument("--rng-seed",type=int,default=3611)
    ap.add_argument("--output",type=Path,required=True)
    args=ap.parse_args()
    rng=random.Random(args.rng_seed)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            if obj["event"]!="query":
                print(json.dumps({k:encode(v) for k,v in obj.items() if k!="weights"}),flush=True)
        emit({"event":"start","time_utc":utc(),"period":6,"columns":3,
              "equations":5,"arithmetic":"100digit simplex guidance + exact Fraction primal/dual certificate"})
        for trial in range(args.trials):
            if trial==0:
                ae,be=[8,15,0],[2,13,11]
            elif trial<args.trials//2:
                ae=[e+rng.randrange(-3,4) for e in [8,15,0]]
                be=[e+rng.randrange(-3,4) for e in [2,13,11]]
            else:
                ae=[rng.randrange(19) for _ in range(3)]
                be=[rng.randrange(19) for _ in range(3)]
            ae=[x-min(ae) for x in ae]
            be=[x-min(be) for x in be]
            a,b=[Q(2)**x for x in ae],[Q(2)**x for x in be]
            q=[]
            for k in range(3):
                q.extend([rotate(a,k),rotate(b,k)])
            same=lambda x,y:all(x[j]*y[-1]==y[j]*x[-1] for j in range(3))
            if any(all(same(q[t],q[(t-h)%6]) for t in range(6)) for h in range(1,6)):
                continue
            z0=[x*x/y for x,y in zip(a,rotate(b,2))]
            z1=[x*x/y for x,y in zip(b,a)]
            targets=[]
            for z,nextq in [(z0,b),(z1,rotate(a,1))]:
                ratios=[x/y for x,y in zip(z,nextq)]
                targets.append([x/sum(ratios) for x in ratios])
            seeds=[[0,0,0]]
            for row in ORIGINAL:
                seeds.extend([[row[(2*j-h)%6] for j in range(3)] for h in range(6)])
            for k in range(args.seed_trials):
                spread=6+2*(k%18)
                seeds.append([rng.randrange(spread+1) for j in range(3)])
            seeds=[list(row) for row in dict.fromkeys(tuple(x-min(row) for x in row) for row in seeds)]
            cols=[]
            for seed in seeds:
                b0,b1=block_column(seed,z0),block_column(seed,z1)
                cols.append([Q(1),b0[0],b0[1],b1[0],b1[1]])
            rhs=[Q(1),targets[0][0],targets[0][1],targets[1][0],targets[1][1]]
            result=solve(cols,rhs,100)
            emit({"event":"query","time_utc":utc(),"trial":trial,"a_exponents":ae,"b_exponents":be,
                  "seeds":seeds,"solver":result,
                  "scope":"two-anchor, fixed finite circulant-block pool only"})
            if result["status"]=="sat":
                emit({"event":"candidate","time_utc":utc(),"period":6,"columns":3,
                      "rows":3*len(result["support"]),"a_exponents":ae,"b_exponents":be,
                      "seeds":[seeds[i] for i in result["support"]],"weights":result["weights"],
                      "verification":"positive rational two-transition interpolation; original orbit/interval/Lean pending"})
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
