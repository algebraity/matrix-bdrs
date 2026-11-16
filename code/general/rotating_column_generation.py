#!/usr/bin/env python3
"""High-precision seed column generation with exact rotating LP checks.

All final seed entries and LP certificates are rational. Numerical descent
only proposes new rows; neither numerical minima nor failed search imply
global infeasibility. Raw output belongs in .work.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import random
import sys
from mpmath import mp
from high_precision_lp import solve
from rotating_search import encode,setup,utc
from permutation_polynomial_separator import orbit_data, powers, coefficients


def response(seed,z,permutation=None):
    n=len(z)
    orbit=powers(permutation or [(j-1)%n for j in range(n)])
    rows=[[seed[indices[j]]*z[j] for j in range(n)] for indices in orbit]
    return [sum((row[j]/sum(row) for row in rows),Q(0))/len(orbit) for j in range(n)]


def oracle(seed,z,y,permutation=None):
    n=len(z)
    orbit=powers(permutation or [(j-1)%n for j in range(n)])
    period=len(orbit)
    value=mp.mpf(0)
    gradient=mp.matrix(n-1,1)
    hessian=mp.matrix(n-1,n-1)
    for indices in orbit:
        inverse=[indices.index(h) for h in range(n)]
        logs=[seed[indices[j]]+z[j] for j in range(n)]
        maximum=max(logs)
        weights=[mp.exp(x-maximum) for x in logs]
        total=mp.fsum(weights)
        P=[x/total for x in weights]
        mean=mp.fsum(a*b for a,b in zip(P,y))
        value+=mean/period
        for h in range(n-1):
            j=inverse[h]
            gradient[h]+=P[j]*(y[j]-mean)/period
            for g in range(n-1):
                k=inverse[g]
                term=-P[j]*P[k]*(y[j]+y[k]-2*mean)
                if h==g:
                    term+=P[j]*(y[j]-mean)
                hessian[h,g]+=term/period
    return value,gradient,hessian


def descend(start,z,y,permutation=None):
    n=len(z)
    x=[v-start[-1] for v in start]
    for step in range(80):
        value,g,H=oracle(x,z,y,permutation)
        norm=max(abs(v) for v in g)
        if norm<mp.mpf(10)**(-mp.dps+20):
            break
        try:
            direction=-(H**-1)*g
            descent=mp.fsum(g[i]*direction[i] for i in range(n-1))
            if descent>=0:
                direction=-g/norm
        except (ZeroDivisionError,ValueError):
            direction=-g/norm
        size=max(abs(v) for v in direction)
        if size>3:
            direction=direction*(3/size)
        slope=mp.fsum(g[i]*direction[i] for i in range(n-1))
        alpha=mp.mpf(1)
        moved=False
        for trial in range(45):
            candidate=[x[i]+alpha*direction[i] for i in range(n-1)]+[mp.mpf(0)]
            newvalue,_,_=oracle(candidate,z,y,permutation)
            if newvalue<=value+alpha*slope/100:
                x=candidate
                moved=True
                break
            alpha/=2
        if not moved:
            break
    return oracle(x,z,y,permutation)[0],x


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--q-exponents",required=True)
    ap.add_argument("--permutation",help="Input-index column permutation; default full right rotation")
    ap.add_argument("--c",help="Positive invariant probability column marginals, comma separated")
    ap.add_argument("--initial-pool",type=Path,
                    help="Import the first matching six-column embedded-four query, merging its fixed pair")
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--iterations",type=int,default=100)
    ap.add_argument("--initial-seeds",type=int,default=96)
    ap.add_argument("--dps",type=int,default=80)
    ap.add_argument("--precision-increment",type=int,default=0)
    ap.add_argument("--random-starts",type=int,default=4)
    ap.add_argument("--minimum-relative-violation",default="1/100")
    ap.add_argument("--polynomial-degree",type=int,
                    help="Check exact polynomial certificates from each finite-pool dual")
    ap.add_argument("--output",type=Path,required=True)
    args=ap.parse_args()
    sys.set_int_max_str_digits(0)
    mp.dps=args.dps
    rng=random.Random(args.rng_seed)
    qexp=list(map(int,args.q_exponents.split(",")))
    n=len(qexp)
    q=[Q(2)**e for e in qexp]
    permutation=(list(map(int,args.permutation.split(","))) if args.permutation
                 else [(j-1)%n for j in range(n)])
    c=list(map(Q,args.c.split(","))) if args.c else [Q(1,n)]*n
    orbit,z,alpha,p=orbit_data(permutation,q,c)
    seeds=[[Q(1)]*n]
    for k in range(args.initial_seeds):
        exps=[rng.randrange(41) for _ in range(n)]
        seeds.append([Q(2)**(x-min(exps)) for x in exps])
    imported_trial=None
    if args.initial_pool:
        assert permutation==[3,0,1,2,4] and c==[Q(1,6)]*4+[Q(1,3)]
        for line in args.initial_pool.read_text().splitlines():
            record=json.loads(line)
            if record.get("event")!="query" or record["q_exponents"][:4]+[0]!=qexp:
                continue
            assert record["q_exponents"][4:]==[0,0] and qexp[4]==0
            for block in record["blocks"]:
                d,entries=block[:2]
                values=list(map(Q,entries)) if len(block)==3 else [Q(2)**e for e in entries]
                seeds.append([values[j%d] for j in range(4)]+[2*values[-1]])
            imported_trial=record["trial"]
            break
        assert imported_trial is not None,"No matching embedded-four profile in trace"
    seeds=[list(seed) for seed in dict.fromkeys(tuple(row) for row in seeds)]
    columns=[response(seed,z,permutation) for seed in seeds]
    polynomial_levels=[]
    if args.polynomial_degree is not None:
        coeff=coefficients(permutation,z)
        for degree in range(args.polynomial_degree+1):
            polynomial_levels.append(coeff)
            expanded={}
            for monomial,values in coeff.items():
                for h in range(n):
                    new=tuple(x+int(j==h) for j,x in enumerate(monomial))
                    row=expanded.setdefault(new,[Q(0)]*n)
                    for j,x in enumerate(values):
                        row[j]+=x
            coeff=expanded
    def mf(x): return mp.mpf(x.numerator)/x.denominator
    logs_z=[mp.log(mf(x)) for x in z]
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            print(json.dumps({k:encode(v) for k,v in obj.items() if k not in ("weights","seed_values")}),flush=True)
        emit({"event":"start","time_utc":utc(),"q_exponents":qexp,"dps":mp.dps,
              "permutation":permutation,"period":len(orbit),"c":c,
              "initial_seed_count":len(seeds),"initial_pool":str(args.initial_pool) if args.initial_pool else None,
              "imported_query_trial":imported_trial,
              "checker_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "verification":"exact LP certificates; highprecision seed proposals"})
        for iteration in range(args.iterations):
            mp.dps=args.dps+iteration*args.precision_increment
            logs_z=[mp.log(mf(x)) for x in z]
            result=solve(columns,p,mp.dps)
            if result["status"]=="sat":
                chosen=[seeds[i] for i in result["support"]]
                row_count=sum(len(set(tuple(seed[j] for j in indices) for indices in orbit)) for seed in chosen)
                emit({"event":"candidate","time_utc":utc(),"columns":n,"period":len(orbit),
                      "q_exponents":qexp,"permutation":permutation,"c":c,"rows":row_count,
                      "seed_values":[seeds[i] for i in result["support"]],"weights":result["weights"],
                      "verification":"exact positive interpolation; original orbit/interval/Lean pending"})
                break
            if result["status"]!="unsat":
                emit({"event":"unknown","time_utc":utc(),"iteration":iteration,"reason":result.get("reason")})
                break
            separator=result["separator"]
            certified=False
            for shift in (Q(0),Q(1,2),Q(1)):
                shifted=[v+shift for v in separator]
                target_value=sum(a*b for a,b in zip(shifted,p))
                for degree,coeff in enumerate(polynomial_levels):
                    signs=[sum(a*b for a,b in zip(values,shifted)) for values in coeff.values()]
                    if min(signs)>=0 and (target_value<0 or max(signs)>0):
                        emit({"event":"polynomial_separator","time_utc":utc(),
                              "iteration":iteration,"columns":n,"period":len(orbit),
                              "q_exponents":qexp,"permutation":permutation,"c":c,
                              "separator":shifted,"target_dot":target_value,
                              "multiplier_degree":degree,"coefficient_count":len(signs),
                              "minimum_polynomial_coefficient":min(signs),
                              "positive_coefficient_count":sum(v>0 for v in signs),
                              "verification":"Exact polynomial certificate checked; independent semantic proof/Lean pending"})
                        certified=True
                        break
                if certified:
                    break
            if certified:
                break
            scale=max(abs(x) for x in separator)
            y=[mf(x/scale) for x in separator]
            ranked=sorted(range(len(seeds)),key=lambda i:sum(a*b for a,b in zip(columns[i],separator)))
            starts=[[mp.log(mf(x)) for x in seeds[i]] for i in ranked[:5]]
            starts+=[[mp.mpf(rng.randrange(-30,31)) for _ in range(n)] for k in range(args.random_starts)]
            added=0
            minvalue=mp.mpf(1)
            for start in starts:
                value,x=descend(start,logs_z,y,permutation)
                minvalue=min(minvalue,value)
                threshold=mf(Q(args.minimum_relative_violation))/mf(scale)
                if value>=-threshold:
                    continue
                low=min(x)
                seed=[Q(mp.nstr(mp.exp(v-low),mp.dps-20)) for v in x]
                col=response(seed,z,permutation)
                # Independent exact sign validation after rational quantization.
                if sum(a*b for a,b in zip(col,separator))<0 and seed not in seeds:
                    seeds.append(seed)
                    columns.append(col)
                    added+=1
                    emit({"event":"proposed_row_orbit","time_utc":utc(),
                          "iteration":iteration,"seed_values":seed,
                          "exact_separator_dot":sum(a*b for a,b in zip(col,separator))})
            emit({"event":"iteration","time_utc":utc(),"iteration":iteration,
                  "seed_count":len(seeds),"added_violating_seeds":added,
                  "dps":mp.dps,"normalized_target":mp.nstr(-1/mf(scale),30),
                  "minimum_over_target":mp.nstr(-minvalue*mf(scale),30),
                  "exploratory_minimum":mp.nstr(minvalue,30),
                  "scope":"finite-pool exact exclusion only; no global inference"})
            if not added:
                emit({"event":"stopped_no_new_seed","time_utc":utc(),"iteration":iteration,
                      "separator":separator,"target_dot":Q(-1),
                      "scope":"Exact separation of the current finite pool only"})
                break
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
