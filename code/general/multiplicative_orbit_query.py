#!/usr/bin/env python3
"""NRA search of necessary multiplicative conditions on 4-state/3-column data.

No matrix/row variables remain. SAT is only necessary orbit data; UNKNOWN
proves nothing. UNSAT needs a checked proof before a period exclusion claim.
The generic necessity lemma must receive matching formal semantic approval.
"""
import argparse
import itertools
import json
from pathlib import Path
import sys
from rotating_search import utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--free-marginals",action="store_true")
    ap.add_argument("--pattern",choices=["general","rectangle"],default="general")
    ap.add_argument("--order",action="store_true")
    ap.add_argument("--strict-order",action="store_true")
    ap.add_argument("--timeout-ms",type=int,default=60000)
    ap.add_argument("--exponent-bound",type=int)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    started=utc()
    s=z3.SolverFor("QF_NRA")
    s.set(timeout=args.timeout_ms)
    free=[]
    def variable(name):
        x=z3.Real(name)
        free.append(x)
        s.add(x>0)
        if args.exponent_bound is not None:
            upper=z3.RealVal(2**args.exponent_bound)
            s.add(x>=1/upper,x<=upper)
        return x
    if args.pattern=="rectangle":
        a,b=variable("rectangle_a"),variable("rectangle_b")
        q=[[1,1,1],[a,1,1],[a,b,1],[1,b,1]]
    else:
        q=[[z3.RealVal(1)]*3]+[[variable(f"q_{k}_{j}") if j<2 else z3.RealVal(1)
                                 for j in range(3)] for k in range(1,4)]
    if args.free_marginals:
        a,b=variable("c_0"),variable("c_1")
        c=[a,b,1-a-b]
        s.add(c[-1]>0)
    else:
        # A common scale of c cancels in every condition.
        c=[z3.RealVal(1)]*3
    def prod(values):
        out=z3.RealVal(1)
        for v in values:
            out=out*v
        return out
    Z=[[q[k][j]*q[k][j]*prod(q[(k-1)%4][h] for h in range(3) if h!=j)
        for j in range(3)] for k in range(4)]
    E=[[z3.Sum([c[j]*Z[l][j]*prod(q[(k+1)%4][h] for h in range(3) if h!=j)
                 for j in range(3)]) for l in range(4)] for k in range(4)]
    cycles=[]
    for size in [2,3,4]:
        for cycle in itertools.permutations(range(4),size):
            if cycle[0]!=min(cycle):
                continue
            cycles.append(cycle)
            condition=prod(E[cycle[k]][cycle[(k+1)%size]] for k in range(size))>=prod(E[i][i] for i in cycle)
            if args.pattern=="rectangle":
                s.assert_and_track(condition,"cycle_"+"_".join(map(str,cycle)))
            else:
                s.add(condition)
    assert len(cycles)==20
    if args.order or args.strict_order:
        U=[[prod(q[(k+1)%4][h] for h in range(3) if h!=j) for j in range(3)] for k in range(4)]
        for k in range(4):
            for l in range(k+1,4):
                proportional=z3.And([Z[l][h]*Z[k][0]==Z[k][h]*Z[l][0] for h in range(1,3)])
                for j in range(3):
                    differences=[E[l][l]*U[k][j]*Z[k][h]-E[k][k]*U[l][j]*Z[l][h] for h in range(3)]
                    s.add(z3.Or([x>=0 for x in differences]),z3.Or([x<=0 for x in differences]))
                    if args.strict_order:
                        s.add(z3.Implies(z3.Not(proportional),z3.And(z3.Or([x>0 for x in differences]),z3.Or([x<0 for x in differences]))))
    s.add(z3.Or([q[k][j]!=1 for k in range(1,4) for j in range(2)]))
    solver_started=utc()
    result=s.check()
    record={"started":started,"solver_started":solver_started,"stopped":utc(),
            "shape":"arbitrary rows x3 (necessary orbit data only)","period":4,
            "solver":"Z3","version":z3.get_full_version(),"logic":"QF_NRA",
            "variables":len(free),"assertions":len(s.assertions()),"cycle_inequalities":20,
            "coordinate_gauge":"q0=(1,1,1), qk_last=1, by positive column scaling and projective normalization",
            "region":"all positive variables" if args.exponent_bound is None else f"[2^-{args.exponent_bound},2^{args.exponent_bound}]",
            "column_marginal":"all positive probability c" if args.free_marginals else "uniform",
            "direction_pattern":args.pattern,
            "order_comparison": "strict when inputs nonproportional" if args.strict_order else "nonstrict" if args.order else "absent",
            "row_marginal":"eliminated, arbitrary positive equal-total",
            "arithmetic":"exact rational polynomial coefficients",
            "status":str(result),"timeout_ms":args.timeout_ms,
            "verification":"candidate search only; generic necessity formalization and any UNSAT proof check remain required"}
    if result==z3.sat:
        model=s.model()
        record["candidate_data"]={str(v):str(model.eval(v,model_completion=True)) for v in free}
    elif result==z3.unknown:
        record["reason_unknown"]=s.reason_unknown()
    elif result==z3.unsat and args.pattern=="rectangle":
        record["unverified_unsat_core"]=[str(x) for x in s.unsat_core()]
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+"\n")
    print(json.dumps(record),flush=True)


if __name__=="__main__":
    main()
