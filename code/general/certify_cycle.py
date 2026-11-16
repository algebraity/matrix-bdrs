#!/usr/bin/env python3
"""Reconstruct and certify a rational rotating BDRS candidate independently.

The required candidate contains only integer seed/q exponents; saved weights
are ignored. The verifier independently solves B*w=p and checks eight actual
BDRS updates, an exact return up to auxiliary gauge, and Krawczyk inclusion.
It stores only small interval/witness certificates, never SMT proof objects.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys
from reduce_cycle import dot, invert
from rotating_search import encode, rotate, utc


def mv(A,x):
    return [dot(row,x) for row in A]


def update(X,vprev,r,c):
    u = [ri/dot(row,vprev) for ri,row in zip(r,X)]
    v = [cj/sum((X[i][j]*u[i] for i in range(len(r))),Q(0))
         for j,cj in enumerate(c)]
    return [[u[i]*X[i][j]*v[j] for j in range(len(c))]
            for i in range(len(r))],v


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("candidate",type=Path)
    ap.add_argument("--rows",type=int,required=True)
    ap.add_argument("--out",type=Path,required=True)
    ap.add_argument("--crossratio",action="store_true")
    ap.add_argument("--z3-path",type=Path,default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args=ap.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    ledger=args.out/"VERIFICATION_EVENTS.md"
    if not ledger.exists():
        ledger.write_text("# Exact verification events\n\nUTC timestamps; rational arithmetic throughout.\n")
    def event(message):
        stamp=utc()
        with ledger.open("a") as out:
            out.write(f"\n* {stamp}: {message}.\n")
        print(json.dumps({"time_utc":stamp,"event":message}),flush=True)
    started=utc()
    source_text=args.candidate.read_text()
    try:
        single=json.loads(source_text)
        data=[single] if isinstance(single,dict) else single
    except json.JSONDecodeError:
        data=[json.loads(x) for x in source_text.splitlines()]
    candidate=next(x for x in data if x.get("event")=="candidate" and x.get("rows")==args.rows)
    seeds=candidate["seeds"]
    n=len(candidate["q_exponents"])
    m=sum(map(len,seeds))
    assert m==args.rows and len(seeds)==n
    assert all(n%len(seed)==0 for seed in seeds)
    base=Q(candidate.get("base","2"))
    assert base>0 and base!=1
    q=[base**e for e in candidate["q_exponents"]]
    assert all(rotate(q,k)!=q for k in range(1,n))
    d,e=rotate(q,-1),rotate(q,-2)
    z=[a*a/b for a,b in zip(d,e)]
    ratio=[a/b for a,b in zip(z,q)]
    alpha=sum(ratio)/n
    p=[x/(n*alpha) for x in ratio]
    row_blocks=[(l,i) for l,seed in enumerate(seeds) for i in range(len(seed))]
    K=[[base**seeds[l][(j-i)%len(seeds[l])] for j in range(n)] for l,i in row_blocks]
    den=mv(K,z)
    B=[[sum((K[t][j]*z[j]/den[t] for t,(ll,_) in enumerate(row_blocks) if ll==l),Q(0))/len(seed)
        for l,seed in enumerate(seeds)] for j in range(n)]
    assert all(sum(B[j][l] for j in range(n))==1 for l in range(n))
    C=invert(B)
    w=mv(C,p)
    assert min(w)>0 and sum(w)==1 and mv(B,w)==p
    assert all(sum(C[i][k]*B[k][j] for k in range(n))==(i==j)
               for i in range(n) for j in range(n))
    event(f"independently reconstructed {m}x{n} K and B from integer seeds; rational B*w=p, positive weights, total mass1, and inverse checked")
    r=[w[l]/len(seeds[l]) for l,i in row_blocks]
    c=[Q(1,n)]*n
    M=[[row[j]*d[j] for j in range(n)] for row in K]
    vinit=[a/b for a,b in zip(d,e)]
    assert min(r)>0 and sum(r)==sum(c)==1
    assert all(v>0 for row in M for v in row) and min(vinit)>0
    # The rotations permute rows within each block of size dividing n.
    def perm(k,t):
        l,i=row_blocks[t]
        return row_blocks.index((l,(i-k)%len(seeds[l])))
    assert all(K[t][(j+k)%n]==K[perm(k,t)][j]
               for k in range(n) for t in range(m) for j in range(n))
    assert all(r[perm(k,t)]==r[t] for k in range(n) for t in range(m))
    phases=[]
    for k in range(n):
        kz=mv(K,rotate(z,k))
        kq=rotate(q,k)
        Y=[[alpha*r[t]*K[t][j]*kq[j]/kz[t] for j in range(n)] for t in range(m)]
        assert all(sum(Y[t][j] for t in range(m))==c[j] for j in range(n))
        phases.append(Y)
    assert all(phases[i]!=phases[j] for i in range(n) for j in range(i))
    event("all row-rotation identities, row-mass invariance, exact column marginals, and six distinct phases checked")
    X,v=M,vinit
    saved=[]
    for k in range(n+2):
        X,v=update(X,v,r,c)
        expected_v=[alpha**(k+1)*a/b for a,b in zip(rotate(q,k),rotate(q,k-1))]
        assert X==phases[k%n] and v==expected_v
        saved.append((X,v))
        event(f"original BDRS step{k}: exact X^{k+1}=Y_{k%n} and auxiliary gauge alpha^{k+1} verified")
    assert saved[n][0]==saved[0][0]
    assert saved[n][1]==[alpha**n*x for x in saved[0][1]]
    row_errors=[max(abs(sum(row)-ri) for row,ri in zip(Y,r)) for Y in phases]
    assert min(row_errors)>0 and len(set(row_errors))==1
    event("exact finite return of matrix and scalar return of auxiliary variable checked; common row error strictly positive")
    denom=10**18
    lower=[Q(int(x*denom),denom) for x in w]
    upper=[x+Q(1,denom) for x in lower]
    assert all(0<lo<x<hi for lo,x,hi in zip(lower,w,upper))
    interval={"system":"F(w)=B*w-p; fixed seed blocks and orbit directions",
              "arithmetic":"unbounded exact rational intervals; no rounding",
              "center":w,"lower":lower,"upper":upper,"inverse_jacobian":C,
              "residual":[Q(0)]*n,"jacobian_interval":"[B,B]",
              "krawczyk_image_lower":w,"krawczyk_image_upper":w,
              "identity_CB":True,"strict_interior":True}
    event("rational interval Krawczyk image is the exact singleton w, strictly inside positive 18-decimal endpoint box")
    sys.path.insert(0,str(args.z3_path))
    import z3
    s=z3.SolverFor("QF_LRA")
    unknowns=[z3.Real(f"mass_{j}") for j in range(n)]
    for j in range(n):
        s.add(z3.Sum([z3.RealVal(str(B[j][l]))*unknowns[l] for l in range(n)])==z3.RealVal(str(p[j])))
    for l in range(n):
        s.add(unknowns[l]>z3.RealVal(str(lower[l])),unknowns[l]<z3.RealVal(str(upper[l])))
    solver_start=utc()
    result=s.check()
    assert result==z3.sat
    model=s.model()
    assert [Q(str(model.eval(x))) for x in unknowns]==w
    solver={"name":"Z3","version":z3.get_full_version(),"logic":"QF_LRA",
            "started":solver_start,"stopped":utc(),"variables":n,
            "assertions":len(s.assertions()),"status":"SAT",
            "exact_model_equals_reconstructed_weights":True}
    event("Z3 exact structured mass query SAT; model matches independent rational/Krawczyk certificate")
    witness={"matrix_size":[m,n],"period":n,"seed_exponents":seeds,
             "q_exponents":candidate["q_exponents"],"q":q,"z":z,"alpha":alpha,
             "B":B,"p":p,"w":w,"row_blocks":row_blocks,
             "r":r,"c":c,"initial_column_factor":d,"initial_v":vinit,
             "K_formula":"K[(l,i),j]=2^seed_exponents[l][(j-i)%len(seed_exponents[l])]",
             "M_formula":"M[t,j]=K[t,j]*initial_column_factor[j]",
             "row_error":row_errors[0],"phase_entry_0_0":[Y[0][0] for Y in phases],
             "source":"New block-exchange reduction of Ma Sept2026 36x6 witness; exact data in this certificate"}
    if base!=2:
        witness["seed_base"]=base
        witness["K_formula"]="K[(l,i),j]=seed_base^seed_exponents[l][(j-i)%len(seed_exponents[l])]"
    if args.crossratio:
        assert base>1
        exponent_rows=[[seeds[l][(j-i)%len(seeds[l])] for j in range(n)] for l,i in row_blocks]
        exponent=max(max(row[j]-row[h] for row in exponent_rows)-min(row[j]-row[h] for row in exponent_rows)
                     for j in range(n) for h in range(n))
        witness["largest_crossratio_exponent"]=exponent
        witness["largest_crossratio"]=base**exponent
        event(f"exact maximum cross-ratio checked as base^{exponent}; column/row diagonal factors cancel")
    summary={"started":started,"stopped":utc(),"matrix_size":[m,n],"period":n,
             "solver":solver,"arithmetic":"exact unbounded rational",
             "original_steps_checked":n+2,"phase_count":n,
             "finite_return_with_scalar_auxiliary":True,"interval_krawczyk":"PASS",
             "verification":"exact SAT/original-algorithm/Krawczyk PASS; Lean certification separately required",
             "candidate_source_sha256":hashlib.sha256(args.candidate.read_bytes()).hexdigest()}
    for name,obj in [("witness.json",witness),("interval_certificate.json",interval),("exact_check.json",summary)]:
        (args.out/name).write_text(json.dumps(encode(obj),indent=2)+"\n")
    event("wrote exact witness, rational interval certificate, and timestamped summary; formal semantic certification remains separate")
    print(json.dumps(encode(summary)),flush=True)


if __name__=="__main__":
    main()
