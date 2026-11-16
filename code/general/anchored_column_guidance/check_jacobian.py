import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()/"code/general"))
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
import mpmath as mp
import anchored_periodic_column_model as anchored
import merge_periodic_cycle_columns as physical
mp.mp.dps=150
now=lambda:datetime.now(timezone.utc).isoformat()
started=now()
data=json.loads(Path("results/12x5/compact_state_six_cycle/interval_certificate.json").read_text())
num=lambda x:mp.mpf(Q(x).numerator)/Q(x).denominator
base=[[num(x) for x in row] for row in data["kernel"]]
r0,c0=[num(x) for x in data["row_marginals"]],[num(x) for x in data["column_marginals"]]
m,n=len(base),len(c0);d=n-1;sd=2*d

def raw_step(K,r,c,cur,prev):
 z=[mp.exp(2*a-b) for a,b in zip(cur,prev)]+[mp.mpf(1)]
 den=[sum(a*b for a,b in zip(row,z)) for row in K]
 D=[sum(r[i]*K[i][j]/den[i] for i in range(m)) for j in range(n)]
 return [mp.log(c[j]*D[-1]/(c[-1]*D[j])) for j in range(d)]

def raw_residual(h,t,values,targets):
 K,r,c=physical.physical_data(base,c0,h,t,values)
 cur,prev=values[:d],values[d:sd]
 first=raw_step(K,r,c,cur,prev)
 for _ in range(6):cur,prev=raw_step(K,r,c,cur,prev),cur
 keep=[j for j in range(d) if j!=h]
 return ([a-b for a,b in zip(cur+prev,values[:sd])]
  +[values[j]-targets[0][a] for a,j in enumerate(keep)]
  +[values[d+j]-targets[1][a] for a,j in enumerate(keep)]
  +[first[j]-targets[2][a] for a,j in enumerate(keep)])

worst=mp.mpf(0);entries=0;cases=[]
for h,t in [(3,mp.mpf(3)/8),(1,mp.mpf(1))]:
 values=[mp.log(num(x)) for x in data["state_centers"]]
 values +=[mp.log(x/r0[-1]) for x in r0[:-1]]
 values += [mp.mpf(0)]*len(physical.coordinate_pairs(m,n,h))
 targets=anchored.source_targets(base,c0,h,values)
 values=[v+mp.mpf((k%5)-2)/1000 for k,v in enumerate(values)]
 _,F,J,_=anchored.evaluate(base,c0,h,t,values,targets)
 raw=raw_residual(h,t,values,targets)
 assert len(raw)==J.rows==17 and J.cols==55
 assert max(abs(F[i]-raw[i]) for i in range(len(raw)))<mp.mpf("1e-130")
 for k in range(len(values)):
  for i in range(len(raw)):
   def scalar(x):
    trial=values[:];trial[k]=x
    return raw_residual(h,t,trial,targets)[i]
   exact=mp.diff(scalar,values[k])
   error=abs(exact-J[i,k]);worst=max(worst,error);entries+=1
   assert error<mp.mpf("1e-125")*(1+abs(exact)),(h,t,i,k,error)
 cases.append({"merge_column":h,"parameter":str(t),"variables":55,"equations":17,"entries":J.rows*J.cols})
 print(json.dumps({"event":"case_pass","h":h,"parameter":str(t),"entries":entries,"worst_error":str(worst)}),flush=True)
result={"status":"PASS","started_utc":started,"stopped_utc":now(),"dps":mp.mp.dps,"mpmath_version":mp.__version__,"entries_checked":entries,"worst_absolute_derivative_error":str(worst),"cases":cases,"anchor_model_sha256":hashlib.sha256(Path(anchored.__file__).read_bytes()).hexdigest(),"physical_model_sha256":hashlib.sha256(Path(physical.__file__).read_bytes()).hexdigest(),"driver_sha256":hashlib.sha256(Path("code/general/merge_periodic_columns_anchored.py").read_bytes()).hexdigest(),"scope":"Independent direct quotient/log differentiation of all return and anchor residuals at interior and exact duplicate endpoint. Numerical guidance audit, not an existence/exclusion certificate."}
out=Path("results/general/anchored_column_guidance/ROOT_JACOBIAN_REPLAY.json");out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(result,indent=2)+"\n")
print(json.dumps(result),flush=True)
