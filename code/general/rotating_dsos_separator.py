#!/usr/bin/env python3
"""Exact LRA seed separator: positive monomials plus binomial squares.

For n=4, search P_y=sum nonnegative monomials + sum beta*(wa*s^a-wb*s^b)^2.
Any found decomposition is checked over Fraction, independently of Z3.
No claim follows from UNSAT of this restricted certificate family.
"""
import argparse
from fractions import Fraction as Q
import itertools
import json
from pathlib import Path
import random
import sys
from rotating_polynomial_separator import coefficients
from rotating_search import encode,setup,utc


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--q-exponents",required=True)
    ap.add_argument("--trials",type=int,default=32)
    ap.add_argument("--rng-seed",type=int,default=1)
    ap.add_argument("--output",type=Path,required=True)
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    sys.path.insert(0,str(args.z3_path))
    import z3
    qexp=list(map(int,args.q_exponents.split(",")))
    assert len(qexp)==4
    z,alpha,p=setup([Q(2)**x for x in qexp])
    coeff=coefficients(z)
    monomials=sorted(coeff)
    basis=[]
    for i,j in itertools.combinations_with_replacement(range(4),2):
        basis.append(tuple(int(h==i)+int(h==j) for h in range(4)))
    pairs=list(itertools.combinations(range(len(basis)),2))
    y=[z3.Real(f"y_{j}") for j in range(4)]
    beta=[z3.Real(f"square_{k}") for k in range(len(pairs))]
    s=z3.SolverFor("QF_LRA")
    s.set(timeout=10000)
    s.add(z3.Sum([z3.RealVal(str(v))*yy for v,yy in zip(p,y)])<=-1)
    for b in beta:
        s.add(b>=0)
    rng=random.Random(args.rng_seed)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open("w") as out:
        def emit(obj):
            out.write(json.dumps(encode(obj))+"\n")
            out.flush()
            print(json.dumps({k:encode(v) for k,v in obj.items() if k not in ("separator","squares","residual_coefficients")}),flush=True)
        emit({"event":"start","time_utc":utc(),"q_exponents":qexp,
              "solver":z3.get_full_version(),"arithmetic":"exact rational polynomial/SOS coefficient checks"})
        for trial in range(args.trials):
            logs=[0]*4 if trial==0 else [rng.randrange(-10,11) for _ in range(4)]
            scales=[Q(2)**e for e in logs]
            weights=[Q(1) for b in basis]
            for i,b in enumerate(basis):
                for h,e in enumerate(b):
                    weights[i]*=scales[h]**e
            forms=[]
            for a,b in pairs:
                form={}
                def term(m,value): form[m]=form.get(m,Q(0))+value
                term(tuple(2*x for x in basis[a]),weights[a]**2)
                term(tuple(2*x for x in basis[b]),weights[b]**2)
                term(tuple(x+y for x,y in zip(basis[a],basis[b])),-2*weights[a]*weights[b])
                forms.append(form)
            s.push()
            for m in monomials:
                left=z3.Sum([z3.RealVal(str(v))*yy for v,yy in zip(coeff[m],y)])
                terms=[z3.RealVal(str(form[m]))*b for form,b in zip(forms,beta) if m in form]
                s.add(left-z3.Sum(terms)>=0)
            start=utc()
            answer=s.check()
            record={"event":"query","started":start,"stopped":utc(),"trial":trial,
                    "variables":len(y)+len(beta),"assertions":len(s.assertions()),"scale_exponents":logs,
                    "status":str(answer)}
            if answer==z3.sat:
                model=s.model()
                yy=[Q(str(model.eval(v,model_completion=True))) for v in y]
                bb=[Q(str(model.eval(v,model_completion=True))) for v in beta]
                residual={m:sum(v*x for v,x in zip(coeff[m],yy))-sum(form.get(m,Q(0))*b for form,b in zip(forms,bb)) for m in monomials}
                target=sum(a*b for a,b in zip(p,yy))
                assert min(bb)>=0 and min(residual.values())>=0 and target<=-1
                record.update({"separator":yy,"target":target,
                               "squares":[{"a":basis[a],"b":basis[b],"wa":weights[a],"wb":weights[b],"mass":v} for (a,b),v in zip(pairs,bb) if v],
                               "residual_coefficients":[{"power":m,"coefficient":v} for m,v in residual.items() if v],
                               "verification":"exact coefficient decomposition PASS; generic proof/Lean separate"})
                emit(record)
                break
            emit(record)
            s.pop()
        emit({"event":"stop","time_utc":utc()})


if __name__=="__main__":
    main()
