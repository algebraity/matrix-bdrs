"""Fixed exact controls for the written nonlinear row Bregman energy.

Compute the same drift in two independent rational product forms. This is
not a parameter search, cycle search, logarithm or quadrature calculation.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import hashlib,json,sys

if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)


def columns(K,a):return [sum(K[i][j]*a[i] for i in range(len(a))) for j in range(len(K[0]))]
def norm(v):return [a/sum(v) for a in v]
def H(K,r,c,a,b):
    la,lb=columns(K,a),columns(K,b)
    return [r[i]/sum(K[i][j]*c[j]*lb[j]/la[j]**2 for j in range(len(c))) for i in range(len(r))]
def prod(v):
    out=F(1)
    for a in v:out*=a
    return out
def exponent(d,L):
    v=d*L;assert v.denominator==1
    return v.numerator


def control(K,r,c,a,b):
    R=sum(r);assert R==sum(c)
    L=lcm(*(v.denominator for v in r+c))
    lr=[exponent(v,L) for v in r];lc=[exponent(v,L) for v in c];lR=exponent(R,L)
    def energy_exp(aa,bb):
        la,lb=columns(K,aa),columns(K,bb)
        U=prod(v**e for v,e in zip(la,lc))/prod(v**e for v,e in zip(aa,lr))
        T=sum(cc*vb/va for cc,vb,va in zip(c,lb,la))/R
        J=T**lR/prod((vb/va)**e for vb,va,e in zip(lb,la,lc))
        return U*J
    h=H(K,r,c,a,b)
    direct=energy_exp(h,a)/energy_exp(a,b)
    la,lb=columns(K,a),columns(K,b)
    S=sum(cc*vb/va for cc,vb,va in zip(c,lb,la));bh=[R*v/S for v in b]
    hh=H(K,r,c,a,bh);assert hh==[S*v/R for v in h]
    p=[vb/va for vb,va in zip(columns(K,bh),la)]
    q=[vh/va for vh,va in zip(columns(K,hh),la)]
    s=[aa/hn for aa,hn in zip(a,hh)]
    assert sum(cc*pp for cc,pp in zip(c,p))==sum(cc*pp*qq for cc,pp,qq in zip(c,p,q))==R
    assert sum(rr*ss for rr,ss in zip(r,s))==R
    defect=(sum(cc/qq for cc,qq in zip(c,q))/R)**lR
    defect*=prod((pp*qq**2)**e for pp,qq,e in zip(p,q,lc))
    defect*=prod(ss**e for ss,e in zip(s,lr))
    assert direct==defect and direct>0
    # Independent projective rescalings must change neither physical E nor
    # its drift. The next representative is recomputed, not presumed equal.
    assert energy_exp([3*v for v in a],[5*v for v in b])==energy_exp(a,b)
    if direct>1:sign='strict increase'
    elif direct<1:sign='strict decrease'
    else:sign='zero'
    return h,{'sign':sign,'integer_exponent':L,
              'exact_ratio_numerator':str(direct.numerator),
              'exact_ratio_denominator':str(direct.denominator)}


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    # Same fixed matrices as the earlier projective-work calibration.
    fixtures=[[[F(1,19),19],[1,1]],[[1,2,4],[3,1,2],[2,5,1]],
              [[1,2,4,8],[2,1,3,9],[3,4,1,2]],
              [[1,2,3],[2,4,6],[3,1,5]],[[1,2,3],[2,4,6],[3,6,9]],
              [[1,2,4],[3,1,2],[2,5,1],[4,3,2]]]
    records=[]
    for index,raw in enumerate(fixtures):
        K=[list(map(F,row)) for row in raw];m,n=len(K),len(K[0])
        r=norm([F(i+1) for i in range(m)]);c=norm([F(j+2) for j in range(n)])
        a=[F(i+1) for i in range(m)];b=[F(i+2,i+1) for i in range(m)]
        for depth in range(3):
            h,receipt=control(K,r,c,a,b)
            inside=True
            for v in (a,b):
                for i in range(m-1):
                    lo=r[i]/r[-1]*min(K[-1][j]/K[i][j] for j in range(n))
                    hi=r[i]/r[-1]*max(K[-1][j]/K[i][j] for j in range(n))
                    inside=inside and lo<=v[i]/v[-1]<=hi
            if depth==2:assert inside
            records.append({'fixture':index,'shape':[m,n],'depth':depth,
                            'current':list(map(str,a)),'previous':list(map(str,b)),
                            'pair_in_closed_absorbing_box':inside,**receipt})
            b,a=a,h
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/general/two_reversible_row_metrics/ROW_BREGMAN_ENERGY_TARGET.md'
    result={'status':'PASS two exact rational energy-drift formulas on fixed controls',
      'author':'agent4','started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
      'models':len(fixtures),'controls':len(records),'records':records,
      'positive_drift_controls':[{k:v for k,v in r.items() if k not in
                                 ['exact_ratio_numerator','exact_ratio_denominator']}
                                for r in records if r['sign']=='strict increase'],
      'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
      'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
      'arithmetic':'Unbounded Fraction products; direct exp(L E) ratio versus independently normalized information-defect formula. No logs, quadrature or eigenvalues.',
      'solver_calls':0,'compiler_calls':0,'worker_launches':0,
      'scope':'Finite controls only. Negative controls do not prove the proposed global inequality. Any positive drift only obstructs this pointwise candidate on a domain containing that exact pair; no divergence or cycle follows.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['records','positive_drift_controls']}))
    print(json.dumps(result['positive_drift_controls']))


if __name__=='__main__':main()
