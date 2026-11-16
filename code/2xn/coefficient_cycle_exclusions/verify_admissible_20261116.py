#!/usr/bin/env python3
"""Independent Fraction convolution of every completed fixed-word separator."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime,timezone
import hashlib,json,time
now=lambda:datetime.now(timezone.utc).isoformat();started=now()
rt=Path('.work/two-row-admissible-separators-20261116-1511');trace=rt/'trace.jsonl';offset=0;checked=0;non_sat=0;seen=set();digest=hashlib.sha256();last=None
out=Path('.work/root-admissible-independent-replay.json')
def mul(a,b):
 p=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):p[i+j]+=x*y
 return p
def add(a,b):
 p=a+[F(0)]*(max(len(a),len(b))-len(a))
 for i,y in enumerate(b):p[i]+=y
 return p
def audit(d):
 global checked,non_sat,last
 x=list(map(F,d['x']));rho=F(d['rho']);e=d['x_exponents'];rr=d['rho_exponent'];assert len(x)==6 and x==[F(2)**v for v in e];assert rho==F(2)**rr and -32<=rr<=32;assert min(e)==0 and max(e)<=128
 a,b,c,dd,ee,f=x;assert a<f<b<ee<c<dd and b*dd*f*f<a*ee*c*c
 key=(tuple(e),rr);assert key not in seen;seen.add(key);assert d['trial']==checked+non_sat
 if d['status']!='sat':non_sat+=1;return
 ys=list(map(F,d['separator']));assert len(ys)==7 and ys[0]<=0
 squared=[mul([F(1),v],[F(1),v]) for v in x];base=[F(1)]
 for q in squared:base=mul(base,q)
 p=[ys[0]*v for v in base]
 for t in range(6):
  q=mul([F(1),x[t-1]],[-rho,x[(t+1)%6]])
  for h,v in enumerate(squared):
   if h!=t:q=mul(q,v)
  p=add(p,[ys[t+1]*v for v in q])
 assert len(p)==13 and min(p)>=0 and max(p)>0
 assert p==list(map(F,d['nonnegative_polynomial_coefficients']))
 assert d['all_positive_column_choices_excluded'] is True and d['weak'] is True
 assert d['variables']==7 and d['assertions']==15 and d['period']==6
 checked+=1;last={'trial':d['trial'],'stopped':d['stopped']}
def save(stage,status):
 report={'status':stage,'started_utc':started,'updated_utc':now(),'certificates_independently_verified':checked,'non_sat_queries_not_promoted':non_sat,'completed_trace_prefix_bytes':offset,'completed_trace_prefix_sha256':digest.hexdigest(),'last_certificate':last,'producer_stage':status.get('stage'),'producer_completed_queries':status.get('completed_queries'),'arithmetic':'Exact unbounded Fraction convolution, no Sympy/Z3 or producer helper imports','scope':'Every complete SAT separator in consumed prefix independently reconstructed and all13 polynomial coefficients matched/nonnegative/nonzero. Excludes only sampled fixedword/rho choices for every positivefinitecolumn mixture. No universal2row result, literalLeaninstantiation or BDRS SAT.','checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
 tmp=out.with_suffix('.tmp');tmp.write_text(json.dumps(report,indent=2)+'\n');tmp.replace(out)
while True:
 with trace.open('rb') as stream:
  stream.seek(offset)
  while True:
   line=stream.readline()
   if not line.endswith(b'\n'):break
   d=json.loads(line);offset+=len(line);digest.update(line)
   if d.get('event')=='query':audit(d)
 status=json.loads((rt/'status.json').read_text());terminal=status['stage']=='finite_search_finished'
 save('PASS_COMPLETE' if terminal else 'PASS_PREFIX',status)
 if terminal:
  assert checked+non_sat==status['completed_queries'];assert offset==trace.stat().st_size
  print(json.dumps(dict(status='PASS_COMPLETE',checked=checked,non_sat=non_sat,stopped_utc=now())),flush=True);break
 time.sleep(1)
