#!/usr/bin/env python3
"""Exact polynomial outer bound for all positive circulant seed blocks.

For fixed q,z and positive seed s, clear the positive denominators of y.B(s).
Nonnegative monomial coefficients certify y.B(s)>=0 for every positive s.
If also y.p<0, arbitrary mixtures of ANY positive seed blocks cannot hit p.
All data are exact rationals; no stored solver proof is used.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import random
import sys
from rotating_search import encode, setup, utc


def times(a,b):
    out={}
    for am,av in a.items():
        for bm,bv in b.items():
            m=tuple(x+y for x,y in zip(am,bm))
            out[m]=out.get(m,Q(0))+av*bv
    return out


def coefficients(z):
    n=len(z)
    unit=[tuple(int(j==k) for k in range(n)) for j in range(n)]
    # L_i=Σ_j z_j s_{j-i}; multiplication by denominator products.
    L=[{unit[(j-i)%n]:z[j] for j in range(n)} for i in range(n)]
    result={}
    for i in range(n):
        prod={tuple([0]*n):Q(1)}
        for k in range(n):
            if k!=i:
                prod=times(prod,L[k])
        for j in range(n):
            for m,coef in prod.items():
                power=tuple(a+b for a,b in zip(m,unit[(j-i)%n]))
                if power not in result:
                    result[power]=[Q(0)]*n
                result[power][j]+=z[j]*coef
    assert all(sum(m)==n and all(x>0 for x in row) for m,row in result.items())
    return result


def separator(z3,coeff,p,timeout_ms,weak=False):
    n=len(p)
    y=[z3.Real(f"y_{j}") for j in range(n)]
    s=z3.SolverFor("QF_LRA")
    s.set(timeout=timeout_ms)
    normalized=[]
    for values in coeff.values():
        # Rational rescaling reduces coefficient sizes without changing signs.
        total=sum(values)
        expression=z3.Sum([z3.RealVal(str(v/total))*yy for v,yy in zip(values,y)])
        normalized.append(expression)
        s.add(expression>=0)
    s.add(z3.Sum([z3.RealVal(str(v))*yy for v,yy in zip(p,y)])<=(0 if weak else -1))
    if weak:
        s.add(z3.Sum(normalized)>=1)
    start=utc()
    answer=s.check()
    record={"status":str(answer),"variables":n,"assertions":len(s.assertions()),
            "started":start,"stopped":utc()}
    if answer==z3.sat:
        model=s.model()
        values=[Q(str(model.eval(yy,model_completion=True))) for yy in y]
        checks=[sum(v*yy for v,yy in zip(row,values)) for row in coeff.values()]
        target=sum(v*yy for v,yy in zip(p,values))
        assert min(checks)>=0 and target<=(0 if weak else -1)
        assert not weak or max(checks)>0
        record.update({"separator":values,"target":target,
                       "minimum_polynomial_coefficient":min(checks),
                       "strict_positive_polynomial":max(checks)>0,
                       "all_seed_blocks_excluded":True})
    return record


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--columns",type=int,default=4)
    ap.add_argument("--q-trials",type=int,default=100)
    ap.add_argument("--q-spread",type=int,default=12)
    ap.add_argument("--q-exponents",type=str)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--timeout-ms",type=int,default=10000)
    ap.add_argument("--max-multiplier",type=int,default=0)
    ap.add_argument("--weak",action="store_true")
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    rng=random.Random(args.rng_seed)
    n=args.columns
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
        emit({"event":"start","time_utc":utc(),"solver":z3.get_full_version(),
              "arithmetic":"exact unbounded rational","n":n})
        seen=set()
        for trial in range(args.q_trials):
            qexp=list(map(int,args.q_exponents.split(","))) if args.q_exponents else [rng.randrange(args.q_spread+1) for _ in range(n)]
            assert len(qexp)==n
            qexp=[x-min(qexp) for x in qexp]
            key=min(tuple(qexp[k:]+qexp[:k]) for k in range(n))
            if key in seen or any(all(qexp[j]==qexp[(j-k)%n] for j in range(n)) for k in range(1,n)):
                continue
            seen.add(key)
            q=[Q(2)**x for x in qexp]
            z,alpha,p=setup(q)
            coeff=coefficients(z)
            for degree in range(args.max_multiplier+1):
                result=separator(z3,coeff,p,args.timeout_ms,args.weak)
                emit({"event":"query","time_utc":utc(),"q_exponents":qexp,
                      "p":p,"z":z,"multiplier_degree":degree,"weak_target":args.weak,"solver":result,
                      "verification":"exact polynomial separator checked if present; generic proof/Lean separate"})
                print(json.dumps({"q_exponents":qexp,"separator_status":result["status"],
                                  "multiplier_degree":degree,"weak_target":args.weak,
                                  "coefficient_count":len(coeff)}),flush=True)
                if result["status"]=="sat":
                    break
                expanded={}
                for monomial,values in coeff.items():
                    for h in range(n):
                        new=tuple(x+int(j==h) for j,x in enumerate(monomial))
                        row=expanded.setdefault(new,[Q(0)]*n)
                        for j,x in enumerate(values):
                            row[j]+=x
                coeff=expanded
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
