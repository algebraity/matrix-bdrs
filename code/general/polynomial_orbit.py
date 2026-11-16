#!/usr/bin/env python3
"""Exact polynomial projective BDRS orbit query (uncertified solver search).

Derived directly from the already formalized projective Sinkhorn recurrence.
SAT candidates still need original-algorithm/interval verification. UNSAT
without a checked proof remains explicitly unverified. No proofs stored.
"""
import argparse
import json
from pathlib import Path
import sys
from rotating_search import utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--rows",type=int,default=3)
    ap.add_argument("--columns",type=int,default=3)
    ap.add_argument("--period",type=int,default=4)
    ap.add_argument("--timeout-ms",type=int,default=30000)
    ap.add_argument("--matrix-exponent-bound",type=int,default=12)
    ap.add_argument("--orbit-exponent-bound",type=int,default=12)
    ap.add_argument("--free-marginals",action="store_true")
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    started=utc()
    m,n,p=args.rows,args.columns,args.period
    s=z3.SolverFor("QF_NRA")
    s.set(timeout=args.timeout_ms)
    free=[]
    def variable(name,lo,hi):
        v=z3.Real(name)
        free.append(v)
        s.add(v>=lo,v<=hi)
        return v
    Mbound=z3.RealVal(2**args.matrix_exponent_bound)
    Qbound=z3.RealVal(2**args.orbit_exponent_bound)
    # Positive diagonal changes allow the first row and column of the base
    # matrix to be one; orbit states retain arbitrary positive initial pairs.
    K=[[z3.RealVal(1) if i==0 or j==0 else variable(f"M_{i}_{j}",1/Mbound,Mbound)
        for j in range(n)] for i in range(m)]
    if args.free_marginals:
        r=[variable(f"r_{i}",z3.RealVal("1/100"),z3.RealVal("99/100")) for i in range(m-1)]
        r.append(1-z3.Sum(r))
        c=[variable(f"c_{j}",z3.RealVal("1/100"),z3.RealVal("99/100")) for j in range(n-1)]
        c.append(1-z3.Sum(c))
        s.add(r[-1]>=z3.RealVal("1/100"),c[-1]>=z3.RealVal("1/100"))
    else:
        r=[z3.RealVal(f"1/{m}")]*m
        c=[z3.RealVal(f"1/{n}")]*n
    q=[[variable(f"q_{k}_{j}",1/Qbound,Qbound) if j<n-1 else z3.RealVal(1)
        for j in range(n)] for k in range(p)]
    def product(values):
        out=z3.RealVal(1)
        for value in values:
            out=out*value
        return out
    for k in range(p):
        prev=q[(k-1)%p]
        # A positive scalar multiple of (q^k)^2/q^(k-1), avoiding division.
        z=[q[k][j]*q[k][j]*product([prev[h] for h in range(n) if h!=j]) for j in range(n)]
        L=[z3.Sum([K[i][j]*z[j] for j in range(n)]) for i in range(m)]
        E=[z3.Sum([K[i][j]*r[i]*product([L[l] for l in range(m) if l!=i])
                   for i in range(m)]) for j in range(n)]
        for j in range(n-1):
            s.add(c[-1]*q[(k+1)%p][j]*E[j]==c[j]*E[-1])
    s.add(z3.Or([q[k][j]!=q[0][j] for k in range(1,p) for j in range(n-1)]))
    solve_started=utc()
    result=s.check()
    record={"started":started,"solver_started":solve_started,"stopped":utc(),
            "shape":[m,n],"period":p,"solver":"Z3","version":z3.get_full_version(),
            "logic":"QF_NRA","variables":len(free),"assertions":len(s.assertions()),
            "timeout_ms":args.timeout_ms,"status":str(result),
            "matrix_parameter_box":f"[2^-{args.matrix_exponent_bound},2^{args.matrix_exponent_bound}] with first row/column1",
            "normalized_orbit_box":f"[2^-{args.orbit_exponent_bound},2^{args.orbit_exponent_bound}] and final coordinate1",
            "marginals":"positive free, components>=1/100,total1" if args.free_marginals else "uniform probability",
            "arithmetic":"exact rational polynomial coefficients",
            "verification":"exploratory solver only; no certified SAT/UNSAT conclusion"}
    if result==z3.sat:
        model=s.model()
        record["candidate_model"]={str(v):str(model.eval(v,model_completion=True)) for v in free}
    elif result==z3.unknown:
        record["reason_unknown"]=s.reason_unknown()
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+"\n")
    print(json.dumps({k:v for k,v in record.items() if k!="candidate_model"}),flush=True)


if __name__=="__main__":
    main()
