#!/usr/bin/env python3
"""Directed certificate of a seven-dimensional stable space for the12-row cycle.

The21-variable Riccati graph uses all five current coordinates and two
previous coordinates as free variables. Four-step bounds certify the
stable action and inverse quotient. Nonlinear persistence is separate.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import importlib.util
from itertools import combinations
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
path=ROOT/"code/18x6/nondegenerate_cycle/check.py"
spec=importlib.util.spec_from_file_location("older_graph",path)
tools=importlib.util.module_from_spec(spec)
spec.loader.exec_module(tools)
mp,iv=tools.mp,tools.iv
add,sub,mul=tools.old.add,tools.old.sub,tools.old.mul
norm,point,imatrix=tools.norm,tools.point,tools.imatrix


def identity(n):
    return [[iv.mpf(i==j) for j in range(n)] for i in range(n)]


def power(A,k):
    result=identity(len(A))
    for _ in range(k):result=mul(A,result)
    return result


def quantize(A,digits=150):
    return [[Q(mp.nstr(mp.re(A[i,j]),digits)) for j in range(A.cols)] for i in range(A.rows)]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write",action="store_true")
    parser.add_argument("--source",type=Path,default=ROOT/"results/12x6/seed_parameter_six_cycle/interval_certificate.json")
    parser.add_argument("--out",type=Path,default=ROOT/"results/12x6/nondegenerate_cycle")
    args=parser.parse_args()
    started=tools.replay.utc();mp.dps,iv.dps=180,250
    raw=args.source.read_bytes();data=json.loads(raw);assert data["shape"]==[12,6]
    refined,seeds,masses=tools.parameter_box(data,100)
    A=tools.monodromy(seeds,masses,list(map(Q,data["q"])))
    args.out.mkdir(parents=True,exist_ok=True);certificate=args.out/"stable_graph_certificate.json"
    if args.write:
        assert not certificate.exists(),"Preserve frozen certificate; omit --write for replay"
        mid=mp.matrix([[point((tools.old.endpoint(x,False)+tools.old.endpoint(x))/2,mp) for x in row] for row in A])
        eigenvalues,vectors=mp.eig(mid,left=False,right=True)
        stable=[k for k,v in enumerate(eigenvalues) if abs(v)<1]
        assert len(stable)==7
        best=None
        for pair in combinations(range(5,10),2):
            free=list(range(5))+list(pair);dependent=[i for i in range(5,10) if i not in pair]
            V=mp.matrix([[vectors[i,j] for j in stable] for i in free])
            W=mp.matrix([[vectors[i,j] for j in stable] for i in dependent])
            H=W*V**-1
            size=max(sum(abs(x) for x in row) for row in H.tolist())
            if best is None or size<best[0]:best=(size,free,dependent,H)
        _,free,dependent,H=best
        assert max(abs(mp.im(x)) for x in H)<mp.mpf('1e-150')
        H0=quantize(H,160);Hm=mp.matrix([[point(x,mp) for x in row] for row in H0])
        order=free+dependent;P=mp.matrix([[mid[i,j] for j in order] for i in order])
        Gm=P[:7,:7]+P[:7,7:]*Hm;Um=P[7:,7:]-Hm*P[:7,7:]
        DF=mp.matrix(21,21)
        for i in range(3):
            for j in range(7):
                for a in range(3):
                    for b in range(7):
                        DF[7*i+j,7*a+b]=(Um[i,a] if j==b else 0)-(Gm[b,j] if i==a else 0)
        inputs={"free_coordinates":free,"dependent_coordinates":dependent,"stable_dimension":7,
                "H0":H0,"radius":Q(1,10**70),"riccati_preconditioner":quantize(DF**-1),
                "quotient_inverse_preconditioner":quantize(Um**-1),"stable_power":4,"inverse_power":4,
                "parameter_radius_exponent":100,"interval_decimal_digits":250}
    else:
        stored=json.loads(certificate.read_text());inputs=stored["inputs"]
    free,dependent=inputs["free_coordinates"],inputs["dependent_coordinates"]
    assert len(free)==7 and free[:5]==list(range(5)) and len(dependent)==3
    assert sorted(free+dependent)==list(range(10))
    order=free+dependent;P=[[A[i][j] for j in order] for i in order]
    A11=[row[:7] for row in P[:7]];A12=[row[7:] for row in P[:7]]
    A21=[row[:7] for row in P[7:]];A22=[row[7:] for row in P[7:]]
    H0=[list(map(Q,row)) for row in inputs["H0"]];C=[list(map(Q,row)) for row in inputs["riccati_preconditioner"]]
    Cu=[list(map(Q,row)) for row in inputs["quotient_inverse_preconditioner"]];radius=Q(inputs["radius"])
    Hp=imatrix(H0);Hb=[[point(x)+iv.mpf([-1,1])*point(radius) for x in row] for row in H0]
    def G(H):return add(A11,mul(A12,H))
    def U(H):return sub(A22,mul(H,A12))
    Gb,Ub=G(Hb),U(Hb)
    F0=sub(add(A21,mul(A22,Hp)),mul(Hp,G(Hp)))
    DF=[[(Ub[i][a] if j==b else iv.mpf(0))-(Gb[b][j] if i==a else iv.mpf(0))
         for a in range(3) for b in range(7)] for i in range(3) for j in range(7)]
    eta=norm(sub(identity(21),mul(imatrix(C),DF)))
    residual=norm(mul(imatrix(C),[[x] for row in F0 for x in row]))
    assert eta<Q(1,2) and residual+eta*radius<radius
    stable_power=norm(power(Gb,inputs["stable_power"]))
    assert stable_power<Q(1,2)
    eta_u=norm(sub(identity(3),mul(Ub,imatrix(Cu))))
    assert eta_u<Q(1,2)
    inverse_error=norm(imatrix(Cu))*eta_u/(1-eta_u)
    inverse_box=[[point(x)+iv.mpf([-1,1])*point(inverse_error) for x in row] for row in Cu]
    inverse_power=norm(power(inverse_box,inputs["inverse_power"]))
    assert inverse_power<Q(1,2)
    result={"started_utc":started,"stopped_utc":tools.replay.utc(),"shape":[12,6],"period":6,
            "inputs":inputs,"bounds":{"riccati_derivative_norm":eta,"riccati_preconditioned_residual":residual,
            "stable_power_norm":stable_power,"quotient_inverse_residual":eta_u,
            "quotient_inverse_error":inverse_error,"quotient_inverse_power_norm":inverse_power},
            "source_parameter_certificate_sha256":hashlib.sha256(raw).hexdigest(),
            "checker_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            "parameter_and_monodromy_helper_sha256":hashlib.sha256(path.read_bytes()).hexdigest(),
            "mpmath_version":tools.mm.__version__,"interval_decimal_digits":250,
            "conclusion":"Seven stable dimensions and three expanding quotient dimensions; stable projection onto all five current coordinates is surjective",
            "scope":"Directed linear graph/quotient certificate only; nonlinear actual-M persistence and initialization-slice intersection are separate analytic work"}
    if args.write:
        certificate.write_text(json.dumps(tools.encode(result),indent=2)+'\n')
        (args.out/"parameter_certificate.json").write_text(json.dumps(tools.encode(refined),indent=2)+'\n')
    else:assert stored["source_parameter_certificate_sha256"]==result["source_parameter_certificate_sha256"]
    print(json.dumps({k:result[k] for k in ("started_utc","stopped_utc","shape","period","conclusion","scope")}|{"status":"PASS","stable_power":inputs["stable_power"],"inverse_power":inputs["inverse_power"],"both_power_norms_below":"1/2"}),flush=True)


if __name__=="__main__":main()
