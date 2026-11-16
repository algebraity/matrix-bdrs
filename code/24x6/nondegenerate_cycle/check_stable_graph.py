#!/usr/bin/env python3
"""Directed-interval certificate of a transverse 5D stable tangent graph.

Reconstructs the exact rational monodromy from the frozen witness. A small
Riccati box is validated by a preconditioned contraction. On its unique
root graph the forward action contracts, and the complementary inverse
contracts after twelve steps. This proves hyperbolicity and transversality
of the linear stable space, not the nonlinear stable-manifold theorem.
"""
import argparse
from fractions import Fraction as Q
import importlib.util
import json
from pathlib import Path
from mpmath import mp,iv
import mpmath

ROOT=Path(__file__).resolve().parents[3]
spec=importlib.util.spec_from_file_location("cycle_nondegeneracy",Path(__file__).with_name("check.py"))
core=importlib.util.module_from_spec(spec)
spec.loader.exec_module(core)


def add(A,B): return [[a+b for a,b in zip(x,y)] for x,y in zip(A,B)]
def sub(A,B): return [[a-b for a,b in zip(x,y)] for x,y in zip(A,B)]
def mul(A,B): return core.multiply(A,B,iv.mpf(0))
def block(A,i,j): return [row[j:j+5] for row in A[i:i+5]]


def endpoint(x,upper=True):
    sign,man,exp,bits=x._mpi_[int(upper)]
    value=Q(man)*(Q(2)**exp)
    return -value if sign else value


def norm_upper(A):
    return max(endpoint(sum((abs(x) for x in row),iv.mpf(0))) for row in A)


def enc(x):
    if isinstance(x,Q): return str(x)
    if isinstance(x,list): return [enc(v) for v in x]
    if isinstance(x,dict): return {k:enc(v) for k,v in x.items()}
    return x


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write",action="store_true")
    ap.add_argument("--guidance",type=Path,default=ROOT/".work/stability/24x6-stable-H100.json")
    args=ap.parse_args()
    started=core.utc()
    witness_path=ROOT/"results/24x6/rotating_six_cycle/witness.json"
    w=json.loads(witness_path.read_text())
    seeds=w["seed_exponents"]
    K=[[Q(2)**seed[(j-i)%len(seed)] for j in range(6)] for seed in seeds for i in range(len(seed))]
    phases=core.phase_jacobians(K,list(map(Q,w["r"])),list(map(Q,w["c"])),list(map(Q,w["q"])),Q,lambda x:1/x,Q(1),Q(0))
    mono=[[Q(i==j) for j in range(10)] for i in range(10)]
    for A in phases:
        mono=core.multiply(A,mono,Q(0))
    print(json.dumps({"time_utc":core.utc(),"event":"exact rational 10x10 monodromy reconstructed"}),flush=True)
    certificate_path=ROOT/"results/24x6/nondegenerate_cycle/stable_graph_certificate.json"
    if args.write:
        mp.dps=100
        H0=[[Q(x) for x in row] for row in json.loads(args.guidance.read_text())]
        def mf(q): return mp.mpf(q.numerator)/q.denominator
        Am=mp.matrix([[mf(x) for x in row] for row in mono])
        Hm=mp.matrix([[mf(x) for x in row] for row in H0])
        Gm=Am[:5,:5]+Am[:5,5:]*Hm
        Um=Am[5:,5:]-Hm*Am[:5,5:]
        derivative=mp.matrix(25,25)
        for i in range(5):
            for j in range(5):
                for a in range(5):
                    for b in range(5):
                        derivative[5*i+j,5*a+b]=(Um[i,a] if j==b else 0)-(Gm[b,j] if i==a else 0)
        def quantize(A): return [[Q(mp.nstr(x,90)) for x in row] for row in A.tolist()]
        C=quantize(derivative**-1)
        Cu=quantize(Um**-1)
        radius=Q(1,10**60)
        inputs={"H0":H0,"radius":radius,"riccati_preconditioner":C,"quotient_inverse_preconditioner":Cu,
                "interval_dps":120,"inverse_power":12}
    else:
        stored=json.loads(certificate_path.read_text())
        inputs=stored["inputs"]
        H0=[[Q(x) for x in row] for row in inputs["H0"]]
        C=[[Q(x) for x in row] for row in inputs["riccati_preconditioner"]]
        Cu=[[Q(x) for x in row] for row in inputs["quotient_inverse_preconditioner"]]
        radius=Q(inputs["radius"])
    iv.dps=inputs["interval_dps"]
    def iq(q):
        q=Q(q)
        return iv.mpf(q.numerator)/q.denominator
    def imat(A): return [[iq(x) for x in row] for row in A]
    A=imat(mono)
    A11,A12,A21,A22=block(A,0,0),block(A,0,5),block(A,5,0),block(A,5,5)
    Hpoint=imat(H0)
    Hbox=[[iq(x)+iv.mpf([-1,1])*iq(radius) for x in row] for row in H0]
    def G(H): return add(A11,mul(A12,H))
    def U(H): return sub(A22,mul(H,A12))
    Gb,Ub=G(Hbox),U(Hbox)
    F0=sub(add(A21,mul(A22,Hpoint)),mul(Hpoint,G(Hpoint)))
    derivative=[[iv.mpf(0) for _ in range(25)] for _ in range(25)]
    for i in range(5):
        for j in range(5):
            for a in range(5):
                for b in range(5):
                    derivative[5*i+j][5*a+b]=(Ub[i][a] if j==b else iv.mpf(0))-(Gb[b][j] if i==a else iv.mpf(0))
    identity=[[iv.mpf(i==j) for j in range(25)] for i in range(25)]
    error=sub(identity,mul(imat(C),derivative))
    eta=norm_upper(error)
    residual=norm_upper(mul(imat(C),[[x] for row in F0 for x in row]))
    assert 0<=eta<Q(1,2) and residual+eta*radius<radius
    stable_norm=norm_upper(Gb)
    assert stable_norm<Q(1,20)
    # Certify an enclosure of U^-1 using a Neumann-series residual bound.
    id5=[[iv.mpf(i==j) for j in range(5)] for i in range(5)]
    eta_u=norm_upper(sub(id5,mul(Ub,imat(Cu))))
    c_norm=norm_upper(imat(Cu))
    assert 0<=eta_u<Q(1,2)
    inverse_error=c_norm*eta_u/(1-eta_u)
    inverse_box=[[iq(x)+iv.mpf([-1,1])*iq(inverse_error) for x in row] for row in Cu]
    power=id5
    for k in range(inputs["inverse_power"]):
        power=mul(inverse_box,power)
    inverse_power_norm=norm_upper(power)
    assert inverse_power_norm<Q(1,2)
    bounds={"krawczyk_derivative_norm_upper":eta,"preconditioned_residual_norm_upper":residual,
            "selfmap_radius_upper":residual+eta*radius,
            "stable_forward_norm_upper":stable_norm,
            "quotient_inverse_residual_upper":eta_u,
            "quotient_inverse_error_upper":inverse_error,
            "quotient_inverse_power_norm_upper":inverse_power_norm}
    result={"started":started,"stopped":core.utc(),"inputs":inputs,"bounds":bounds,
            "directed_interval_implementation":f"mpmath.iv {mpmath.__version__}, 120 decimal digits",
            "matrix_shape":[24,6],"period":6,"graph_dimension":5,
            "witness_sha256":core.hashlib.sha256(witness_path.read_bytes()).hexdigest(),
            "verification":"interval contraction and linear hyperbolicity PASS; analytic nonlinear persistence/transversality bridge separate",
            "conclusion":"unique real stable graph previous=H*current in box; stable projection onto current is identity; five stable and five unstable modes"}
    if args.write:
        certificate_path.write_text(json.dumps(enc(result),indent=2)+"\n")
    else:
        assert stored["witness_sha256"]==result["witness_sha256"]
    print(json.dumps({"time_utc":core.utc(),"result":"PASS","stable_norm_below":"1/20" if stable_norm<Q(1,20) else "1",
                      "inverse_power_norm_below":"1/2" if inverse_power_norm<Q(1,2) else "1",
                      "radius":str(radius),"dps":iv.dps}),flush=True)


if __name__=="__main__":
    main()
