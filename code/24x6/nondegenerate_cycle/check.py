#!/usr/bin/env python3
"""Exact finite-field nondegeneracy of the certified BDRS six-cycle.

Every rational operation has invertible denominator modulo a checked prime.
A nonzero det(I-monodromy) in that field proves the rational determinant is
nonzero. Optional 100-digit eigenanalysis is exploratory and stays in .work.
"""
import argparse
import datetime as dt
from fractions import Fraction as Q
import hashlib
import json
from math import isqrt
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="microseconds")


def multiply(A,B,zero):
    return [[sum((a*b for a,b in zip(row,col)),zero) for col in zip(*B)] for row in A]


def determinant_mod(A,p):
    A=[row[:] for row in A]
    out=1
    for j in range(len(A)):
        choices=[i for i in range(j,len(A)) if A[i][j]%p]
        if not choices:
            return 0
        pivot=choices[0]
        if pivot!=j:
            A[pivot],A[j]=A[j],A[pivot]
            out=-out
        d=A[j][j]%p
        out=out*d%p
        inv=pow(d,-1,p)
        for i in range(j+1,len(A)):
            coeff=A[i][j]*inv%p
            A[i]=[(x-coeff*y)%p for x,y in zip(A[i],A[j])]
    return out%p


def phase_jacobians(K,r,c,q,convert,inverse,one,zero):
    n=len(q)
    d=n-1
    def rot(k):
        vec=[q[(j-k)%n] for j in range(n)]
        return [convert(x/vec[-1]) for x in vec]
    out=[]
    for k in range(n):
        prev,cur=rot(k-2),rot(k-1)
        z=[b*b*inverse(a) for a,b in zip(prev,cur)]
        den=[sum((K[i][j]*z[j] for j in range(n)),zero) for i in range(len(r))]
        D=[sum((K[i][j]*r[i]*inverse(den[i]) for i in range(len(r))),zero) for j in range(n)]
        T=[[z[h]*inverse(D[j])*sum((K[i][j]*r[i]*K[i][h]*inverse(den[i])**2
                                    for i in range(len(r))),zero)
             for h in range(n)] for j in range(n)]
        # Log coordinates with final component fixed to zero. State=(current,previous).
        J=[[T[j][h]-T[-1][h] for h in range(d)] for j in range(d)]
        A=[[2*J[i][j] for j in range(d)]+[-J[i][j] for j in range(d)] for i in range(d)]
        A+=[[one if i==j else zero for j in range(d)]+[zero]*d for i in range(d)]
        out.append(A)
    return out


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write",action="store_true")
    ap.add_argument("--eigen-output",type=Path)
    args=ap.parse_args()
    started=utc()
    path=ROOT/"results/24x6/rotating_six_cycle/witness.json"
    witness=json.loads(path.read_text())
    seeds=witness["seed_exponents"]
    q=list(map(Q,witness["q"]))
    r=list(map(Q,witness["r"]))
    c=list(map(Q,witness["c"]))
    K=[[Q(2)**seed[(j-i)%len(seed)] for j in range(6)]
       for seed in seeds for i in range(len(seed))]
    p=65521
    assert p>1 and all(p%d for d in range(2,isqrt(p)+1))
    def convert(x):
        x=Q(x)
        assert x.denominator%p
        return x.numerator*pow(x.denominator,-1,p)%p
    def inv(x):
        assert x%p
        return pow(x%p,-1,p)
    # Work modulo p after every arithmetic operation by means of a tiny field class.
    class F(int):
        def __new__(cls,x): return super().__new__(cls,x%p)
        def __add__(self,x): return F(int(self)+int(x))
        __radd__=__add__
        def __sub__(self,x): return F(int(self)-int(x))
        def __rsub__(self,x): return F(int(x)-int(self))
        def __mul__(self,x): return F(int(self)*int(x))
        __rmul__=__mul__
        def __neg__(self): return F(-int(self))
        def __pow__(self,x): return F(pow(int(self),x,p))
    phases=phase_jacobians([[F(convert(x)) for x in row] for row in K],
        [F(convert(x)) for x in r],[F(convert(x)) for x in c],q,
        lambda x:F(convert(x)),lambda x:F(inv(x)),F(1),F(0))
    dim=10
    mono=[[F(i==j) for j in range(dim)] for i in range(dim)]
    for A in phases:
        mono=multiply(A,mono,F(0))
    det=determinant_mod([[F(i==j)-mono[i][j] for j in range(dim)] for i in range(dim)],p)
    det_mono=determinant_mod(mono,p)
    assert det!=0
    assert det_mono!=0
    certificate={"started":started,"stopped":utc(),"matrix_shape":[24,6],"period":6,
        "state_dimension":dim,"coordinate_order":"current log(q_j/q_5), then previous, j=0..4",
        "prime":p,"prime_trial_division_checked":True,"all_denominators_invertible":True,
        "witness_sha256":hashlib.sha256(path.read_bytes()).hexdigest(),
        "monodromy_mod_prime":mono,"det_I_minus_monodromy_mod_prime":det,
        "det_monodromy_mod_prime":det_mono,
        "conclusion":"rational det(I-D F^6) is nonzero; no multiplier equals1",
        "scope":"exact nondegenerate projective cycle; hyperbolicity/stable-slice reachability separate"}
    out=ROOT/"results/24x6/nondegenerate_cycle/certificate.json"
    if args.write:
        out.parent.mkdir(parents=True,exist_ok=True)
        out.write_text(json.dumps(certificate,indent=2)+"\n")
    else:
        stored=json.loads(out.read_text())
        assert all(stored[k]==v for k,v in certificate.items() if k not in ("started","stopped"))
    print(json.dumps({k:v for k,v in certificate.items() if k!="monodromy_mod_prime"}),flush=True)
    if args.eigen_output:
        from mpmath import mp
        mp.dps=100
        def mconvert(x): return mp.mpf(x.numerator)/x.denominator
        matrices=phase_jacobians([[mconvert(x) for x in row] for row in K],
            [mconvert(x) for x in r],[mconvert(x) for x in c],q,
            mconvert,lambda x:1/x,mp.mpf(1),mp.mpf(0))
        mononum=mp.eye(dim)
        for A in matrices:
            mononum=mp.matrix(A)*mononum
        values,V=mp.eig(mononum,left=False,right=True)
        output={"time_utc":utc(),"dps":mp.dps,"verification":"exploratory eigenanalysis only",
                "multipliers":[{"re":mp.nstr(mp.re(x),90),"im":mp.nstr(mp.im(x),90),"abs":mp.nstr(abs(x),90)} for x in values],
                "monodromy":[[mp.nstr(x,100) for x in row] for row in mononum.tolist()],
                "eigenvectors":[[{"re":mp.nstr(mp.re(x),100),"im":mp.nstr(mp.im(x),100)} for x in row] for row in V.tolist()]}
        args.eigen_output.parent.mkdir(parents=True,exist_ok=True)
        args.eigen_output.write_text(json.dumps(output,indent=2)+"\n")
        print(json.dumps({"exploratory_multiplier_moduli":[mp.nstr(abs(x),25) for x in values]}),flush=True)


if __name__=="__main__":
    main()
