"""Exact two-variable dual controls for the reduced-zero orientation caution.

No production import, trajectory, search, floating point or logarithm.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json
from pathlib import Path


class Jet:
    def __init__(self,v,x=0,y=0):self.v,self.x,self.y=F(v),F(x),F(y)
    @staticmethod
    def lift(a):return a if isinstance(a,Jet) else Jet(a)
    def __add__(self,b):
        b=self.lift(b);return Jet(self.v+b.v,self.x+b.x,self.y+b.y)
    __radd__=__add__
    def __neg__(self):return Jet(-self.v,-self.x,-self.y)
    def __sub__(self,b):return self+-self.lift(b)
    def __rsub__(self,b):return self.lift(b)+-self
    def __mul__(self,b):
        b=self.lift(b)
        return Jet(self.v*b.v,self.x*b.v+self.v*b.x,self.y*b.v+self.v*b.y)
    __rmul__=__mul__
    def __truediv__(self,b):
        b=self.lift(b);assert b.v
        return Jet(self.v/b.v,(self.x*b.v-self.v*b.x)/b.v**2,
                   (self.y*b.v-self.v*b.y)/b.v**2)
    def __rtruediv__(self,b):return self.lift(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        z=Jet(1)
        for _ in range(n):z=z*self
        return z


def det3(n):
    return n[0]*n[2]*n[4]+2*n[1]*n[2]*n[3]-n[0]*n[3]**2-n[4]*n[1]**2-n[2]**3


def model(k,c):
    x,y=Jet(1,1,0),Jet(1,0,1)
    a=[1+t*x for t in k];b=[1+t*y for t in k]
    w1=sum(v/aa for v,aa in zip(c,a));w0=sum(t*v/aa for t,v,aa in zip(k,c,a))
    w=[v/(aa**2*bb) for v,aa,bb in zip(c,a,b)]
    m=[sum(v*t**j for v,t in zip(w,k)) for j in range(4)]
    d0=m[0]*m[2]-m[1]**2;d1=m[1]*m[3]-m[2]**2
    z=(w0/w1)**2-d1/d0
    n=[sum(v*t**j/(1+t)**4 for v,t in zip(c,k)) for j in range(5)]
    h=det3(n)
    v=[cc/(1+t)**2 for cc,t in zip(c,k)]
    dv=sum(v)*sum(ww*t*t for ww,t in zip(v,k))-sum(ww*t for ww,t in zip(v,k))**2
    s1=sum(cc*t/(1+t)**2 for cc,t in zip(c,k))
    assert d0.v>0 and h>0
    assert z.y==s1*h/d0.v**2
    assert z.x==-2*(w0/w1).v*dv/w1.v**2+2*s1*h/d0.v**2
    # Group the entire cleared residual before differentiating: for three
    # supports it is affine in y. Its derivative gives the same curve slope.
    affine0,affine1=Jet(0),Jet(0)
    for i,j in [(0,1),(0,2),(1,2)]:
        ell=3-i-j
        g=(c[i]/a[i]**2)*(c[j]/a[j]**2)*(k[i]-k[j])**2*(w0**2-k[i]*k[j]*w1**2)
        affine0+=g;affine1+=g*k[ell]
    root=-affine0/affine1
    assert root.v==1 and root.x==-z.x/z.y and root.y==0
    return {'W0':w0.v,'W1':w1.v,'D0':d0.v,'D1':d1.v,'Delta_v':dv,
            'S1':s1,'H':h,'Z':z.v,'Z_x':z.x,'Z_y':z.y,'hprime':root.x}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    fixtures=[
      ([F(1,9),F(2,3),F(4)],[F(2),F(7),F(5)],
       dict(W0=F(7),W1=F(7),D0=F(2793,1250),D1=F(2793,1250),Delta_v=F(294,25),
            S1=F(133,50),H=F(3087,6250),Z=F(0),Z_x=F(22,475),Z_y=F(5,19),hprime=F(-22,125))),
      ([F(1,2),F(1),F(2)],[F(1),F(1),F(1)],
       dict(W0=F(3,2),W1=F(3,2),D0=F(25,648),D1=F(25,648),Delta_v=F(1,6),
            S1=F(25,36),H=F(1,11664),Z=F(0),Z_x=F(-46,675),Z_y=F(1,25),hprime=F(46,27)))]
    records=[]
    for k,c,expected in fixtures:
        got=model(k,c);assert got==expected
        normalized=model(k,[v/sum(c) for v in c])
        for key in ['Z','Z_x','Z_y','hprime']:assert normalized[key]==got[key]
        assert sum(v*t/(1+t) for v,t in zip(c,k))==sum(v/(1+t) for v,t in zip(c,k))
        records.append({'k':list(map(str,k)),'c':list(map(str,c)),
                        'exact_values':{q:str(v) for q,v in got.items()},
                        'normalized_c_preserves_sign_and_curve_derivatives':True,
                        'balanced_scalar_fixed_at_one':True})
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/conditional_kappa_sign/CURRENT_ORIENTATION_CAUTION.md'
    record={'status':'PASS exact opposite current orientations at physical reduced zeros',
      'author':'agent4','started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
      'fixtures':records,'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
      'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
      'arithmetic':'Unbounded Fraction two-variable first jets, independently cleared affine-root derivative',
      'solver_calls':0,'worker_launches':0,'compiler_calls':0,
      'scope':'No universal direction of the reduced-zero curve over all models. No failure of fixed-model monotonicity, energy, actual convergence or divergence follows.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record))


if __name__=='__main__':main()
