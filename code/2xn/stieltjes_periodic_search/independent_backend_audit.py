#!/usr/bin/env python3
"""Exact commutative-polynomial roundtrip and backend forwarding audit; no solve."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
import sys


def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,path):
    s=importlib.util.spec_from_file_location(name,path)
    m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def plus(a,b):
    out=dict(a)
    for k,v in b.items():out[k]=out.get(k,F(0))+v
    return {k:v for k,v in out.items() if v}
def times(a,b):
    out={}
    for ka,va in a.items():
        for kb,vb in b.items():
            powers={}
            for k,v in ka+kb:powers[k]=powers.get(k,0)+v
            key=tuple(sorted(powers.items()));out[key]=out.get(key,F(0))+va*vb
    return {k:v for k,v in out.items() if v}


def main():
    started=datetime.now(timezone.utc).isoformat()
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps');import z3
    builder_path=Path('code/2xn/stieltjes_periodic_search/search.py')
    driver_path=Path('code/general/solver_backend_compare.py')
    assert sha(builder_path)=='a1915d4ca64f65caae39904f708995709c463d76f67c0d84c55dce0052cebf88'
    assert sha(driver_path)=='1bfe174113fa389f4822197ed22f1a667110f0d450a87d59f4e795c229077d0d'
    builder=load('backend_audited_builder',builder_path)
    driver=load('backend_audited_driver',driver_path)
    def poly(e):
        if z3.is_rational_value(e):return {():e.as_fraction()} if e.as_fraction() else {}
        if z3.is_int_value(e):return {():F(e.as_long())} if e.as_long() else {}
        op=e.decl().kind()
        if op==z3.Z3_OP_UNINTERPRETED:
            assert e.num_args()==0;return {((str(e),1),):F(1)}
        if op==z3.Z3_OP_ADD:
            out={}
            for c in e.children():out=plus(out,poly(c))
            return out
        if op==z3.Z3_OP_SUB:
            out=poly(e.arg(0))
            for c in e.children()[1:]:out=plus(out,{k:-v for k,v in poly(c).items()})
            return out
        if op==z3.Z3_OP_UMINUS:return {k:-v for k,v in poly(e.arg(0)).items()}
        if op==z3.Z3_OP_MUL:
            out={():F(1)}
            for c in e.children():out=times(out,poly(c))
            return out
        if op==z3.Z3_OP_POWER:
            power=int(str(e.arg(1)));assert power>=0
            out={():F(1)}
            for _ in range(power):out=times(out,poly(e.arg(0)))
            return out
        if op==z3.Z3_OP_TO_REAL:return poly(e.arg(0))
        raise AssertionError(('unsupported arithmetic',e.sexpr()))
    def boolean(e):
        op=e.decl().kind()
        if op in (z3.Z3_OP_AND,z3.Z3_OP_OR,z3.Z3_OP_NOT):
            return (op,tuple(boolean(c) for c in e.children()))
        assert op in (z3.Z3_OP_EQ,z3.Z3_OP_DISTINCT,z3.Z3_OP_LT,z3.Z3_OP_GT,z3.Z3_OP_LE,z3.Z3_OP_GE)
        assert e.num_args()==2
        diff=plus(poly(e.arg(0)),{k:-v for k,v in poly(e.arg(1)).items()})
        return (op,tuple(sorted(diff.items())))
    inputs=[];sources={str(driver_path.resolve()):sha(driver_path)}
    for period in (6,7):
        query=Path(f'.work/backend-queries-20261116-1416/p{period}n3.smt2')
        raw=query.read_bytes();sources[str(query.resolve())]=hashlib.sha256(raw).hexdigest()
        parsed=z3.parse_smt2_string(raw.decode())
        original,_=builder.build(z3,period,3,17)
        assert len(original.assertions())==len(parsed)
        assert all(a.sexpr()==b.sexpr() for a,b in zip(original.assertions(),parsed))
        assert all(boolean(a)==boolean(b) for a,b in zip(original.assertions(),parsed))
        forwarded=[]
        for backend in ('default_smt','smt_no_elimination','native_nlsat'):
            solver=driver.make_solver(z3,parsed,backend,17)
            assert all(a.eq(b) for a,b in zip(parsed,solver.assertions()))
            forwarded.append(backend)
        inputs.append(dict(period=period,terms=3,assertions=len(parsed),
            assertion_serializations_identical=True,commutative_polynomials_identical=True,
            backends_forwarding_exact_AST=forwarded,query_sha256=sources[str(query.resolve())]))
    runtimes=[Path('.work')/f'two-row-backend-{s}-20261116-1420' for s in
              ('p6-default','p6-noelim','p6-native','p7-native')]
    for directory in runtimes:
        state=json.loads((directory/'status.json').read_text())
        assert state['stage']=='waiting_for_audit'
        for p,h in state['source_hashes'].items():assert sources[p]==h==sha(p)
    result=dict(status='PASS',started_utc=started,
        stopped_utc=datetime.now(timezone.utc).isoformat(),source_hashes=sources,
        checker_sha256=sha(__file__),builder_sha256=sha(builder_path),
        waiting_workers=4,inputs=inputs,solver_checks_run=0,
        scope='Full backend source review and exact polynomial/AST input forwarding audit. '
              'No solver search, physical orbit or proof-checked UNSAT claim.')
    out=Path('results/2xn/stieltjes_periodic_search/AGENT4_BACKEND_PRELAUNCH.json')
    assert not out.exists();out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
