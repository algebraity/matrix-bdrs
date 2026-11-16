"""Exact transient log-pair expansion at one frozen positive-history fixture."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    k = [F(2)**a for a in [27,22,18,53,-2]]
    c = [F(a,68736352257) for a in [1,2**16,2**36,2**24,2**15]]
    rho, r = F(1,512), [F(1,513),F(512,513)]
    assert min(k+c+r)>0 and sum(c)==sum(r)==1 and r[0]/r[1]==rho

    def parts(x,y):
        w = [cc*(1+kk*y)/(1+kk*x)**2 for kk,cc in zip(k,c)]
        return sum(w),sum(kk*ww for kk,ww in zip(k,w))

    def step(x,y):
        n,d = parts(x,y)
        assert n>0 and d>0
        return rho*n/d

    older,y = F(2)**-26,F(2)**-20
    x,z = step(y,older),None
    z = step(x,y)
    lower,upper = rho/max(k),rho/min(k)
    assert (lower,upper)==(F(2)**-62,F(1,128))
    assert all(lower<a<upper for a in [older,y,x,z])

    def moment(x,n):
        return sum(cc*kk**n/(1+kk*x)**2 for kk,cc in zip(k,c))

    aa,bb,cc = [moment(y,n) for n in range(3)]
    assert rho*bb/cc < x < rho*aa/bb
    incoming_inverse = (rho*aa-x*bb)/(x*cc-rho*bb)
    assert incoming_inverse==older
    n,d = parts(x,y)
    nx = -2*sum(cc*kk*(1+kk*y)/(1+kk*x)**3 for kk,cc in zip(k,c))
    dx = -2*sum(cc*kk**2*(1+kk*y)/(1+kk*x)**3 for kk,cc in zip(k,c))
    ny,dy = moment(x,1),moment(x,2)
    a,b = x*(nx/n-dx/d),y*(dy/d-ny/n)
    assert a>F(37,20) and F(7,10)<b<F(3,4)
    assert 1+b-a < -F(1,10)
    assert F(25,16)-F(5,4)*a+b < 0
    assert F(25,16)-F(5,4)*F(37,20)+F(3,4)==0

    def profile(w):
        return [mass/(1+ratio*w) for mass,ratio in zip(c,k)]

    q0,q1,q2 = profile(older),profile(y),profile(x)
    K = [k,[F(1)]*5]
    M = [[kk*q for kk,q in zip(row,q1)] for row in K]
    v = [q/p for q,p in zip(q1,q0)]
    ru = [mass/sum(mm*vv for mm,vv in zip(row,v)) for mass,row in zip(r,M)]
    vn = [c[j]/sum(M[i][j]*ru[i] for i in range(2)) for j in range(5)]
    Mn = [[ru[i]*M[i][j]*vn[j] for j in range(5)] for i in range(2)]
    assert all(mm>0 for row in M+Mn for mm in row) and min(v+vn+ru)>0
    expected = [q/p for q,p in zip(q2,q1)]
    assert all(vn[j]*expected[0]==vn[0]*expected[j] for j in range(5))
    for i in range(2):
        scale = Mn[i][0]/(K[i][0]*q2[0])
        assert scale>0
        assert all(Mn[i][j]==scale*K[i][j]*q2[j] for j in range(5))
    assert all(sum(Mn[i][j] for i in range(2))==c[j] for j in range(5))

    def dyadic_interval(q):
        den=2**30
        low=(q.numerator*den)//q.denominator
        l,h=F(low,den),F(low+1,den)
        assert l<=q<h
        return [str(l),str(h)]

    root=Path(__file__).resolve().parents[3]
    files=['proofs/2xn/image_jacobian_expansion/PROOF.md',
           'code/2xn/image_jacobian_expansion/check.py',
           'proofs/2xn/secant_metric_image_energy_obstruction/PROOF.md']
    out={'status':'PASS exact transient image Jacobian expansion',
         'started_utc':start,'stopped_utc':now(),
         'arithmetic':'Exact unbounded Fraction sums, derivatives, original updates and comparisons',
         'shape':'2x5','period_searched':None,'positive_predecessor_exactly_reconstructed':True,
         'all_four_scalar_states_in_physical_image_interval':True,
         'one_literal_original_update_checked':True,
         'a_interval':dyadic_interval(a),'b_interval':dyadic_interval(b),
         'a_minus_one_minus_b_interval':dyadic_interval(a-1-b),
         'a_strict_lower':'37/20','b_strict_bounds':['7/10','3/4'],
         'expanding_real_eigenvalue_strict_lower':'5/4',
         'source_hashes':{p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'One reachable transient projective pair derivative only. No periodic orbit, nonconvergence, full original-state Jacobian claim or global two-row theorem.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':
    main()
