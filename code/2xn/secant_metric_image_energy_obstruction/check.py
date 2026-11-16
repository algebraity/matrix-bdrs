#!/usr/bin/env python3
"""Directed rectangle enclosure of one OLD metric length and exact original transitions."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
from itertools import combinations
import argparse,hashlib,json,sys
import mpmath as mp

def dyadic(t):
    sign,mantissa,exponent,_=t
    return (-1 if sign else 1)*F(mantissa)*F(2)**exponent

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();started=datetime.now(timezone.utc).isoformat();sys.set_int_max_str_digits(0)
    k=[F(2)**e for e in [27,22,18,53,-2]]
    c=[F(v,68736352257) for v in [1,2**16,2**36,2**24,2**15]]
    rho=F(1,512);a=rho/(1+rho);r=[a,1-a];older=F(2)**-26;previous=F(2)**-20
    def step(x,y):
        wt=[cj*(1+kj*y)/(1+kj*x)**2 for kj,cj in zip(k,c)]
        return rho*sum(wt)/sum(kj*w for kj,w in zip(k,wt))
    current=step(previous,older);following=step(current,previous)
    assert sum(c)==sum(r)==1 and min(k+c+r)>0
    assert all(rho/max(k)<v<rho/min(k) for v in [older,previous,current,following])
    assert current<previous
    p_exact=lambda x:sum(cj*kj*x/(1+kj*x) for kj,cj in zip(k,c))
    assert p_exact(current)>a
    # Two literal ORIGINAL steps, rather than only the reduced formulas.
    K=[k,[F(1)]*len(k)];A=[previous,F(1)]
    Q=lambda x:[cj/(1+kj*x) for kj,cj in zip(k,c)]
    q=Q(previous);qold=Q(older);aux=[v/w for v,w in zip(q,qold)]
    X=[[A[i]*K[i][j]*q[j] for j in range(len(k))] for i in range(2)]
    initial_matrix=[row[:] for row in X];initial_aux=aux[:]
    for expected in [current,following]:
        u=[r[i]/sum(X[i][j]*aux[j] for j in range(len(k))) for i in range(2)]
        v=[c[j]/sum(X[i][j]*u[i] for i in range(2)) for j in range(len(k))]
        A=[A[i]*u[i] for i in range(2)]
        X=[[u[i]*X[i][j]*v[j] for j in range(len(k))] for i in range(2)];aux=v
        assert A[0]/A[1]==expected and min(A+u+v)>0
        assert [sum(X[i][j] for i in range(2)) for j in range(len(k))]==c
    mp.iv.dps=150
    def iv(q):return mp.iv.mpf(q.numerator)/mp.iv.mpf(q.denominator)
    def potential_gain(x,z):
        return sum(iv(cj)*mp.iv.log(iv((1+kj*z)/(1+kj*x))) for kj,cj in zip(k,c))-iv(a)*mp.iv.log(iv(z/x))
    potential=potential_gain(current,following);plo,phi=map(dyadic,potential._mpi_);assert plo>F(1,400)
    ratio=F(129,128);left=current;upper=F(0);rectangles=0;digest=hashlib.sha256();gminimum=None
    while left<previous:
        right=min(previous,left*ratio)
        Xiv=mp.iv.mpf([iv(left).a,iv(right).b])
        P=[iv(kj)*Xiv/(1+iv(kj)*Xiv) for kj in k]
        p=sum(iv(cj)*v for cj,v in zip(c,P));one_minus_p=1-p
        assert dyadic(p._mpi_[0])>a and dyadic(one_minus_p._mpi_[0])>0
        variance=sum(iv(c[i]*c[j]*(k[i]-k[j])**2)*Xiv**2/
            ((1+iv(k[i])*Xiv)**2*(1+iv(k[j])*Xiv)**2) for i,j in combinations(range(len(k)),2))
        mu=variance/(p*one_minus_p)
        g=mp.iv.log(p/(iv(rho)*one_minus_p));glow=dyadic(g._mpi_[0]);assert glow>0
        ell=(p-iv(a))/g;metric=mu*ell
        assert dyadic(metric._mpi_[0])>0
        bound=dyadic((mp.iv.sqrt(metric)/Xiv)._mpi_[1]);assert bound>0
        upper+=(right-left)*bound
        digest.update((str(left)+'|'+str(right)+'|'+str(bound)+'\n').encode())
        gminimum=glow if gminimum is None else min(gminimum,glow)
        rectangles+=1;left=right
    assert rectangles==624 and upper<F(1,20)
    energy_lower=plo-upper**2/2;assert energy_lower>F(1,800)
    proof=Path('proofs/2xn/secant_metric_image_energy_obstruction/PROOF.md')
    rec=dict(status='PASS: corrected energy increases>1/800 on a positive-image actual pair',
        started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        arithmetic='Exact unbounded Fractions and150-decimal-digit directed interval rectangles',
        interval_decimal_digits=mp.iv.dps,mpmath_version=mp.__version__,
        k=list(map(str,k)),c=list(map(str,c)),r=list(map(str,r)),rho=str(rho),
        older=str(older),previous=str(previous),current=str(current),following=str(following),
        all_four_states_inside_attainable_interval=True,positive_pair_image=True,
        initial_matrix=[[str(v) for v in row] for row in initial_matrix],initial_auxiliary=list(map(str,initial_aux)),
        two_original_row_ratios_verified=True,
        partition=dict(ratio=str(ratio),rectangles=rectangles,endpoint_bound_sha256=digest.hexdigest(),
            exact_Riemann_upper=str(upper),strict_upper_threshold='1/20',minimum_positive_log_denominator_lower=str(gminimum)),
        potential_gain=dict(lower=str(plo),upper=str(phi),strict_lower_threshold='1/400'),
        energy_gain_strict_lower=str(energy_lower),asserted_energy_gain_strict_lower='1/800',
        solver=None,solver_variables=0,solver_assertions=0,
        scope='One image-restricted candidate-energy obstruction after two exact original updates; no periodic or nonconvergence claim.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(rec,indent=2)+'\n')
    print(json.dumps({k:rec[k] for k in ['status','started_utc','stopped_utc','checker_sha256','proof_sha256','interval_decimal_digits','scope']},indent=2))
if __name__=='__main__':main()
