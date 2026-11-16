#!/usr/bin/env python3
"""Exact cubic Stieltjes-family query; no unverified solver verdict is promoted."""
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


def build(z3,period,terms,seed,nonconstant=True):
    assert period>=2 and terms>=1
    solver=z3.SolverFor('QF_NRA')
    solver.set(threads=1,max_memory=2048,timeout=900000,random_seed=seed)
    variables=[]
    def real(name):
        v=z3.Real(name)
        variables.append(v)
        solver.add(v>0)
        return v
    a,rho=real('a'),real('rho')
    b=[real(f'b_{h}') for h in range(terms)]
    poles=[real(f't_{h}') for h in range(terms)]
    products=[real(f'bt_{h}') for h in range(terms)]
    for h in range(terms):
        solver.add(products[h]==b[h]*poles[h])
        if h:
            solver.add(poles[h-1]<=poles[h])
    x=[z3.RealVal(1)]+[real(f'x_{i}') for i in range(1,period)]
    for v in x[1:]:
        solver.add(v>=1)
    inv=[[real(f'inv_{i}_{h}') for h in range(terms)] for i in range(period)]
    V=[real(f'V_{i}') for i in range(period)]
    D=[real(f'D_{i}') for i in range(period)]
    U=[real(f'U_{i}') for i in range(period)]
    W=[real(f'W_{i}') for i in range(period)]
    for i in range(period):
        prev=x[(i-1)%period]
        following=x[(i+1)%period]
        for h in range(terms):
            solver.add(inv[i][h]*(x[i]+poles[h])==1)
        solver.add(V[i]==a+z3.Sum([b[h]*x[i]*inv[i][h] for h in range(terms)]))
        solver.add(D[i]==z3.Sum([products[h]*inv[i][h]**2 for h in range(terms)]))
        solver.add(U[i]==rho*x[i]+following,W[i]==V[i]+rho*prev)
        solver.add((x[i]-prev)*U[i]*D[i]==(following-V[i])*W[i])
    if nonconstant:
        solver.add(z3.Or([v!=1 for v in x[1:]]))
    return solver,dict(variables=variables,a=a,rho=rho,b=b,poles=poles,phases=x)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('runtime',type=Path)
    ap.add_argument('--period',type=int,default=6)
    ap.add_argument('--terms',type=int,default=6)
    ap.add_argument('--seed',type=int,default=21116)
    args=ap.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(3*1024**3,3*1024**3))
    assert not args.runtime.exists()
    args.runtime.mkdir(parents=True)
    source=str(Path(__file__).resolve())
    sources={source:hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    status=args.runtime/'status.json'
    record=dict(stage='waiting_for_audit',started_utc=utc(),source_hashes=sources,
                period=args.period,terms=args.terms,seed=args.seed,pid=os.getpid())
    atomic(status,record)
    gate=args.runtime/'AUDIT_GATE.json'
    while not gate.exists():
        time.sleep(1)
    audit=json.loads(gate.read_text())
    assert audit['status']=='PASS'
    assert all(audit['source_hashes'].get(p)==h for p,h in sources.items())
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    solver,data=build(z3,args.period,args.terms,args.seed)
    record.update(stage='solving',solve_started_utc=utc(),updated_utc=utc(),
                  variables=len(data['variables']),assertions=len(solver.assertions()),
                  query_sha256=hashlib.sha256(solver.sexpr().encode()).hexdigest(),
                  solver='Z3',version=z3.get_full_version(),logic='QF_NRA',threads=1,
                  memory_limit_mb=2048,address_space_limit_mb=3072,
                  scope='Positive Stieltjes scalar family; physical matrix/root/original-start and broader compression bindings require separate verification.')
    atomic(status,record)
    deadline=time.monotonic()+14400
    while time.monotonic()<deadline:
        answer=solver.check()
        record.update(updated_utc=utc(),last_answer=str(answer))
        if answer==z3.unknown:
            record.update(reason_unknown=solver.reason_unknown(),unknown_checks=record.get('unknown_checks',0)+1)
            atomic(status,record)
            if 'timeout' in record['reason_unknown'].lower():
                continue
            record['stage']='UNKNOWN'
        elif answer==z3.unsat:
            record.update(stage='UNSAT_UNVERIFIED',verification='No independently checked proof; no solver proof stored.')
        else:
            model=solver.model()
            assert all(z3.is_true(model.eval(v,model_completion=True)) for v in solver.assertions())
            def export(xs):
                return [{'exact':model.eval(v,model_completion=True).sexpr(),
                         'decimal':model.eval(v,model_completion=True).as_decimal(260)} for v in xs]
            record.update(stage='SAT_CANDIDATE_UNVERIFIED',
                          candidate=dict(a=export([data['a']]),rho=export([data['rho']]),
                                         weights=export(data['b']),poles=export(data['poles']),
                                         phases=export(data['phases'])),
                          verification='Independent actual positive matrix, root and valid original-start certificate required.')
        atomic(args.runtime/'result.json',record)
        atomic(status,record)
        print(json.dumps({k:record[k] for k in ['stage','updated_utc','period','terms','variables','assertions']}),flush=True)
        return
    record.update(stage='budget_finished_UNKNOWN',updated_utc=utc())
    atomic(status,record)


if __name__=='__main__':
    try:
        main()
    except Exception as exc:
        if len(sys.argv)>1:
            directory=Path(sys.argv[1])
            if directory.is_dir():
                path=directory/'status.json'
                try:
                    failed=json.loads(path.read_text())
                except (FileNotFoundError,json.JSONDecodeError):
                    failed={}
                failed.update(stage='ERROR',updated_utc=utc(),error=repr(exc))
                atomic(path,failed)
        raise
