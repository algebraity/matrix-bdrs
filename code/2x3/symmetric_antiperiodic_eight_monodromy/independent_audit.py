"""Universal symbolic clearing/derivative and exact forward-jet audit.

No solver, query construction, phase-feasibility search or floating point.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,importlib.util,json
from pathlib import Path
import sympy as s


class Jet:
    def __init__(self,value,tangent=(Q(0),Q(0))):
        self.value=Q(value);self.tangent=tuple(map(Q,tangent))
    @staticmethod
    def make(x):return x if isinstance(x,Jet) else Jet(x)
    def __add__(self,other):
        other=self.make(other)
        return Jet(self.value+other.value,tuple(a+b for a,b in zip(self.tangent,other.tangent)))
    __radd__=__add__
    def __neg__(self):return Jet(-self.value,tuple(-v for v in self.tangent))
    def __sub__(self,other):return self+-self.make(other)
    def __rsub__(self,other):return self.make(other)+-self
    def __mul__(self,other):
        other=self.make(other)
        return Jet(self.value*other.value,tuple(a*other.value+self.value*b for a,b in zip(self.tangent,other.tangent)))
    __rmul__=__mul__
    def __truediv__(self,other):
        other=self.make(other);assert other.value!=0
        return Jet(self.value/other.value,tuple((a*other.value-self.value*b)/other.value**2 for a,b in zip(self.tangent,other.tangent)))
    def __rtruediv__(self,other):return self.make(other)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        out=Jet(1)
        for _ in range(n):out=out*self
        return out


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    started=datetime.now(timezone.utc).isoformat()
    root=Path(__file__).resolve().parents[3]
    path=Path(__file__).with_name('polynomials.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest()=='da18fee01e36a1aacba9d4e846b31365fc665bcb548cd0baefe086b022da92ca'
    spec=importlib.util.spec_from_file_location('frozen_pure_monodromy',path)
    pure=importlib.util.module_from_spec(spec);spec.loader.exec_module(pure)
    identities=0
    def zero(value):
        nonlocal identities
        assert s.cancel(value)==0
        identities+=1
    T,e,f,U,V,Y,R=s.symbols('T e f U V Y R',positive=True)
    N,D,Nu,Du,Ny,Dy=pure.response_derivatives(T,e,f,U,V,Y,R)
    for value,expected in [(s.diff(N,U),Nu),(s.diff(D,U),Du),
                           (s.diff(N,Y),Ny),(s.diff(D,Y),Dy)]:zero(value-expected)
    num,den=pure.log_jacobian_numerator(T,e,f,U,V,Y,R)
    zero(num[0]/den-U*s.diff(N/D,U)/(N/D))
    zero(num[1]/den-Y*s.diff(N/D,Y)/(N/D))
    assert num[2]==den and num[3]==0
    M=s.symbols('M',positive=True)
    current,previous=U/V,Y/R
    raw_N=sum(w*(1+k*previous)/(1+k*current)**2
              for k,w in [(1/M,e/f),(s.Integer(1),s.Integer(1)),(M,e/f)])
    raw_D=sum(w*k*(1+k*previous)/(1+k*current)**2
              for k,w in [(1/M,e/f),(s.Integer(1),s.Integer(1)),(M,e/f)])
    P=V*V+(M+1/M)*U*V+U*U
    scale=f*R*(U+V)**2*P**2/(V*V)
    zero(N.subs(T,M+1/M)-raw_N*scale)
    zero(D.subs(T,M+1/M)-raw_D*scale)
    # Independent nested-loop determinant/product identity, not the
    # producer's row-major multiplication routine.
    a,b,c,d,h=s.symbols('a b c d h')
    mat=s.Matrix([[a,b],[c,d]])
    for sign in [-1,1]:
        zero(pure.index_numerator((a,b,c,d),h,sign)-h*h*(s.eye(2)+sign*mat/h).det())
    actual_products=raw_step_jets=0
    def raw(mm,eta,x,y):
        pairs=[(1/mm,eta),(Q(1),Q(1)),(mm,eta)]
        weights=[mass*(1+k*y)/(1+k*x)**2 for k,mass in pairs]
        return sum(weights)/sum(k*w for (k,_),w in zip(pairs,weights))
    for mm,eta in [(Q(2),Q(1,3)),(Q(5),Q(7,2)),(Q(17),Q(1))]:
        for xx,yy in [(Q(1,4),Q(4)),(Q(1),Q(2)),(Q(4),Q(1,2))]:
            cur,prev=Jet(xx,(xx,0)),Jet(yy,(0,yy))
            expected=s.eye(2)
            for _ in range(4):
                n,dn=pure.log_jacobian_numerator(mm+1/mm,eta.numerator,eta.denominator,
                                               cur.value,1,prev.value,1)
                jac=s.Matrix([[Q(n[0],dn),Q(n[1],dn)],[Q(n[2],dn),Q(n[3],dn)]])
                expected=jac*expected
                advanced=raw(mm,eta,cur,prev)
                assert advanced.value>0
                prev,cur=cur,advanced
                raw_step_jets+=1
            actual=s.Matrix([[v/cur.value for v in cur.tangent],
                             [v/prev.value for v in prev.tangent]])
            assert actual==expected
            actual_products+=1
    files=['proofs/2x3/symmetric_antiperiodic_eight_monodromy/PROOF.md',
           'code/2x3/symmetric_antiperiodic_eight_monodromy/polynomials.py',
           'code/2x3/symmetric_antiperiodic_eight_monodromy/independent_audit.py']
    output=dict(status='PASS independent universal symbolic and actual-composition jet audit',
        started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        universal_identities=identities,actual_four_step_raw_jet_products=actual_products,
        raw_original_physical_quotient_jet_steps=raw_step_jets,
        correct_raw_unnormalized_positive_clearing_factor='f*R*(U+V)^2*P^2/V^2',
        physical_parameters_held_fixed_during_differentiation=True,
        source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
        solver_checks=0,worker_launches=0,phase_feasibility_asserted=False,
        topology_formalized=False,
        scope='Exact derivatives/products/positive clearing only; no actual anti-eight tuple or authorized index cut')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(output,indent=2)+'\n')
    print(json.dumps({k:v for k,v in output.items() if k!='source_hashes'}))


if __name__=='__main__':main()
