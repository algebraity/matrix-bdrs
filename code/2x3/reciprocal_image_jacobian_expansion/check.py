"""Exact reachable reciprocal-symmetric2x3 transient derivative control."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json
from pathlib import Path


def now():return datetime.now(timezone.utc).isoformat()


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();assert not args.output.exists();start=now()
    k=[F(1,256),F(1),F(256)];c=[F(256,513),F(1,513),F(256,513)];r=[F(1,2)]*2
    assert sum(c)==sum(r)==1 and min(k+c+r)>0 and k[0]*k[2]==1 and c[0]==c[2]
    def parts(x,y):
        weights=[cc*(1+kk*y)/(1+kk*x)**2 for cc,kk in zip(c,k)]
        return sum(weights),sum(kk*ww for kk,ww in zip(k,weights))
    def step(x,y):
        n,d=parts(x,y);assert n>0 and d>0;return n/d
    u,y=F(1,128),F(1,16);x=step(y,u);assert x==F(241927193,636163993);z=step(x,y)
    assert all(F(1,256)<v<F(256) for v in [u,y,x,z])
    assert step(1/x,1/y)==1/z
    n,d=parts(x,y)
    nx=-2*sum(cc*kk*(1+kk*y)/(1+kk*x)**3 for cc,kk in zip(c,k))
    dx=-2*sum(cc*kk*kk*(1+kk*y)/(1+kk*x)**3 for cc,kk in zip(c,k))
    ny=sum(cc*kk/(1+kk*x)**2 for cc,kk in zip(c,k));dy=sum(cc*kk*kk/(1+kk*x)**2 for cc,kk in zip(c,k))
    a,b=x*(nx/n-dx/d),y*(dy/d-ny/n)
    assert a>F(389,200) and F(9,10)<b<F(13,14)
    assert 1+b-a < -F(23,1400)
    assert F(121,100)-F(11,10)*a+b < -F(13,14000)
    assert 1+F(13,14)-F(389,200)==-F(23,1400)
    assert F(121,100)-F(11,10)*F(389,200)+F(13,14)==-F(13,14000)
    def profile(v):return [cc/(1+kk*v) for cc,kk in zip(c,k)]
    qu,qy,qx=profile(u),profile(y),profile(x);K=[k,[F(1)]*3]
    matrix=[[kk*qq for kk,qq in zip(row,qy)] for row in K];auxiliary=[a/bb for a,bb in zip(qy,qu)]
    ru=[mass/sum(mm*vv for mm,vv in zip(row,auxiliary)) for mass,row in zip(r,matrix)]
    vn=[c[j]/sum(matrix[i][j]*ru[i] for i in range(2)) for j in range(3)]
    next_matrix=[[ru[i]*matrix[i][j]*vn[j] for j in range(3)] for i in range(2)]
    assert next_matrix==[[c[j]*k[j]*x/(1+k[j]*x) for j in range(3)],[c[j]/(1+k[j]*x) for j in range(3)]]
    expected=[q/p for q,p in zip(qx,qy)];assert all(vn[j]*expected[0]==vn[0]*expected[j] for j in range(3))
    assert min(auxiliary+ru+vn)>0 and all(mm>0 for row in matrix+next_matrix for mm in row)
    def dyadic_bounds(q):
        den=2**30;n=q.numerator*den//q.denominator;lo,hi=F(n,den),F(n+1,den);assert lo<=q<hi;return [str(lo),str(hi)]
    root=Path(__file__).resolve().parents[3];files=['proofs/2x3/reciprocal_image_jacobian_expansion/PROOF.md','code/2x3/reciprocal_image_jacobian_expansion/check.py']
    out=dict(status='PASS exact reachable reciprocal-symmetric2x3 local expansion',started_utc=start,stopped_utc=now(),arithmetic='Unbounded Fraction finite sums/derivatives/original update; no eigensolver',matrix_shape='2x3',period_searched=None,physical_data={'ratios':[str(v) for v in k],'column_masses':[str(v) for v in c],'row_masses':[str(v) for v in r]},incoming={'older':str(u),'previous':str(y),'current':str(x)},a_bounds=dyadic_bounds(a),b_bounds=dyadic_bounds(b),jury_failure_bounds=dyadic_bounds(a-1-b),expanding_eigenvalue_strict_lower='11/10',one_literal_original_update_checked=True,all_four_states_in_physical_image=True,solver_checks=0,source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},scope='Transient derivative obstruction only, even in a class with no-six analytic theorem. No actual periodic orbit, nonconvergence, full-state eigenvalue or global theorem.')
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':main()
