#!/usr/bin/env python3
"""Exact column-mass interpolation for proposed two-row scalar cycles.

Fixed rho,x_t,k_j leave a linear column-mass query. An exact univariate
Sturm oracle checks a separating polynomial on all k>0, adding a rational
negative sample when present. Numerical LP guidance is never a certificate.
Every scope is a FIXED scalar cycle, not universal two-row convergence.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
import itertools
import sympy as sp
from high_precision_lp import solve
from rotating_search import encode,utc


def column(k,x,rho):
    p=len(x)
    return [Q(1)]+[(1+k*x[(t-1)%p])*(k*x[(t+1)%p]-rho)/(1+k*x[t])**2 for t in range(p)]


def rational(x): return Q(int(sp.numer(x)),int(sp.denom(x)))


def polynomial(x,rho,y):
    k=sp.Symbol("k")
    P=lambda expr:sp.Poly(expr,k,domain=sp.QQ)
    sr=lambda q:sp.Rational(q.numerator,q.denominator)
    ds=[P((1+sr(t)*k)**2) for t in x]
    denominator=P(1)
    for d in ds:
        denominator*=d
    value=denominator.mul_ground(sr(y[0]))
    for t in range(len(x)):
        num=P((1+sr(x[(t-1)%len(x)])*k)*(sr(x[(t+1)%len(x)])*k-sr(rho)))
        for h,d in enumerate(ds):
            if h!=t:
                num*=d
        value+=num.mul_ground(sr(y[t+1]))
    return value


def positive_axis_oracle(P):
    if P.is_zero:
        return None,{"status":"nonnegative_zero_polynomial"}
    gen=P.gen
    while P.eval(0)==0:
        P=P.exquo(sp.Poly(gen,gen,domain=sp.QQ))
    if P.degree()==0:
        return (Q(1) if P.eval(1)<0 else None),{"positive_roots":0,"degree":0}
    # Isolate all positive roots, check counts independently with exact Sturm.
    eps=sp.Rational(1,10**24)
    for attempt in range(12):
        raw=P.intervals(eps=eps,inf=0)
        intervals=[(a,b) for (a,b),multiplicity in raw if b>0]
        if all(a>0 for a,b in intervals) and all(intervals[i][1]<intervals[i+1][0] for i in range(len(intervals)-1)):
            break
        eps=eps**2
    else:
        return None,{"status":"unknown_root_separation"}
    assert P.count_roots(0,sp.oo)==len(intervals)
    for a,b in intervals:
        if a==b:
            assert P.eval(a)==0
        else:
            assert P.count_roots(a,b)==1
    samples=[]
    previous=sp.Rational(0)
    for a,b in intervals:
        samples.append((previous+a)/2)
        previous=b
    samples.append(previous+1)
    signs=[]
    for s in samples:
        v=P.eval(s)
        assert s>0 and v!=0
        signs.append(1 if v>0 else -1)
        if v<0:
            return rational(s),{"positive_roots":len(intervals),"degree":P.degree(),"negative_sample_checked":True}
    return None,{"status":"nonnegative_on_all_positive_k","positive_roots":len(intervals),
                 "degree":P.degree(),"sector_signs":signs,"exact_sturm_counts_checked":True}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--period",type=int,default=4)
    ap.add_argument("--trials",type=int,default=40)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--oracle-rounds",type=int,default=6)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--admissible-order",action="store_true")
    ap.add_argument("--z3-fallback",action="store_true")
    args=ap.parse_args()
    if args.z3_fallback:
        import sys
        sys.path.insert(0,"/hdd/math/matrix-bdrs-verification/.work/deps")
        import z3
        from rotating_search import exact_solve
    rng=random.Random(args.rng_seed)
    p=args.period
    patterns=[]
    if args.admissible_order:
        for tail in itertools.permutations(range(1,p)):
            s=(0,)+tail
            if all(not(s[t]>=s[u] and s[(t-1)%p]<=s[(u-1)%p]) or s[(t+1)%p]>=s[(u+1)%p]
                   for t in range(p) for u in range(p)):
                patterns.append(s)
        assert patterns
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            if obj["event"]!="query":
                print(json.dumps({k:encode(v) for k,v in obj.items() if k not in ("weights","separator")}),flush=True)
        emit({"event":"start","time_utc":utc(),"period":p,"arithmetic":"100digit LP guide + exact Fraction/Sturm checks",
              "sympy":sp.__version__})
        for trial in range(args.trials):
            if patterns:
                levels=sorted(rng.sample(range(25),p))
                levels=[x-levels[0] for x in levels]
                pattern=rng.choice(patterns)
                exps=[levels[i] for i in pattern]
            else:
                exps=[0]+[rng.randrange(-8,9) for k in range(p-1)]
            if any(all(exps[t]==exps[(t-h)%p] for t in range(p)) for h in range(1,p)):
                continue
            x=[Q(2)**e for e in exps]
            rho=Q(1) if trial%2==0 else Q(2)**rng.randrange(-5,6)
            ks=[Q(2)**e for e in range(-20,21)]
            final=None
            for step in range(args.oracle_rounds):
                cols=[column(k,x,rho) for k in ks]
                result=solve(cols,[Q(1)]+[Q(0)]*p,100)
                if result["status"]=="unknown" and args.z3_fallback:
                    result=exact_solve(z3,cols,[Q(1)]+[Q(0)]*p,10000)
                    result["fallback"]="exact Z3 LRA after uncertified numerical basis"
                record={"event":"query","time_utc":utc(),"trial":trial,"round":step,
                        "x":x,"rho":rho,"column_ratios":ks,"solver":result}
                if result["status"]=="sat":
                    emit(record)
                    emit({"event":"candidate","time_utc":utc(),"trial":trial,"period":p,
                          "shape":[2,len(result["support"])],"x":x,"rho":rho,
                          "column_ratios":[ks[i] for i in result["support"]],"weights":result["weights"],
                          "verification":"exact interpolation only; original BDRS/interval/Lean pending"})
                    final="candidate"
                    break
                if result["status"]!="unsat":
                    emit(record)
                    final="unknown_lp"
                    break
                y=result["separator"]
                P=polynomial(x,rho,y)
                added,sturm=positive_axis_oracle(P)
                record["univariate_oracle"]=sturm
                emit(record)
                if added is None:
                    final="fixed_scalar_cycle_excluded_all_column_choices" if sturm.get("status","").startswith("nonnegative") else "unknown_sturm"
                    break
                assert added>0 and added not in ks
                assert sum(a*b for a,b in zip(column(added,x,rho),y))<0
                ks.append(added)
            emit({"event":"trial_stop","time_utc":utc(),"trial":trial,"x_exponents":exps,
                  "rho":rho,"status":final or "oracle_round_limit","scope":"one fixed scalar orbit; no universal theorem"})
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
