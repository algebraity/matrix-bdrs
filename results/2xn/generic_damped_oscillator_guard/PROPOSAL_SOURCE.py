from pathlib import Path
from fractions import Fraction as F
from datetime import datetime,timezone
import sys,json,hashlib
sys.dont_write_bytecode=True;sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
import z3
started=datetime.now(timezone.utc).isoformat();theta=F(99,100);q=list(z3.Reals('q0 q1 q2 q3 q4 q5 q6 q7'));word=q+[-v for v in q];inputs=[(1+theta)*word[(i-1)%16]-theta*word[(i-2)%16] for i in range(16)]
s=z3.SolverFor('QF_LRA');s.set(timeout=60000);s.add(q[0]==1)
for v,a in zip(q,inputs):s.add(v>0,a>v)
for i in range(8):
 for j in range(i+1,8):s.add(z3.Or(z3.And(q[i]<q[j],inputs[i]<inputs[j]),z3.And(q[i]==q[j],inputs[i]==inputs[j]),z3.And(q[i]>q[j],inputs[i]>inputs[j])))
verdict=s.check();record={'started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'solver':'Z3','version':z3.get_version_string(),'logic':'QF_LRA','variables':8,'assertions':len(s.assertions()),'single_proposal_check':True,'period_of_generic_guard':16,'theta':str(theta),'proposal_verdict':str(verdict),'scope':'One generic-map sufficiency counterguard, not an actual BDRS model/period campaign. Any SAT model must be exact-checked and realized by a monotone restoring D; unchecked UNSAT is not a mathematical result.'}
if verdict==z3.sat:
 model=s.model();qq=[F(str(model.eval(v))) for v in q];ww=qq+[-v for v in qq];aa=[(1+theta)*ww[(i-1)%16]-theta*ww[(i-2)%16] for i in range(16)]
 assert qq[0]==1 and min(qq)>0 and all(a>v for a,v in zip(aa[:8],qq))
 for i in range(16):
  for j in range(16):assert ((ww[i]>ww[j])-(ww[i]<ww[j]))==((aa[i]>aa[j])-(aa[i]<aa[j]))
 assert all(aa[i+8]==-aa[i] for i in range(8))
 record.update(exact_rational_graph_checked=True,positive_word=list(map(str,qq)),positive_input=list(map(str,aa[:8])),graph_knots=[{'input':str(a),'output':str(v)} for a,v in sorted(set(zip(aa[:8],qq)))])
Path('.work/generic-oscillator-one-guard.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps(record,indent=2))
