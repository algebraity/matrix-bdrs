#!/usr/bin/env python3
"""Own twenty additional SMT children; never signal unrelated processes."""
import argparse
from datetime import datetime,timezone
import hashlib,json,os,subprocess,sys,time
from pathlib import Path

def utc():return datetime.now(timezone.utc).isoformat()
def atomic(p,data):
    temp=p.with_name(p.name+'.tmp');temp.write_text(json.dumps(data,indent=2)+'\n');temp.replace(p)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('runtime',type=Path);args=ap.parse_args()
    assert not args.runtime.exists();args.runtime.mkdir(parents=True);configs=args.runtime/'configs';configs.mkdir()
    periods=[4]*4+[5]*4+[6]*10+[8,12]
    family={3,7,14,15,16};uniform_both={2,6,13,14};uniform_rows={2,6,13,14,16,17}
    children=[];logs=[];previous={}
    try:
        for i,p in enumerate(periods):
            cfg={'worker':i,'period':p,'family':'column_dominant' if i in family else 'general',
                 'encoding':['cubic','cleared','factored'][i%3],'seed':17+101*i,
                 'uniform_rows':i in uniform_rows,'uniform_columns':i in uniform_both,
                 'matrix_exponent':16 if i in {1,5,11} else 32 if i==12 else None,
                 'orbit_exponent':32 if i in {1,5,11} else 64 if i==12 else None,
                 'mass_floor_exponent':64 if i in {1,5,11} else 96 if i==12 else None,
                 'rank_two':i==17,'pair_product_cuts':i in {4,8,11,13,15,18},'slice_ms':900000}
            path=configs/('%02d.json'%i);atomic(path,cfg)
            log=(args.runtime/('worker_%02d.stdout.log'%i)).open('w');logs.append(log)
            env=dict(os.environ);env.update({'PYTHONDONTWRITEBYTECODE':'1','OMP_NUM_THREADS':'1','OPENBLAS_NUM_THREADS':'1','MKL_NUM_THREADS':'1'})
            proc=subprocess.Popen([sys.executable,'code/3x3/periodic_smt_campaign/worker.py',str(path),str(args.runtime)],stdout=log,stderr=subprocess.STDOUT,env=env)
            children.append((i,proc))
        print(json.dumps({'event':'twenty_workers_started','utc':utc(),'workers':[{'worker':i,'pid':p.pid} for i,p in children],'stage':'awaiting immutable source audit before solve'}),flush=True)
        while any(p.poll() is None for _,p in children):
            rows=[]
            for i,p in children:
                path=args.runtime/('worker_%02d/status.json'%i)
                try:s=json.loads(path.read_text())
                except (FileNotFoundError,json.JSONDecodeError):s={}
                stage=s.get('stage','starting');rows.append({'worker':i,'pid':p.pid,'live':p.poll() is None,'exit_code':p.poll(),'stage':stage,'updated_utc':s.get('updated_utc'),'attempt':s.get('attempt'),'period':s.get('config',{}).get('period')})
                if previous.get(i)!=stage:
                    print(json.dumps({'event':'worker_stage','worker':i,'stage':stage,'utc':utc()}),flush=True);previous[i]=stage
            atomic(args.runtime/'status.json',{'updated_utc':utc(),'requested_additional_search_workers':20,'actual_live_workers':sum(x['live'] for x in rows),'workers':rows,'scope':'Exploratory exact3x3 QF_NRA. SAT/UNSAT require independent certification.'})
            time.sleep(2)
    finally:
        for _,p in children:
            if p.poll() is None:p.terminate()
        for _,p in children:
            try:p.wait(timeout=5)
            except subprocess.TimeoutExpired:p.kill();p.wait()
        for log in logs:log.close()

if __name__=='__main__':main()
