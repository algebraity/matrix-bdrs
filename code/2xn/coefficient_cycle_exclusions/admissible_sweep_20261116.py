#!/usr/bin/env python3
"""Exact coefficient separators on final-order-admissible fixed six-words."""
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json,os
from pathlib import Path
import random,resource,sys,time
now=lambda:datetime.now(timezone.utc).isoformat()
root=Path('/hdd/math/matrix-bdrs');os.chdir(root)
sys.path.insert(0,str(root/'code/general'));sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
import z3
from rotating_search import encode
from two_row_polynomial_separator import find_separator
resource.setrlimit(resource.RLIMIT_AS,(3*1024**3,3*1024**3))
z3.set_param('parallel.enable',False)
runtime=Path('.work/two-row-admissible-separators-20261116-1511');assert not runtime.exists();runtime.mkdir()
sources={str(Path(p).resolve()):hashlib.sha256(Path(p).read_bytes()).hexdigest() for p in [__file__,'code/general/two_row_polynomial_separator.py','code/general/two_row_cycle_search.py','code/general/rotating_search.py']}
def save(data):
 p=runtime/'status.json';tmp=p.with_suffix('.tmp');tmp.write_text(json.dumps(data,indent=2)+'\n');tmp.replace(p)
status=dict(stage='waiting_for_audit',started_utc=now(),source_hashes=sources,pid=os.getpid(),threads=1,trials=2000,period=6,scope='Fixed rational words/rho only. SAT means a checked separator excluding that word for allpositivecolumns; no BDRS SAT. UNSAT means only this coefficient cone failed, no orbit existence.')
save(status)
while not(runtime/'AUDIT_GATE.json').exists():time.sleep(1)
gate=json.loads((runtime/'AUDIT_GATE.json').read_text());assert gate['status']=='PASS' and all(gate['source_hashes'].get(p)==h for p,h in sources.items())
rng=random.Random(61116);counts={};tested=set();deadline=time.monotonic()+7200
with (runtime/'trace.jsonl').open('w') as stream:
 def emit(v):stream.write(json.dumps(encode(v))+'\n');stream.flush()
 status.update(stage='searching',solve_started_utc=now(),updated_utc=now());save(status);emit(dict(event='start',**status))
 for trial in range(2000):
  if time.monotonic()>=deadline:break
  while True:
   lev=sorted(rng.sample(range(129),6));lev=[v-lev[0] for v in lev];A,F0,B,E,C,D=lev
   if B+D+2*F0>=E+2*C:continue
   exps=(A,B,C,D,E,F0);rhoe=0 if trial%2==0 else rng.randrange(-32,33)
   if (exps,rhoe) not in tested:tested.add((exps,rhoe));break
  word=[F(2)**v for v in exps];rho=F(2)**rhoe
  record=find_separator(z3,word,rho,True);record.update(event='query',trial=trial,x_exponents=exps,rho_exponent=rhoe)
  counts[record['status']]=counts.get(record['status'],0)+1;emit(record)
  status.update(updated_utc=now(),completed_queries=trial+1,counts=counts,last_answer=record['status']);save(status)
  if record['status']!='sat':print(json.dumps(dict(event='coefficient_cone_not_certified',trial=trial,status=record['status'],x_exponents=exps,rho_exponent=rhoe)),flush=True)
 status.update(stage='finite_search_finished',updated_utc=now(),counts=counts);emit(dict(event='stop',**status));save(status)
print(json.dumps({k:status[k] for k in ['stage','updated_utc','completed_queries','counts']}),flush=True)
