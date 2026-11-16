"""Emit the sufficient five-real-variable reciprocal-symmetric2x3 eight-word.

All weak endpoint bounds are retained. No solver check is made by this module.
"""
import argparse
from datetime import datetime,timezone
import hashlib,importlib.util,json
from pathlib import Path

POLYNOMIAL_SHA256='a8b4199be98734001b7cf84c1250215817e037b869e6800a02ec9ac34e006111'


def load_polynomials():
    path=Path(__file__).with_name('polynomials.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest()==POLYNOMIAL_SHA256
    spec=importlib.util.spec_from_file_location('frozen_symmetric_eight_polynomials',path)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module


def build(z3,seed=17):
    module=load_polynomials();T,d,a,q,p=z3.Reals('T d a q p')
    pairs=module.compressed_polynomials(T,d,a,q,p)
    p0,e1,e2,e3=module.eliminate_eta(pairs)
    solver=z3.SolverFor('QF_NRA');solver.set(threads=1,max_memory=2048,random_seed=seed)
    solver.add(d>1,d*a>=1,a<1,d*q>=1,q<=d,d*p>=1,p<=d)
    solver.add(T>2,T*d>d*d+1,p0>0,e1==0,e2==0,e3==0)
    assert len(solver.assertions())==13
    return solver,dict(variables=[T,d,a,q,p],pairs=pairs,p0=p0,eliminants=[e1,e2,e3],eta=-pairs[0][0]/p0)


def degree(z3,expr):
    if z3.is_rational_value(expr):return 0
    if z3.is_const(expr) and expr.decl().kind()==z3.Z3_OP_UNINTERPRETED:
        assert expr.sort().kind()==z3.Z3_REAL_SORT;return 1
    kind=expr.decl().kind()
    if kind==z3.Z3_OP_POWER:
        e=expr.arg(1);assert z3.is_rational_value(e) and e.denominator_as_long()==1
        n=e.numerator_as_long();assert n>=0;return degree(z3,expr.arg(0))*n
    if kind==z3.Z3_OP_MUL:return sum(degree(z3,x) for x in expr.children())
    if kind in [z3.Z3_OP_ADD,z3.Z3_OP_SUB,z3.Z3_OP_UMINUS]:return max(degree(z3,x) for x in expr.children())
    raise ValueError('Nonpolynomial assertion expression: '+str(expr))


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--input',type=Path,required=True);ap.add_argument('--metadata',type=Path,required=True);ap.add_argument('--seed',type=int,default=17);args=ap.parse_args();assert not args.input.exists() and not args.metadata.exists()
    import z3
    solver,data=build(z3,args.seed);raw=solver.sexpr().encode()
    degrees=[max(degree(z3,a.arg(0)),degree(z3,a.arg(1))) for a in solver.assertions()]
    args.input.parent.mkdir(parents=True,exist_ok=True);args.input.write_bytes(raw)
    root=Path(__file__).resolve().parents[3];sources=['proofs/2x3/symmetric_antiperiodic_eight/PROOF.md','proofs/2x3/symmetric_antiperiodic_eight/EMITTER_SPEC.md','code/2x3/symmetric_antiperiodic_eight/polynomials.py','code/2x3/symmetric_antiperiodic_eight/build.py']
    out=dict(recorded_utc=datetime.now(timezone.utc).isoformat(),matrix_shape='2x3',period=8,encoding='compressed_T_eta_eliminated',variables=[str(v) for v in data['variables']],assertions=len(solver.assertions()),assertion_degree_upper_bounds=degrees,max_degree_upper_bound=max(degrees),seed=args.seed,input=str(args.input.resolve()),input_sha256=hashlib.sha256(raw).hexdigest(),strict_domains=['d>1','a<1','T>2','T*d>d*d+1','p0>0'],weak_domains=['d*a>=1','d*q>=1','q<=d','d*p>=1','p<=d'],equations=['g1*p0-g0*p1=0','g2*p0-g0*p2=0','g3*p0-g0*p3=0'],eta_reconstruction='-g0/p0',M_reconstruction='Unique M>1 solving M*M-T*M+1=0',physical_ratios='(1/M,1,M)',column_masses='(eta,1,eta)/(1+2eta)',row_masses='(1/2,1/2)',temporal_word='(1/d,a,q,p,d,1/a,1/q,1/p)',first_original_output='B(q)',source_hashes={n:hashlib.sha256((root/n).read_bytes()).hexdigest() for n in sources},solver_checks=0,scope='Sufficient balanced reciprocal-symmetric2x3 anti-period8 physical-witness family only. SAT requires independent exact/interval actual-phase and original-start certification. UNSAT remains unverified without checked proof and does not classify general2row/3x3 or aperiodic behavior.')
    args.metadata.parent.mkdir(parents=True,exist_ok=True);args.metadata.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':main()
