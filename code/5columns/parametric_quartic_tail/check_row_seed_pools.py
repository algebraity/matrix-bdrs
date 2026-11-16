#!/usr/bin/env python3
"""Independent exact replay of the complete recorded adaptive seed pools."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def response(seed, z):
    # Explicit four physical rows, with a fixed fifth coordinate.
    physical = [seed, [seed[3],seed[0],seed[1],seed[2],seed[4]],
                [seed[2],seed[3],seed[0],seed[1],seed[4]],
                [seed[1],seed[2],seed[3],seed[0],seed[4]]]
    scaled = [[a*b for a,b in zip(row,z)] for row in physical]
    return [sum(row[j]/sum(row) for row in scaled)/4 for j in range(5)]


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def query_fingerprint(record):
    solver = {k:v for k,v in record["solver"].items() if k not in ("started","stopped")}
    return [record["t"],record["round"],record["pool_columns"],record["interpolation_status"],solver]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trace",type=Path)
    parser.add_argument("--compare-old",type=Path)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    sys.set_int_max_str_digits(0)
    started=utc();raw=args.trace.read_bytes();records=[json.loads(line) for line in raw.splitlines()]
    assert records[0]["event"]=="start" and records[-1]["event"]=="stop"
    a=Q(records[0]["moving_mass"]);assert 0<a<Q(1,4)
    profiles=[];queries=[];row_checks=0;negative_checks=0;candidates=0
    for record in records[1:]:
        event=record["event"]
        if event=="profile_start":
            t=Q(record["t"]);assert t>0
            q=[2*t,t,Q(1),t/8,Q(1)];d=[q[1],q[2],q[3],q[0],q[4]];e=[q[2],q[3],q[0],q[1],q[4]]
            z=[x*x/y for x,y in zip(d,e)];c=[a]*4+[1-4*a]
            target=[cj*zj/qj for cj,zj,qj in zip(c,z,q)];alpha=sum(target);target=[v/alpha for v in target]
            for key,expected in (("q",q),("z",z),("c",c),("target",target)):
                assert list(map(Q,record[key]))==expected
            assert Q(record["alpha"])==alpha
            seeds=[list(map(Q,seed)) for seed in record["seed_values"]]
            assert all(len(seed)==5 and seed[0]==1 and min(seed)>0 for seed in seeds)
            columns=[response(seed,z) for seed in seeds];separator=None
            profiles.append({"t":str(t),"queries":0,"initial_pool":len(seeds),"final_pool":len(seeds)})
        elif event=="query":
            assert Q(record["t"])==t and record["pool_columns"]==len(seeds)
            result=record["solver"];assert result["status"]==record["interpolation_status"]
            assert result["variables"]==len(seeds) and result["assertions"]==len(seeds)+5
            if result["status"]=="unsat":
                separator=list(map(Q,result["separator"]));assert len(separator)==5
                values=[dot(separator,col) for col in columns]
                assert min(values)>=0 and dot(separator,target)==-1
                assert Q(result["separator_target"])==-1
                row_checks+=len(columns)
            elif result["status"]=="sat":
                support=result["support"];weights=list(map(Q,result["weights"]))
                assert len(support)==len(weights) and min(weights)>0 and sum(weights)==1
                assert all(sum(w*columns[i][j] for i,w in zip(support,weights))==target[j] for j in range(5))
                candidates+=1
            else:
                assert result["status"]=="unknown"
            profiles[-1]["queries"]+=1;profiles[-1]["final_pool"]=len(seeds);queries.append(record)
        elif event=="add_rows":
            assert separator is not None and Q(record["t"])==t
            additions=[list(map(Q,seed)) for seed in record["seed_values"]]
            assert len(additions)==record["exact_violating_positive_seeds"]
            for seed in additions:
                assert len(seed)==5 and seed[0]==1 and min(seed)>0
                col=response(seed,z);assert dot(separator,col)<0
                seeds.append(seed);columns.append(col);negative_checks+=1
        elif event=="stop":
            pass
        else:
            raise AssertionError("Unsupported trace event: "+event)
    old_hash=None
    if args.compare_old:
        old_raw=args.compare_old.read_bytes();old=[json.loads(line) for line in old_raw.splitlines()]
        old_queries=[r for r in old if r["event"]=="query"]
        assert [query_fingerprint(q) for q in queries]==[query_fingerprint(q) for q in old_queries]
        old_hash=hashlib.sha256(old_raw).hexdigest()
    result={"status":"PASS","started_utc":started,"stopped_utc":utc(),"columns":5,"period":4,
            "moving_mass":str(a),"profiles":profiles,"queries":len(queries),
            "finite_dual_row_inequalities_checked":row_checks,"exact_negative_new_rows_checked":negative_checks,
            "interpolation_candidates":candidates,"arithmetic":"Unbounded exact Fraction; no solver or numerical imports",
            "trace_sha256":hashlib.sha256(raw).hexdigest(),"checker_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            "old_trace_matched_sha256":old_hash,"search_started_utc":records[0]["time_utc"],"search_stopped_utc":records[-1]["time_utc"],
            "scope":"Complete recorded finite-pool replay only; no exclusion of unrecorded seeds or convergence theorem"}
    if args.output:args.output.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result),flush=True)


if __name__=="__main__":main()
