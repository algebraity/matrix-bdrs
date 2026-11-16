#!/usr/bin/env python3
"""Exact positive-coefficient separators for a fixed two-row scalar cycle."""
import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import sys
from two_row_cycle_search import polynomial
from rotating_search import encode,utc


def find_separator(z3,x,rho,weak=False):
    p=len(x)
    features=[polynomial(x,rho,[Q(i==j) for i in range(p+1)]) for j in range(p+1)]
    y=[z3.Real(f"y_{i}") for i in range(p+1)]
    s=z3.SolverFor("QF_LRA")
    s.set(timeout=10000)
    expressions=[]
    rows=[]
    for degree in range(2*p+1):
        row=[Q(int(P.nth(degree).p),int(P.nth(degree).q)) for P in features]
        scale=sum(abs(v) for v in row)
        if not scale:
            continue
        rows.append(row)
        expr=z3.Sum([z3.RealVal(str(v/scale))*yy for v,yy in zip(row,y)])
        expressions.append(expr)
        s.add(expr>=0)
    s.add(y[0]<=(0 if weak else -1))
    if weak:
        s.add(z3.Sum(expressions)>=1)
    start=utc()
    answer=s.check()
    record={"started":start,"stopped":utc(),"period":p,"x":x,"rho":rho,
            "solver":"Z3","version":z3.get_full_version(),"variables":p+1,"assertions":len(s.assertions()),
            "status":str(answer),"weak":weak,
            "verification":"fixed scalar data only; analytic row-recurrence/Lean bridge separate"}
    if answer==z3.sat:
        model=s.model()
        values=[Q(str(model.eval(v,model_completion=True))) for v in y]
        coeff=[sum(a*b for a,b in zip(row,values)) for row in rows]
        assert min(coeff)>=0 and values[0]<=(0 if weak else -1)
        assert not weak or max(coeff)>0
        record.update({"separator":values,"nonnegative_polynomial_coefficients":coeff,
                       "all_positive_column_choices_excluded":True})
    return record


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--x-exponents",required=True)
    ap.add_argument("--rho",type=Q,default=Q(1))
    ap.add_argument("--weak",action="store_true")
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    exps=list(map(int,args.x_exponents.split(",")))
    record=find_separator(z3,[Q(2)**e for e in exps],args.rho,args.weak)
    record["x_exponents"]=exps
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(encode(record),indent=2)+"\n")
    print(json.dumps({k:encode(v) for k,v in record.items() if k!="nonnegative_polynomial_coefficients"}),flush=True)


if __name__=="__main__":
    main()
