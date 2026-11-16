"""Exact algebra supporting the planar area/index writeups.

Finite controls do NOT certify Green's theorem, index additivity, hole
topology or the existential alternative. Those formal clients are pending.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
import sympy as s


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    started=datetime.now(timezone.utc).isoformat()
    identities=0
    def zero(value):
        nonlocal identities
        assert s.cancel(value)==0
        identities+=1
    A,B,C,rho,x,y,z=s.symbols('A B C rho x y z',positive=True)
    F=rho*(A+y*B)/(B+y*C)
    bb=y*(A*C-B**2)/((A+y*B)*(B+y*C))
    zero(-y*s.diff(F,y)/F-bb)
    zero((A+y*B)*(B+y*C)-y*(A*C-B**2)-(A*B+2*y*B**2+y*y*B*C))
    inverse=(rho*A-z*B)/(z*C-rho*B)
    zero(inverse.subs(z,F)-y)
    zero(F.subs(y,inverse)-z)
    X,Y=s.symbols('X Y',real=True)
    p=-Y/(X*X+Y*Y);q=X/(X*X+Y*Y)
    zero(s.diff(p,Y)-s.diff(q,X))
    mu=s.symbols('mu',positive=True)
    mat=s.Matrix([[2*mu,-mu],[1,0]])
    metric=s.Matrix([[1,-mu],[-mu,mu]])
    for entry in mat.T*metric*mat-mu*metric:zero(entry)
    zero(metric.det()-mu*(1-mu))
    a,b,c,d=s.symbols('a b c d')
    L=s.Matrix([[a,b],[c,d]]);Id=s.eye(2)
    zero((Id-L*L).det()-(Id-L).det()*(Id+L).det())
    zero((Id+L).det()-(1+s.trace(L)+L.det()))
    zero((Id-L).det()-(1-s.trace(L)+L.det()))
    # Exact physical controls evaluate the raw quotient and its raw
    # logarithmic partials. The inverse is on the actual open strip.
    fixtures=[([Q(1,9),Q(2,3),Q(4)],[Q(2),Q(7),Q(5)]),
              ([Q(1,2),Q(100)],[Q(297),Q(101)]),
              ([Q(1,256),Q(1),Q(256)],[Q(256),Q(1),Q(256)]),
              ([Q(1,4),Q(4),Q(1,2),Q(2)],[Q(1,6),Q(1,3),Q(1,10),Q(2,5)])]
    physical_controls=fixed_linear_controls=0
    for kk,raw in fixtures:
        cc=[v/sum(raw) for v in raw]
        pp=sum(c*k/(1+k) for c,k in zip(cc,kk))
        rr=pp/(1-pp)
        for xx in [Q(1,4),Q(1),Q(4)]:
            mm=[sum(c*k**power/(1+k*xx)**2 for c,k in zip(cc,kk)) for power in range(3)]
            aa,bc,ct=mm;assert aa*ct>bc*bc
            for yy in [Q(1,8),Q(1),Q(8)]:
                ww=[c*(1+k*yy)/(1+k*xx)**2 for c,k in zip(cc,kk)]
                nn=sum(ww);dd=sum(k*w for k,w in zip(kk,ww));zz=rr*nn/dd
                nx=-2*sum(c*k*(1+k*yy)/(1+k*xx)**3 for c,k in zip(cc,kk))
                dx=-2*sum(c*k*k*(1+k*yy)/(1+k*xx)**3 for c,k in zip(cc,kk))
                current=xx*(nx/nn-dx/dd)
                lag=yy*(ct/dd-bc/nn)
                assert lag==yy*(aa*ct-bc*bc)/((aa+yy*bc)*(bc+yy*ct))
                assert 0<lag<1 and current>0
                assert rr*bc/ct<zz<rr*aa/bc
                assert (rr*aa-zz*bc)/(zz*ct-rr*bc)==yy
                assert rr/max(kk)<zz<rr/min(kk)
                if xx==yy==1:
                    activity=sum(c*(k/(1+k))*(1-k/(1+k)) for c,k in zip(cc,kk))
                    muu=1-activity/(pp*(1-pp))
                    assert zz==1 and 0<muu<1
                    assert current==2*muu and lag==muu
                    fixed_linear_controls+=1
                physical_controls+=1
    linear_return_controls=0
    for muu in [Q(1,100),Q(1,4),Q(1,2),Q(9,10),Q(99,100)]:
        M=s.Matrix([[2*muu,-muu],[1,0]])
        for period in range(1,33):
            assert (Id-M**period).det()>0
            linear_return_controls+=1
    # These matrices are algebraic label controls, not claimed actual cycles.
    direct=s.diag(s.Rational(2),s.Rational(1,4))
    flip=-direct
    neutral_plus=s.diag(s.Rational(1),s.Rational(1,2))
    neutral_minus=-neutral_plus
    assert (Id-direct).det()<0 and (Id-flip).det()>0
    assert (Id-flip**2).det()<0
    assert (Id-neutral_plus).det()==0 and (Id-neutral_minus).det()>0
    assert all(0<M.det()<1 for M in [direct,flip,neutral_plus,neutral_minus])
    # Conditional half-return sign implies the full-eight sign for these
    # exact monodromy controls, agreeing with the universal determinant identity.
    half=s.diag(s.Rational(-2),s.Rational(-1,4))
    assert (Id+half).det()<0 and (Id-half).det()>0 and (Id-half**2).det()<0
    root=Path(__file__).resolve().parents[3]
    files=['proofs/2xn/planar_invariant_set_obstruction/PROOF.md',
           'proofs/2xn/periodic_index_alternative/PROOF.md',
           'proofs/2xn/periodic_index_alternative/QUERY_APPLICABILITY.md',
           'code/2xn/periodic_index_alternative/check_algebra.py']
    result=dict(status='PASS supporting exact algebra ONLY',started_utc=started,
        stopped_utc=datetime.now(timezone.utc).isoformat(),universal_algebra_identities=identities,
        raw_physical_inverse_jacobian_controls=physical_controls,
        actual_fixed_point_linearizations=fixed_linear_controls,
        stable_linear_return_controls=linear_return_controls,
        direct_flip_neutral_label_controls=5,half_return_sign_controls=1,
        green_index_theorem_formalized=False,finite_controls_verify_topology=False,
        solver_checks=0,worker_launches=0,compiler_calls=0,
        source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
        scope='Algebra calibration only; full analytic topology and query applicability need independent review/Lean binding before production cuts')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_hashes'}))


if __name__=='__main__':main()
