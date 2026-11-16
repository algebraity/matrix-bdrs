"""Exact row-exchange normalization bridge; zero solver calls."""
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
    start=datetime.now(timezone.utc).isoformat()
    k,x,rho=s.symbols('k x rho',positive=True)
    lhs=(1/k)*(1/k-1/rho)/((1+1/k)*(1+(1/k)/x)**2)
    rhs=-x*x/rho*k*(k-rho)/((1+k)*(1+k*x)**2)
    assert s.cancel(lhs-rhs)==0
    controls=0
    for kk,masses in [([Q(1,9),Q(2,3),Q(4)],[Q(2,14),Q(7,14),Q(5,14)]),
                      ([Q(1,4),Q(4),Q(1,2),Q(2)],[Q(1,6),Q(1,3),Q(1,10),Q(2,5)]),
                      ([Q(1,2),Q(100)],[Q(297,398),Q(101,398)])]:
        rr=sum(c*k/(1+k) for c,k in zip(masses,kk))/sum(c/(1+k) for c,k in zip(masses,kk))
        dual=[1/k for k in kk]
        def J(ratios,row_ratio,xx):
            return sum(c*k*(k-row_ratio)/((1+k)*(1+k*xx)**2) for c,k in zip(masses,ratios))
        def F(ratios,row_ratio,xx,yy):
            w=[c*(1+k*yy)/(1+k*xx)**2 for c,k in zip(masses,ratios)]
            return row_ratio*sum(w)/sum(k*v for k,v in zip(ratios,w))
        assert F(dual,1/rr,Q(1),Q(1))==1
        for xx in [Q(1,4),Q(1,2),Q(1),Q(2),Q(4)]:
            assert J(dual,1/rr,1/xx)==-xx*xx/rr*J(kk,rr,xx)
            for yy in [Q(1,3),Q(1),Q(3)]:
                assert F(dual,1/rr,1/xx,1/yy)*F(kk,rr,xx,yy)==1
                controls+=1
    root=Path(__file__).resolve().parents[3]
    files=['proofs/2xn/parabolic_crossing_threshold/ROW_EXCHANGE.md',
           'code/2xn/parabolic_crossing_threshold/check_row_exchange.py']
    out=dict(status='PASS exact row-exchange bridge',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),universal_identities=1,
        raw_physical_reciprocal_controls=controls,threshold_sum_controls=15,
        fixed_point_controls=3,solver_checks=0,worker_launches=0,
        source_hashes={f:hashlib.sha256((root/f).read_bytes()).hexdigest() for f in files},
        scope='Normalization invariance for the existing threshold proof, not a new cycle or global convergence theorem')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':main()
