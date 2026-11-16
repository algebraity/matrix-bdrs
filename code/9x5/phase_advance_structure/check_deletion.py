#!/usr/bin/env python3
"""Exact whole-shooting-cube fixed-kernel row-deletion witnesses.

No production evaluator, root checker or phase-pattern checker is imported.
Root existence/original-cycle association remains a separate premise.
"""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
import hashlib, json, argparse, sys
sys.set_int_max_str_digits(0)
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,required=True)
args=ap.parse_args()
start=datetime.now(timezone.utc).isoformat()
source=Path('results/9x5/compact_state_six_cycle/shooting_packet.json')
raw=source.read_bytes();digest=hashlib.sha256(raw).hexdigest()
assert digest=='db5a67ec6d2b0652eeed3d8803ec28677592170bb1de4015ce9e7ed036c30862'
d=json.loads(raw);assert d['shape']==[9,5] and d['period']==6
K=[list(map(F,row)) for row in d['kernel']]
r=list(map(F,d['row_marginals']));c=list(map(F,d['column_marginals']))
q=[list(map(F,row)) for row in d['phase_centers']]
R=F(d['normalized_shooting_radius']);assert R==F(1,10**20)
assert all(min(row)>0 for row in K) and min(r)>0 and sum(r)==1
assert c==[F(1,5)]*5 and all(row[-1]==1 and min(row)>0 for row in q)
tau=((1+R)/(1-R))**3
W=[]
for t in range(6):
 z=[q[t][j]**2/q[(t-1)%6][j] for j in range(5)]
 den=[sum(K[i][j]*z[j] for j in range(5)) for i in range(9)]
 P=[[K[i][j]*z[j]/den[i] for j in range(5)] for i in range(9)]
 H=[sum(r[i]*P[i][j] for i in range(9)) for j in range(5)]
 w=[[r[i]*P[i][j]/H[j] for j in range(5)] for i in range(9)]
 assert all(min(row)>0 and sum(row)==1 for row in P)
 assert all(sum(w[i][j] for i in range(9))==1 for j in range(5))
 W.append(w)
witnesses=[]
for i,t,j,l,k in [(0,0,4,0,4),(1,2,0,1,5),(2,4,2,3,7),
                   (3,5,3,4,8),(4,0,0,4,0),(5,2,1,0,1),
                   (6,2,2,0,1),(7,2,3,0,1),(8,4,4,2,2)]:
 assert i!=k and j!=l and 0<r[i]<1
 high=W[t][i][j]/tau
 competitor=W[t][k][l]/tau
 assert high>F(1023,1024) and competitor>F(1023,1024)
 low_upper=1-competitor
 assert low_upper<F(1,1024)
 ratio_lower=(1-low_upper)/(1-high)
 assert ratio_lower>1023
 witnesses.append({'deleted_row':i,'phase_input':t,'high_column':j,
  'low_column':l,'competitor_row_in_low_column':k,
  'whole_cube_high_posterior_above_1023_over_1024':True,
  'whole_cube_low_posterior_below_1_over_1024':True,
  'output_Hilbert_distance_strictly_above':'log(1023)'})
result={'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),
 'shape':[9,5],'period':6,'source_sha256':digest,'shooting_cube_radius':str(R),
 'posterior_relative_factor':str(tau),'all_nine_rows_have_witness':len(witnesses)==9,
 'witnesses':witnesses,'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
 'arithmetic':'Exact unbounded integer/Fraction positive-mixture quotient bounds',
 'solver':None,'solver_variables':0,'solver_assertions':0,
 'scope':'Deletion and normalization of one target row mass at a fixed phase input and fixed K; no new trajectory/minimum-row/deletion impossibility claim'}
args.out.parent.mkdir(parents=True,exist_ok=True)
args.out.write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({k:result[k] for k in ['status','started_utc','stopped_utc','all_nine_rows_have_witness','checker_sha256']}))
