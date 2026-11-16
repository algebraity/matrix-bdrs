#!/usr/bin/env python3
"""Independent finite orientation checks for the analytic row-coordinate identities.

These examples are not a universal proof, an orbit search, or a cycle witness.
"""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime, timezone
import argparse, hashlib, json

ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,required=True);args=ap.parse_args()
started=datetime.now(timezone.utc).isoformat()
def dot(a,b):return sum((x*y for x,y in zip(a,b)),F(0))
def mv(M,v):return [dot(row,v) for row in M]
def tr(M):return list(map(list,zip(*M)))
def rank(M):
 M=[row[:] for row in M];h=0
 for j in range(len(M[0])):
  piv=next((i for i in range(h,len(M)) if M[i][j]),None)
  if piv is None:continue
  M[h],M[piv]=M[piv],M[h];p=M[h][j];M[h]=[x/p for x in M[h]]
  for i in range(len(M)):
   if i!=h:
    a=M[i][j];M[i]=[x-a*y for x,y in zip(M[i],M[h])]
  h+=1
  if h==len(M):break
 return h
records=[]
for raw in [ [[1,2,1],[3,1,4]], [[1,2],[3,4],[2,3]], [[1,2,3],[2,4,6],[3,6,9]], [[1,2,1],[3,1,4],[2,5,1]], [[1,2,3]], [[1],[2],[3]] ]:
 K=[list(map(F,row)) for row in raw];m=len(K);n=len(K[0]);KT=tr(K)
 r=[F(i+1) for i in range(m)];R=sum(r);c=[F(j+1)*R/F(n*(n+1),2) for j in range(n)]
 assert min(r)>0 and min(c)>0 and sum(c)==R
 def A(z):return [x/y for x,y in zip(r,mv(K,z))]
 def C(a):return [x/y for x,y in zip(c,mv(KT,a))]
 def B(a):
  d=mv(KT,a);return [[sum(c[j]*K[i][j]*K[k][j]/d[j]**2 for j in range(n)) for k in range(m)] for i in range(m)]
 def H(a,b):return [x/y for x,y in zip(r,mv(B(a),b))]
 a=[F(i+2) for i in range(m)];b=[F(2*i+1) for i in range(m)];ca=C(a);cb=C(b)
 z=[x*x/y for x,y in zip(ca,cb)];ha=H(a,b)
 assert ha==A(z) and C(ha)==C(A(z))
 assert H([2*x for x in a],[3*x for x in b])==[F(4,3)*x for x in ha]
 Ba=B(a);assert Ba==tr(Ba) and min(x for row in Ba for x in row)>0
 assert rank(Ba)==rank(K)
 assert mv(Ba,a)==mv(K,C(a)) and dot(a,mv(Ba,a))==R
 for v in [[F((-1)**i*(i+1)) for i in range(m)],[F(1) for _ in range(m)]]:
  lhs=dot(v,mv(Ba,v));rhs=sum(c[j]*dot(KT[j],v)**2/dot(KT[j],a)**2 for j in range(n))
  assert lhs==rhs and lhs>=0
 z0=[F(j+1) for j in range(n)];z1=[F(n-j+1) for j in range(n)]
 D0=mv(KT,A(z0));D1=mv(KT,A(z1));L0=mv(K,z0);L1=mv(K,z1)
 anti=dot([x-y for x,y in zip(D0,D1)],[x-y for x,y in zip(z0,z1)])
 assert anti==-sum(r[i]*(L0[i]-L1[i])**2/(L0[i]*L1[i]) for i in range(m))
 # Actual original matrix/auxiliary code, independent of A/C/H identities.
 X=[row[:] for row in K];v=[F(j+2,j+1) for j in range(n)];Q=[F(1)]*n;Qprev=[1/x for x in v];history=[]
 for step in range(4):
  zz=[q*q/p for q,p in zip(Q,Qprev)]
  uu=[rr/dd for rr,dd in zip(r,mv(X,v))]
  vv=[c[j]/sum(X[i][j]*uu[i] for i in range(m)) for j in range(n)]
  XX=[[uu[i]*X[i][j]*vv[j] for j in range(n)] for i in range(m)]
  acur=A(zz);qnext=[q*w for q,w in zip(Q,vv)]
  assert qnext==C(acur)
  assert XX==[[acur[i]*K[i][j]*C(acur)[j] for j in range(n)] for i in range(m)]
  if len(history)>=2:assert acur==H(history[-1],history[-2])
  history.append(acur);X,v=XX,vv;Qprev,Q=Q,qnext
 records.append({'shape':[m,n],'kernel':raw,'r':list(map(str,r)),'c':list(map(str,c)),'rank_K_and_B':rank(K),'original_updates':4,'row_recurrence_checks_after_two_images':2,'all_exact_checks':'PASS'})
out={'status':'PASS','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'arithmetic':'Exact unbounded Fractions; no production evaluator imports','cases':records,'solver':None,'variables':0,'assertions':0,'scope':'Finite independent orientation checks only; universal algebraic/Gram/dimension proof is separately reviewed and still requires its own Lean closure'}
args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({'status':out['status'],'started_utc':started,'stopped_utc':out['stopped_utc'],'cases':len(records),'original_updates':24}))
