#!/usr/bin/env python3
"""Exact integer-neighbor optimization of an already feasible rotating cycle.

Only exact rational solves decide feasibility. Output stays in .work until
separate certification. The cross-ratio objective is an exact power of two.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
from reduce_cycle import basis
from rotating_search import encode, setup, utc


def diameter_exponent(seeds,n):
    rows=[[seed[(j-i)%len(seed)] for j in range(n)]
          for seed in seeds for i in range(len(seed))]
    return max(max(row[j]-row[k] for row in rows)-min(row[j]-row[k] for row in rows)
               for j in range(n) for k in range(n))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("witness",type=Path)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--steps",type=int,default=5000)
    args=ap.parse_args()
    data=json.loads(args.witness.read_text())
    seeds=data["seed_exponents"]
    qexp=data["q_exponents"]
    n=len(qexp)
    rng=random.Random(args.rng_seed)
    rows=sum(map(len,seeds))
    _,_,p=setup([Q(2)**x for x in qexp])
    z,_,_=setup([Q(2)**x for x in qexp])
    _,w=basis(seeds,z,p)
    best=diameter_exponent(seeds,n)
    score=(best,sum(sum(x) for x in seeds)+sum(qexp))
    accepted=0
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            print(json.dumps({k:encode(v) for k,v in obj.items() if k not in ("weights",)}),flush=True)
        emit({"event":"start","time_utc":utc(),"rows":rows,"columns":n,
              "crossratio_exponent":best,"arithmetic":"exact rational"})
        for step in range(args.steps):
            newseeds=[x[:] for x in seeds]
            newq=qexp[:]
            target=rng.randrange(sum(map(len,seeds))+n)
            delta=rng.choice([-2,-1,-1,1])
            if target<sum(map(len,seeds)):
                for row in newseeds:
                    if target<len(row):
                        row[target]+=delta
                        lo=min(row)
                        row[:]=[x-lo for x in row]
                        break
                    target-=len(row)
            else:
                newq[target-sum(map(len,seeds))]+=delta
                newq=[x-min(newq) for x in newq]
                if len(set(newq))<n:
                    continue
            newdiam=diameter_exponent(newseeds,n)
            newscore=(newdiam,sum(sum(x) for x in newseeds)+sum(newq))
            # Equal objective moves permit rationally verified exploration.
            if newdiam>score[0] or (newscore>score and rng.randrange(20)):
                continue
            try:
                z,_,p=setup([Q(2)**x for x in newq])
                _,w=basis(newseeds,z,p)
            except (AssertionError,StopIteration,ZeroDivisionError):
                continue
            seeds,qexp,score=newseeds,newq,newscore
            accepted+=1
            if newdiam<best:
                best=newdiam
                emit({"event":"candidate","time_utc":utc(),"step":step,
                      "rows":rows,"columns":n,"period":n,"seeds":seeds,
                      "q_exponents":qexp,"weights":w,"crossratio_exponent":best,
                      "verification":"positive rational interpolation; separate certification pending"})
        emit({"event":"stop","time_utc":utc(),"best_exponent":best,"accepted":accepted})


if __name__=="__main__":
    main()
