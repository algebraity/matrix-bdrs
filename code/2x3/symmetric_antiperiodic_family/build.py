"""Emit the four-real-variable sufficient symmetric 2x3 period-six model.

Uses the frozen compressed reciprocal-pair arithmetic. Never calls check().
"""
import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
from pathlib import Path


POLYNOMIAL_SHA256 = 'f6d1f9e553d8fa7730affbbab7c1e9e15e1f85cce99f9ce910ceb75bd0af7fad'


def load_polynomials():
    path = Path(__file__).with_name('polynomials.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest() == POLYNOMIAL_SHA256
    spec = importlib.util.spec_from_file_location('frozen_symmetric_query_polynomials', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def build(z3, seed=17):
    module = load_polynomials()
    T, b, c, d = z3.Reals('T b c d')
    pairs = module.compressed_polynomials(T, b, c, d)
    p0, e1, e2 = module.eliminate_eta(pairs)
    solver = z3.SolverFor('QF_NRA')
    solver.set(threads=1, max_memory=2048, random_seed=seed)
    solver.add(T > 2, b > 1, c > b, d > c, T*d > d*d+1)
    solver.add(p0 > 0, e1 == 0, e2 == 0)
    solver.add(d < b*b*c)
    assert len(solver.assertions()) == 9
    return solver, dict(variables=[T,b,c,d], pairs=pairs, p0=p0,
                        eliminants=[e1,e2], eta=-pairs[0][0]/p0)


def degree(z3, expr):
    if z3.is_rational_value(expr):
        return 0
    if z3.is_const(expr) and expr.decl().kind() == z3.Z3_OP_UNINTERPRETED:
        assert expr.sort().kind() == z3.Z3_REAL_SORT
        return 1
    kind = expr.decl().kind()
    if kind == z3.Z3_OP_POWER:
        exponent = expr.arg(1)
        assert z3.is_rational_value(exponent) and exponent.denominator_as_long() == 1
        n = exponent.numerator_as_long()
        assert n >= 0
        return degree(z3, expr.arg(0))*n
    if kind == z3.Z3_OP_MUL:
        return sum(degree(z3,x) for x in expr.children())
    if kind in [z3.Z3_OP_ADD,z3.Z3_OP_SUB,z3.Z3_OP_UMINUS]:
        return max(degree(z3,x) for x in expr.children())
    raise ValueError('Nonpolynomial assertion expression: '+str(expr))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--input',type=Path,required=True)
    ap.add_argument('--metadata',type=Path,required=True)
    ap.add_argument('--seed',type=int,default=17)
    args=ap.parse_args()
    assert not args.input.exists() and not args.metadata.exists()
    import z3
    solver,data=build(z3,args.seed)
    raw=solver.sexpr().encode()
    degrees=[max(degree(z3,a.arg(0)),degree(z3,a.arg(1))) for a in solver.assertions()]
    args.input.parent.mkdir(parents=True,exist_ok=True)
    args.input.write_bytes(raw)
    root=Path(__file__).resolve().parents[3]
    sources=['proofs/2x3/symmetric_antiperiodic_family/PROOF.md',
             'proofs/2x3/symmetric_antiperiodic_family/EMITTER_SPEC.md',
             'code/2x3/symmetric_antiperiodic_family/polynomials.py',
             'code/2x3/symmetric_antiperiodic_family/build.py']
    metadata=dict(recorded_utc=datetime.now(timezone.utc).isoformat(),
                  matrix_shape='2x3',period=6,encoding='compressed_T_eta_eliminated',
                  variables=[str(v) for v in data['variables']],assertions=len(solver.assertions()),
                  assertion_degree_upper_bounds=degrees,max_degree_upper_bound=max(degrees),
                  seed=args.seed,input=str(args.input.resolve()),
                  input_sha256=hashlib.sha256(raw).hexdigest(),
                  strict_domain=['T>2','1<b<c<d','T*d>d*d+1','p0>0'],
                  equations=['g1*p0-g0*p1=0','g2*p0-g0*p2=0'],
                  extra_necessary_cuts=['d<b*b*c'],
                  eta_reconstruction='-g0/p0',
                  M_reconstruction='Unique M>1 with M*M-T*M+1=0',
                  physical_ratios='(1/M,1,M)',column_masses='(eta,1,eta)/(1+2eta)',
                  row_masses='(1/2,1/2)',temporal_word='(1/d,1/b,c,d,b,1/c)',
                  source_hashes={n:hashlib.sha256((root/n).read_bytes()).hexdigest() for n in sources},
                  solver_checks=0,
                  scope='Sufficient physical-witness family only. SAT needs independent exact/interval actual-phase and original-start certification. UNSAT remains unverified without checked proof and covers only this balanced symmetric family, never all two-row matrices.')
    args.metadata.parent.mkdir(parents=True,exist_ok=True)
    args.metadata.write_text(json.dumps(metadata,indent=2)+'\n')
    print(json.dumps({k:v for k,v in metadata.items() if k!='source_hashes'}))


if __name__=='__main__':
    main()
