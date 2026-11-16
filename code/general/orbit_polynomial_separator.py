#!/usr/bin/env python3
"""Separate fixed orbit targets from ALL positive matrix-row responses.

Clear the p positive linear row denominators. A nonnegative coefficient
polynomial, optionally multiplied by (sum row entries)^k, supplies an exact
separator for every positive row and hence every positive row-mass mixture.
SAT is a separator candidate; UNSAT only means this certificate family failed.
"""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import sys
from rotating_polynomial_separator import times
from rotating_search import encode,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("directions",type=Path)
    ap.add_argument("--max-multiplier",type=int,default=8)
    ap.add_argument("--weak",action="store_true",
                    help="Allow target dot zero if the row polynomial is strictly positive")
    ap.add_argument("--timeout-ms",type=int,default=10000)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    data=json.loads(args.directions.read_text())
    q=[[Q(2)**x for x in row] for row in data["exponents"]]
    c=list(map(Q,data["c"]))
    p,n=len(q),len(c)
    assert p >= 1 and n >= 2 and all(len(row)==n for row in q)
    assert min(c)>0 and sum(c)==1
    z=[[q[k][j]**2/q[(k-1)%p][j] for j in range(n)] for k in range(p)]
    target=[Q(1)]
    for k in range(p):
        ratio=[c[j]*z[k][j]/q[(k+1)%p][j] for j in range(n)]
        target.extend(x/sum(ratio) for x in ratio[:-1])
    units=[tuple(int(j==h) for h in range(n)) for j in range(n)]
    L=[{units[j]:z[k][j] for j in range(n)} for k in range(p)]
    constant={tuple([0]*n):Q(1)}
    denominator=constant
    for row in L:
        denominator=times(denominator,row)
    features=[denominator]
    for k in range(p):
        others=constant
        for h in range(p):
            if h!=k:
                others=times(others,L[h])
        features.extend(times({units[j]:z[k][j]},others) for j in range(n-1))
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            print(json.dumps({k:encode(v) for k,v in obj.items() if k!="separator"}),flush=True)
        emit({"event":"start","time_utc":utc(),"p":p,"n":n,"q_exponents":data["exponents"],"c":c,
              "weak_target":args.weak,
              "solver":z3.get_full_version(),"arithmetic":"exact unbounded rational"})
        for degree in range(args.max_multiplier+1):
            monomials=sorted(set().union(*(feature for feature in features)))
            y=[z3.Real(f"y_{j}") for j in range(len(features))]
            s=z3.SolverFor("QF_LRA")
            s.set(timeout=args.timeout_ms)
            coeff=[]
            normalized=[]
            for monomial in monomials:
                values=[feature.get(monomial,Q(0)) for feature in features]
                total=sum(values)
                assert total>0
                coeff.append(values)
                expression=z3.Sum([z3.RealVal(str(v/total))*yy for v,yy in zip(values,y)])
                normalized.append(expression)
                s.add(expression>=0)
            s.add(z3.Sum([z3.RealVal(str(v))*yy for v,yy in zip(target,y)])<=(0 if args.weak else -1))
            if args.weak:
                # Nonnegative coefficients and at least one positive coefficient
                # make the polynomial positive at every strictly positive seed.
                s.add(z3.Sum(normalized)>=1)
            start=utc()
            answer=s.check()
            record={"event":"query","started":start,"stopped":utc(),"multiplier_degree":degree,
                    "variables":len(y),"assertions":len(s.assertions()),"status":str(answer),
                    "weak_target":args.weak,"coefficient_count":len(coeff)}
            if answer==z3.sat:
                model=s.model()
                values=[Q(str(model.eval(yy,model_completion=True))) for yy in y]
                signs=[sum(a*b for a,b in zip(row,values)) for row in coeff]
                value=sum(a*b for a,b in zip(target,values))
                assert min(signs)>=0 and value<=(0 if args.weak else -1)
                assert not args.weak or max(signs)>0
                record.update({"separator":values,"target_dot":value,
                               "minimum_polynomial_coefficient":min(signs),
                               "maximum_polynomial_coefficient":max(signs),
                               "strict_positive_polynomial":max(signs)>0,
                               "all_positive_rows_excluded":True,
                               "verification":"exact polynomial sign check; generic semantic proof/Lean separate"})
                emit(record)
                break
            emit(record)
            features=[times(feature,{unit:Q(1) for unit in units}) for feature in features]
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
