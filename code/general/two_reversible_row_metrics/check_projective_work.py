"""Exact finite controls after the complete projective Bregman-work proof.

Log terms cancel algebraically in the work law. This checker tests the
remaining rational identity, physical derivatives and projective gauges.
No logarithm, energy quadrature, search or production import is used.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json
from pathlib import Path


class Jet:
    def __init__(self,v,d):self.v,self.d=F(v),tuple(map(F,d))
    def lift(self,b):return b if isinstance(b,Jet) else Jet(b,[0]*len(self.d))
    def __add__(self,b):
        b=self.lift(b);return Jet(self.v+b.v,[x+y for x,y in zip(self.d,b.d)])
    __radd__=__add__
    def __neg__(self):return Jet(-self.v,[-x for x in self.d])
    def __sub__(self,b):return self+-self.lift(b)
    def __rsub__(self,b):return self.lift(b)+-self
    def __mul__(self,b):
        b=self.lift(b);return Jet(self.v*b.v,[x*b.v+self.v*y for x,y in zip(self.d,b.d)])
    __rmul__=__mul__
    def __truediv__(self,b):
        b=self.lift(b);assert b.v
        return Jet(self.v/b.v,[(x*b.v-self.v*y)/b.v**2 for x,y in zip(self.d,b.d)])
    def __rtruediv__(self,b):return self.lift(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        out=self.lift(1)
        for _ in range(n):out=out*self
        return out


def dot(a,b):return sum(x*y for x,y in zip(a,b))
def transpose_product(K,a):return [sum(row[j]*v for row,v in zip(K,a)) for j in range(len(K[0]))]
def mv(A,b):return [dot(row,b) for row in A]
def normalize(a):return [v/sum(a) for v in a]


def raw_step(K,r,c,a,b):
    la,lb=transpose_product(K,a),transpose_product(K,b)
    return [rr/sum(row[j]*c[j]*lb[j]/la[j]**2 for j in range(len(c)))
            for row,rr in zip(K,r)]


def matrices(K,r,c,a,b):
    la,lb=transpose_product(K,a),transpose_product(K,b);m=len(r)
    B=[[sum(K[i][j]*K[l][j]*c[j]/la[j]**2 for j in range(len(c)))
        for l in range(m)] for i in range(m)]
    D=[[sum(K[i][j]*K[l][j]*c[j]*lb[j]/la[j]**3 for j in range(len(c)))
        for l in range(m)] for i in range(m)]
    d=mv(B,b);h=[rr/v for rr,v in zip(r,d)]
    assert mv(D,a)==d and h==raw_step(K,r,c,a,b)
    pM=[aa*dd for aa,dd in zip(a,d)];pN=[bb*dd for bb,dd in zip(b,d)]
    M=[[D[i][l]*a[l]/d[i] for l in range(m)] for i in range(m)]
    N=[[B[i][l]*b[l]/d[i] for l in range(m)] for i in range(m)]
    assert all(sum(row)==1 for row in M+N)
    for i in range(m):
        for l in range(m):
            assert pM[i]*M[i][l]==pM[l]*M[l][i]
            assert pN[i]*N[i][l]==pN[l]*N[l][i]
    return la,lb,B,D,d,h,pM,pN


def projective(K,r,c,a,b):
    la,lb,B,D,d,h,pM,pN=matrices(K,r,c,a,b)
    R=sum(r);S=dot(a,d);bh=[R*v/S for v in b];hh=raw_step(K,r,c,a,bh)
    assert hh==[S*v/R for v in h]
    assert sum(rr*aa/hn for rr,aa,hn in zip(r,a,hh))==R
    lh=transpose_product(K,hh)
    p=[v/u for v,u in zip(transpose_product(K,bh),la)]
    q=[v/u for v,u in zip(lh,la)]
    W=dot([x-y for x,y in zip(a,bh)],mv(B,[x-y for x,y in zip(hh,a)]))
    assert sum(cc*pp for cc,pp in zip(c,p))==R
    assert sum(cc*pp*qq for cc,pp,qq in zip(c,p,q))==R
    assert W==sum(cc*(qq-1) for cc,qq in zip(c,q))
    # This rational equality is exactly the remainder after cancelling all
    # logarithms in U(h)-U(a)=work-Dpsi(a,h)-DPhi(h,a).
    Wraw=dot([x-y for x,y in zip(a,b)],mv(B,[x-y for x,y in zip(h,a)]))
    remainder=sum(rr*aa/hn for rr,aa,hn in zip(r,a,h))+sum(cc*v/u for cc,v,u in zip(c,transpose_product(K,h),la))-sum(r)-sum(c)
    assert Wraw==remainder
    assert [-rr/hn for rr,hn in zip(r,h)]==[v+z for v,z in zip([-v for v in mv(B,a)],mv(B,[x-y for x,y in zip(a,b)]))]
    # Return the exact positive arguments of the divergences as well as W.
    return W,[aa/hn for aa,hn in zip(a,hh)],q


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    fixtures=[[[F(1,19),F(19)],[F(1),F(1)]],
       [[1,2,4],[3,1,2],[2,5,1]],
       [[1,2,4,8],[2,1,3,9],[3,4,1,2]],
       [[1,2,3],[2,4,6],[3,1,5]],
       [[1,2,3],[2,4,6],[3,6,9]],
       [[1,2,4],[3,1,2],[2,5,1],[4,3,2]]]
    counts={'physical_models':0,'pairs':0,'raw_gradient_work_identities':0,
      'minimizing_gauge_and_column_constraints':0,'projective_gauge_invariances':0,
      'raw_output_metric_derivative_entries':0,'actual_measure_cocycles':0,
      'arbitrarily_regauged_probability_cocycles':0,'pure_scale_directions':0}
    shapes=[]
    for KR in fixtures:
        K=[list(map(F,row)) for row in KR];m,n=len(K),len(K[0]);shapes.append([m,n])
        r=normalize([F(i+1) for i in range(m)])
        c=normalize([F(j+2) for j in range(n)])
        states=[([F(i+1) for i in range(m)],[F(i+2,i+1) for i in range(m)]),
                ([F(i+2,i+1) for i in range(m)],[F(i+1) for i in range(m)]),
                ([F(i+1) for i in range(m)],[F(i+1) for i in range(m)]),
                ([F(i+1) for i in range(m)],[F(3*(i+1)) for i in range(m)])]
        for a,b in states:
            got=projective(K,r,c,a,b)
            scaled=projective(K,r,c,[F(3,2)*v for v in a],[F(5)*v for v in b])
            assert scaled==got
            counts['pairs']+=1;counts['raw_gradient_work_identities']+=2
            counts['minimizing_gauge_and_column_constraints']+=2
            counts['projective_gauge_invariances']+=1
            la,lb,B,D,d,h,pM,pN=matrices(K,r,c,a,b)
            aj=[];bj=[]
            for i in range(m):
                da=[F(0)]*(2*m);da[i]=1;aj.append(Jet(a[i],da))
                db=[F(0)]*(2*m);db[m+i]=1;bj.append(Jet(b[i],db))
            raw=raw_step(K,r,c,aj,bj)
            for i in range(m):
                assert raw[i].v==h[i]
                for l in range(m):
                    assert r[i]/h[i]**2*raw[i].d[l]==2*D[i][l]
                    assert r[i]/h[i]**2*raw[i].d[m+l]==-B[i][l]
                    counts['raw_output_metric_derivative_entries']+=2
            # Two consecutive ACTUAL row steps bind the temporal cocycle.
            next_h=raw_step(K,r,c,h,a)
            _,_,_,_,_,_,pM2,pN2=matrices(K,r,c,h,a)
            assert pM==[rr*aa/hn for rr,aa,hn in zip(r,a,h)]
            assert pN2==[u*v/rr for u,v,rr in zip(pM,pM2,r)]
            assert [u/rr*v/rr for u,v,rr in zip(pM,pM2,r)]==[aa/nn for aa,nn in zip(a,next_h)]
            counts['actual_measure_cocycles']+=1
            # Individual direction gauges need not obey the raw vector
            # recurrence; the normalized probability identity still does.
            ar=[3*v for v in a];br=[2*v for v in b];hr=[5*v for v in h]
            *_,nu1,_=matrices(K,r,c,ar,br)
            *_,nu2,nuN2=matrices(K,r,c,hr,ar)
            assert normalize(nuN2)==normalize([u*v/rr for u,v,rr in zip(normalize(nu1),normalize(nu2),r)])
            counts['arbitrarily_regauged_probability_cocycles']+=1
        assert projective(K,r,c,states[2][0],states[2][1])==projective(K,r,c,states[3][0],states[3][1])
        counts['pure_scale_directions']+=1;counts['physical_models']+=1
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md'
    record={'status':'PASS exact projective row-work and metric-transport calibration',
      'author':'agent4','started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
      'shapes':shapes,'counts':counts,'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
      'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
      'arithmetic':'Unbounded Fraction sums and independent 2m-variable first jets. Rational log-cancelled work identity; no logs, quadrature or sampled energy signs.',
      'solver_calls':0,'compiler_calls':0,'worker_launches':0,
      'scope':'Finite implementation controls after the universal analytic proof. No finite cross-work budget, basin-entry, three-row/column convergence, period or solver claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record))


if __name__=='__main__':main()
