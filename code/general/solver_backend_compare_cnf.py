#!/usr/bin/env python3
"""CNF-enabled native NLSAT on an immutable exact-real input."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import resource
import sys
import time


def utc():
    return datetime.now(timezone.utc).isoformat()


def atomic(path,data):
    temp=path.with_name(path.name+'.tmp')
    temp.write_text(json.dumps(data,indent=2)+'\n')
    temp.replace(path)


def make_solver(z3,assertions,backend,seed):
    if backend in ('default_smt','smt_no_elimination'):
        solver=z3.SolverFor('QF_NRA')
        solver.set(threads=1,max_memory=2048,timeout=900000,
                   random_seed=seed)
        if backend=='smt_no_elimination':
            solver.set(solve_eqs=False)
    else:
        assert backend=='native_nlsat_cnf'
        solver=z3.Then(z3.Tactic('simplify'),z3.Tactic('propagate-values'),z3.Tactic('tseitin-cnf'),
                       z3.With(z3.Tactic('nlsat'),inline_vars=False,
                               seed=seed,max_memory=2048)).solver()
        solver.set(timeout=900000)
    solver.add(*assertions)
    assert len(solver.assertions())==len(assertions)
    assert all(a.eq(b) for a,b in zip(assertions,solver.assertions()))
    return solver


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('runtime',type=Path)
    ap.add_argument('query',type=Path)
    ap.add_argument('--backend',choices=['default_smt','smt_no_elimination','native_nlsat_cnf'],required=True)
    ap.add_argument('--seed',type=int,default=17)
    args=ap.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(3*1024**3,3*1024**3))
    assert not args.runtime.exists()
    args.runtime.mkdir(parents=True)
    raw=args.query.read_bytes()
    sources={str(Path(__file__).resolve()):hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
             str(args.query.resolve()):hashlib.sha256(raw).hexdigest()}
    status=args.runtime/'status.json'
    record=dict(stage='waiting_for_audit',started_utc=utc(),pid=os.getpid(),
                backend=args.backend,seed=args.seed,source_hashes=sources)
    atomic(status,record)
    gate=args.runtime/'AUDIT_GATE.json'
    while not gate.exists():
        time.sleep(1)
    audit=json.loads(gate.read_text())
    assert audit['status']=='PASS'
    assert all(audit['source_hashes'].get(p)==h for p,h in sources.items())
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    assertions=z3.parse_smt2_string(raw.decode('utf-8'))
    solver=make_solver(z3,assertions,args.backend,args.seed)
    assertion_digest=hashlib.sha256('\n'.join(v.sexpr() for v in assertions).encode()).hexdigest()
    record.update(stage='solving',solve_started_utc=utc(),updated_utc=utc(),
                  solver='Z3',version=z3.get_full_version(),assertions=len(assertions),
                  tactic_pipeline='simplify;propagate-values;tseitin-cnf;nlsat(inline_vars=False)',
                  assertion_digest=assertion_digest,forwarded_assertions_identical=True,
                  threads=1,core_memory_limit_mb=2048,address_space_limit_mb=3072,
                  scope='Exact immutable input query and stated backend only; no proof-checked solver result or physical orbit certificate.')
    atomic(status,record)
    deadline=time.monotonic()+14400
    while time.monotonic()<deadline:
        result=solver.check()
        record.update(updated_utc=utc(),last_answer=str(result))
        if result==z3.unknown:
            record.update(reason_unknown=solver.reason_unknown(),unknown_checks=record.get('unknown_checks',0)+1)
            atomic(status,record)
            if 'timeout' in record['reason_unknown'].lower():
                continue
            record['stage']='UNKNOWN'
        elif result==z3.unsat:
            record.update(stage='UNSAT_UNVERIFIED',verification='No independently checked proof; solver proofs are not stored.')
        else:
            model=solver.model()
            assert all(z3.is_true(model.eval(v,model_completion=True)) for v in assertions)
            values={}
            for decl in model.decls():
                if decl.arity()==0:
                    value=model.eval(decl(),model_completion=True)
                    item={'exact':value.sexpr()}
                    if z3.is_rational_value(value) or z3.is_algebraic_value(value):
                        item['decimal']=value.as_decimal(260)
                    values[decl.name()]=item
            record.update(stage='SAT_CANDIDATE_UNVERIFIED',candidate_assignments=values,
                          verification='Exact model evaluation only; independent physical-model/root/original-start certification required.')
        atomic(args.runtime/'result.json',record)
        atomic(status,record)
        print(json.dumps({k:record[k] for k in ['stage','updated_utc','backend','assertions']}),flush=True)
        return
    record.update(stage='budget_finished_UNKNOWN',updated_utc=utc())
    atomic(status,record)


if __name__=='__main__':
    try:
        main()
    except Exception as exc:
        if len(sys.argv)>1:
            runtime=Path(sys.argv[1])
            if runtime.is_dir():
                path=runtime/'status.json'
                try:
                    failed=json.loads(path.read_text())
                except (FileNotFoundError,json.JSONDecodeError):
                    failed={}
                failed.update(stage='ERROR',updated_utc=utc(),error=repr(exc))
                atomic(path,failed)
        raise
