#!/usr/bin/env python3
"""Three smaller recurrence-only comparison jobs; existing twenty stay untouched."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import time


def utc():
    return datetime.now(timezone.utc).isoformat()


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def atomic(path, data):
    temp = path.with_name(path.name+'.tmp')
    temp.write_text(json.dumps(data, indent=2)+'\n')
    temp.replace(path)


def worker(runtime, index):
    resource.setrlimit(resource.RLIMIT_AS, (3*1024**3, 3*1024**3))
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    from query import build
    config = json.loads((runtime/f'config_{index}.json').read_text())
    status = runtime/f'worker_{index}.json'
    sources = {str(Path(__file__).resolve()):digest(__file__),
               str(Path(__file__).with_name('query.py').resolve()):digest(Path(__file__).with_name('query.py'))}
    started = utc()
    atomic(status, dict(stage='waiting_for_audit', started_utc=started,
                        worker=index, source_hashes=sources))
    gate = runtime/'AUDIT_GATE.json'
    while not gate.exists():
        time.sleep(1)
    audit = json.loads(gate.read_text())
    assert audit['status']=='PASS'
    assert all(audit['source_hashes'].get(p)==h for p,h in sources.items())
    solver, data = build(z3, config, include_cuts=False)
    assert data['cut_assertions']==0
    record = dict(stage='solving', worker=index, started_utc=started,
                  solve_started_utc=utc(), updated_utc=utc(), config=config,
                  source_hashes=sources, variables=len(data['variables']),
                  assertions=len(solver.assertions()), derived_cut_assertions=0,
                  query_sha256=hashlib.sha256(solver.sexpr().encode()).hexdigest(),
                  solver='Z3', version=z3.get_full_version(), logic='QF_NRA',
                  threads=1, memory_limit_mb=2048, address_space_limit_mb=3072,
                  scope='Recurrence-only comparison; all positive reals in stated gauge/subfamily. No overlap/class/family/pair-product exclusions.')
    atomic(status, record)
    deadline = time.monotonic()+14400
    while time.monotonic()<deadline:
        answer = solver.check()
        record.update(updated_utc=utc(), last_answer=str(answer))
        if answer==z3.unknown:
            record['reason_unknown']=solver.reason_unknown()
            record['unknown_checks']=record.get('unknown_checks',0)+1
            atomic(status,record)
            if 'timeout' in record['reason_unknown'].lower():
                continue
            record['stage']='UNKNOWN'
        elif answer==z3.unsat:
            record.update(stage='UNSAT_UNVERIFIED',verification='No independently checked proof; solver proof is not stored.')
        else:
            model=solver.model()
            assert all(z3.is_true(model.eval(a,model_completion=True)) for a in solver.assertions())
            def values(xs):
                return [{'exact':model.eval(x,model_completion=True).sexpr(),
                         'decimal':model.eval(x,model_completion=True).as_decimal(260)} for x in xs]
            record.update(stage='SAT_CANDIDATE_UNVERIFIED',
                          verification='Independent fixed-data root and actual original-start certificate required.',
                          candidate=dict(kernel=[values(row) for row in data['kernel']],
                                         row_marginals=values(data['row_marginals']),
                                         column_marginals=values(data['column_marginals']),
                                         phases=[values(row) for row in data['phases']]))
        atomic(runtime/f'worker_{index}.result.json',record)
        atomic(status,record)
        return
    record.update(stage='budget_finished_UNKNOWN',updated_utc=utc())
    atomic(status,record)


def supervise(runtime):
    assert not runtime.exists()
    runtime.mkdir(parents=True)
    children=[]
    logs=[]
    try:
        for index,period in enumerate([4,5,6]):
            cfg=dict(worker=index,period=period,family='general',encoding='cleared',
                     seed=701+index*101,uniform_rows=index>0,
                     uniform_columns=index==2,matrix_exponent=None,
                     orbit_exponent=None,mass_floor_exponent=None,slice_ms=900000)
            atomic(runtime/f'config_{index}.json',cfg)
            log=(runtime/f'worker_{index}.stdout.log').open('w')
            logs.append(log)
            env=dict(os.environ)
            env.update(PYTHONDONTWRITEBYTECODE='1',OMP_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1')
            proc=subprocess.Popen([sys.executable,str(Path(__file__).resolve()),str(runtime),'--worker',str(index)],
                                  stdout=log,stderr=subprocess.STDOUT,env=env)
            children.append((index,proc))
        print(json.dumps(dict(event='three_comparison_workers_started',utc=utc())),flush=True)
        while any(p.poll() is None for _,p in children):
            rows=[]
            for index,proc in children:
                try:
                    data=json.loads((runtime/f'worker_{index}.json').read_text())
                except (FileNotFoundError,json.JSONDecodeError):
                    data={}
                rows.append(dict(worker=index,live=proc.poll() is None,exit_code=proc.poll(),stage=data.get('stage','starting')))
            atomic(runtime/'status.json',dict(updated_utc=utc(),actual_live_workers=sum(x['live'] for x in rows),workers=rows))
            time.sleep(2)
    finally:
        for _,proc in children:
            if proc.poll() is None:
                proc.terminate()
        for _,proc in children:
            try:
                proc.wait(timeout=5)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()
        for log in logs:
            log.close()
        final=[]
        for index,proc in children:
            try:
                data=json.loads((runtime/f'worker_{index}.json').read_text())
            except (FileNotFoundError,json.JSONDecodeError):
                data={}
            final.append(dict(worker=index,live=False,exit_code=proc.returncode,stage=data.get('stage','stopped')))
        atomic(runtime/'status.json',dict(updated_utc=utc(),actual_live_workers=0,workers=final))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('runtime',type=Path)
    ap.add_argument('--worker',type=int)
    args=ap.parse_args()
    if args.worker is None:
        supervise(args.runtime)
    else:
        try:
            worker(args.runtime,args.worker)
        except Exception as exc:
            atomic(args.runtime/f'worker_{args.worker}.json',
                   dict(worker=args.worker,stage='ERROR',updated_utc=utc(),error=repr(exc)))
            raise


if __name__=='__main__':
    main()
