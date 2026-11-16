#!/usr/bin/env python3
"""Two exact positive original steps and directed signs of two proposed energies."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import argparse,hashlib,json
import mpmath as mp

def dyadic(t):
    sign,mantissa,exponent,_=t
    return (-1 if sign else 1)*F(mantissa)*F(2)**exponent

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();started=datetime.now(timezone.utc).isoformat()
    k=[F(2)**-40,F(2)**40];c=[F(1,4),F(3,4)];rho=F(1,3);a=rho/(1+rho);x=F(1)
    mp.iv.dps=180
    def iv(q):return mp.iv.mpf(q.numerator)/mp.iv.mpf(q.denominator)
    def stats(w):
        P=[kj*w/(1+kj*w) for kj in k];p=sum(cj*pj for cj,pj in zip(c,P))
        var=sum(cj*(pj-p)**2 for cj,pj in zip(c,P))
        assert var==c[0]*c[1]*(P[1]-P[0])**2
        mu=var/(p*(1-p));assert 0<p<1 and 0<mu<1
        return p,mu
    def V(w):return sum(iv(cj)*mp.iv.log(iv(1+kj*w)) for kj,cj in zip(k,c))-iv(a)*mp.iv.log(iv(w))
    def mu_direct(w,v):
        p,mu=stats(w)
        return V(w)+iv(mu)*(mp.iv.log(iv(1-p+p*v/w))+iv(p)*mp.iv.log(iv(w/v)))
    def mu_simplified(w,v):
        p,mu=stats(w)
        return V(w)+iv(mu)*(mp.iv.log(iv((1-p)*w+p*v))-iv(1-p)*mp.iv.log(iv(w))-iv(p)*mp.iv.log(iv(v)))
    def arc(w,v):
        ratio=(1+k[1]*w)*(1+k[0]*v)/((1+k[0]*w)*(1+k[1]*v))
        return V(w)+iv(c[0]*c[1]/2)*mp.iv.log(iv(ratio))**2
    cases=[]
    for name,y,energies,threshold in [
        ('mu_weighted_row_kinetic',F(1,729),[('direct',mu_direct),('simplified',mu_simplified)],F(1,2)),
        ('intrinsic_arc_kinetic',F(1,59049),[('exact_antiderivative',arc)],F(1,4))]:
        weights=[cj*(1+kj*y)/(1+kj*x)**2 for kj,cj in zip(k,c)]
        z=rho*sum(weights)/sum(kj*w for kj,w in zip(k,weights))
        assert all(rho/max(k)<w<rho/min(k) for w in [x,y,z])
        qx=[cj/(1+kj*x) for cj,kj in zip(c,k)];qy=[cj/(1+kj*y) for cj,kj in zip(c,k)]
        K=[k,[F(1),F(1)]];A=[x,F(1)];r=[a,1-a]
        M=[[A[i]*K[i][j]*qx[j] for j in range(2)] for i in range(2)]
        aux=[qx[j]/qy[j] for j in range(2)]
        assert min(aux)>0 and min(v for row in M for v in row)>0
        assert [sum(M[i][j] for i in range(2)) for j in range(2)]==c
        actual=[r[i]/sum(M[i][j]*aux[j] for j in range(2)) for i in range(2)]
        assert actual[0]*A[0]/(actual[1]*A[1])==z
        bounds={}
        for label,E in energies:
            lo,hi=map(dyadic,(E(z,x)-E(x,y))._mpi_);assert lo>threshold
            bounds[label]=dict(lower=str(lo),upper=str(hi),threshold=str(threshold))
        cases.append(dict(name=name,current=str(x),previous=str(y),next=str(z),bounds=bounds,
                          positive_input=[[str(v) for v in row] for row in M],positive_start=list(map(str,aux))))
    proof=Path('proofs/2xn/plateau_energy_obstructions/PROOF.md')
    rec=dict(status='PASS: both proposed energies increase',started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        k=list(map(str,k)),c=list(map(str,c)),rho=str(rho),interval_decimal_digits=mp.iv.dps,mpmath_version=mp.__version__,
        arithmetic='Exact unbounded Fractions and180-decimal-digit directed intervals',cases=cases,
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Two candidate-energy obstructions on valid original two-column updates; no nonconvergence or periodic orbit.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(rec,indent=2)+'\n')
    print(json.dumps({k:rec[k] for k in ['status','started_utc','stopped_utc','checker_sha256','proof_sha256','interval_decimal_digits','scope']},indent=2))
if __name__=='__main__':main()
