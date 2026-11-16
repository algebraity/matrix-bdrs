#!/usr/bin/env python3
"""One persistent, single-threaded 3x3 QF_NRA search process."""
import argparse
from datetime import datetime,timezone
import hashlib,json,os,resource,sys,time
from pathlib import Path

def utc():return datetime.now(timezone.utc).isoformat()
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def atomic(p,data):
    temp=p.with_name(p.name+'.tmp');temp.write_text(json.dumps(data,indent=2)+'\n');temp.replace(p)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('config',type=Path);ap.add_argument('runtime',type=Path);args=ap.parse_args()
    resource.setrlimit(resource.RLIMIT_AS,(3*1024**3,3*1024**3))
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    from query import build
    initial=json.loads(args.config.read_text());directory=args.runtime/('worker_%02d'%initial['worker']);directory.mkdir()
    status=directory/'status.json';started=utc();attempt=0;deadline=time.monotonic()+14400
    sources={str(Path(__file__)):sha(__file__),str(Path(__file__).with_name('query.py')):sha(Path(__file__).with_name('query.py'))}
    atomic(status,{'stage':'waiting_for_source_audit','started_utc':started,'updated_utc':utc(),'pid':os.getpid(),'worker':initial['worker'],'source_hashes':sources})
    # Twenty actual worker processes can start immediately; solving waits
    # for the independently checked immutable query implementation gate.
    gate=args.runtime/'AUDIT_GATE.json'
    while not gate.exists():time.sleep(1)
    checked=json.loads(gate.read_text());assert checked['status']=='PASS'
    assert all(checked['source_hashes'].get(p)==h for p,h in sources.items())
    while time.monotonic()<deadline:
        cfg=dict(initial);cfg['attempt']=attempt;cfg['seed']=initial['seed']+1009*attempt
        if attempt:
            palette=[4,5,6,8,10,12];cfg['period']=palette[(palette.index(initial['period'])+attempt)%len(palette)]
            for key in ['matrix_exponent','orbit_exponent','mass_floor_exponent']:
                if cfg.get(key) is not None:cfg[key]+=8*attempt
        prefix=directory/('attempt_%03d'%attempt);config_path=prefix.with_suffix('.config.json');atomic(config_path,cfg)
        try:
            solver,data=build(z3,cfg)
            query_digest=hashlib.sha256(solver.sexpr().encode()).hexdigest()
            record={'started_utc':started,'attempt_started_utc':utc(),'updated_utc':utc(),'worker':initial['worker'],'pid':os.getpid(),
                    'attempt':attempt,'stage':'solving','config':cfg,'solver':'Z3','version':z3.get_full_version(),'logic':'QF_NRA',
                    'threads':1,'memory_limit_mb':2048,'address_space_limit_mb':3072,'variables':len(data['variables']),
                    'assertions':len(solver.assertions()),'derived_cut_assertions':data['cut_assertions'],'query_sha256':query_digest,'source_hashes':sources}
            atomic(status,record);unknowns=0
            while time.monotonic()<deadline:
                result=solver.check();record['updated_utc']=utc();record['last_solver_answer']=str(result)
                if result==z3.unknown:
                    unknowns+=1;record['unknown_checks']=unknowns;record['reason_unknown']=solver.reason_unknown();atomic(status,record)
                    if 'timeout' in record['reason_unknown'].lower():continue
                    break
                if result==z3.sat:
                    model=solver.model()
                    assert all(z3.is_true(model.eval(a,model_completion=True)) for a in solver.assertions())
                    def values(xs):return [{'exact':model.eval(x,model_completion=True).sexpr(),'decimal':model.eval(x,model_completion=True).as_decimal(260)} for x in xs]
                    candidate={'kernel':[values(row) for row in data['kernel']],
                               'row_marginals':values(data['row_marginals']),'column_marginals':values(data['column_marginals']),
                               'phases':[values(row) for row in data['phases']]}
                    record['stage']='SAT_CANDIDATE_UNVERIFIED';record['candidate']=candidate
                    record['verification']='Exact solver-model evaluation only; independent root/original-start proof still required'
                else:
                    record['stage']='UNSAT_UNVERIFIED';record['verification']='No independently checked solver proof; no global convergence claim; solver proofs are not stored'
                atomic(prefix.with_suffix('.result.json'),record);atomic(status,record)
                if result==z3.sat:
                    while not (directory/'candidate_reviewed').exists() and time.monotonic()<deadline:time.sleep(2)
                break
            if record['stage']=='solving':
                record['stage']='UNKNOWN';atomic(prefix.with_suffix('.result.json'),record);atomic(status,record)
        except Exception as exc:
            atomic(status,{'stage':'ERROR','updated_utc':utc(),'worker':initial['worker'],'pid':os.getpid(),'attempt':attempt,'error':repr(exc),'config':cfg,'source_hashes':sources})
            raise
        attempt+=1
    old=json.loads(status.read_text());old['stage']='campaign_time_budget_finished';old['updated_utc']=utc();atomic(status,old)

if __name__=='__main__':main()
