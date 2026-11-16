#!/usr/bin/env python3
"""Exact rational base continuation of fixed exponent rotating candidates."""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
from reduce_cycle import basis
from rotating_search import encode,setup,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("witness",type=Path)
    ap.add_argument("--denominator",type=int,default=64)
    ap.add_argument("--minimum",type=int,default=65)
    ap.add_argument("--maximum",type=int,default=128)
    ap.add_argument("--output",type=Path,required=True)
    args=ap.parse_args()
    data=json.loads(args.witness.read_text())
    seeds=data["seed_exponents"]
    qexp=data["q_exponents"]
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            if obj.get("event")!="infeasible":
                print(json.dumps({k:encode(v) for k,v in obj.items() if k!="weights"}),flush=True)
        emit({"event":"start","time_utc":utc(),"arithmetic":"exact rational"})
        for numerator in range(args.minimum,args.maximum+1):
            base=Q(numerator,args.denominator)
            z,_,p=setup([base**x for x in qexp])
            try:
                _,w=basis(seeds,z,p,base)
            except (AssertionError,StopIteration,ZeroDivisionError):
                emit({"event":"infeasible","time_utc":utc(),"base":base})
                continue
            emit({"event":"candidate","time_utc":utc(),"rows":sum(map(len,seeds)),
                  "columns":len(qexp),"period":len(qexp),"seeds":seeds,
                  "q_exponents":qexp,"base":base,"weights":w,
                  "verification":"positive rational interpolation only; full certification pending"})
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
