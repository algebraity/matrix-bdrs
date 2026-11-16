#!/usr/bin/env python3
"""Exact finite bounded-moment/output-extrapolation gap checks; no logs or solver."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import argparse,hashlib,json


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True)
    args=ap.parse_args();start=datetime.now(timezone.utc).isoformat();cases=0;components=0
    supports=[[F(1)],[F(3)]*3,[F(1),F(2),F(4)],
        [F(2)**e for e in [-28,-31,13,34,25]],
        [F(2)**e for e in [20,-6,-24,-35,-17]]]
    for k in supports:
        weights=list(map(F,range(1,len(k)+1)));c=[v/sum(weights) for v in weights]
        for rho in [F(1,16),F(1),F(8)]:
            for x,y in [(F(1),F(1)),(F(1,2),F(3,4)),(F(2)**-30,F(2)**30),
                         (F(16384),F(2147483648)),(F(9,1879048192),F(96))]:
                L=[1+kj*x for kj in k];Lprev=[1+kj*y for kj in k]
                m,M=min(F(1),y/x),max(F(1),y/x);cap=(m+M)**2/(4*m*M)
                ratios=[];ordinary=[]
                for kval,r in [(k,rho),([F(1)]*len(k),F(1))]:
                    den=sum(kval[j]*c[j]/L[j] for j in range(len(k)))
                    prevden=sum(kval[j]*c[j]/Lprev[j] for j in range(len(k)))
                    tangent=sum(kval[j]*c[j]*Lprev[j]/L[j]**2 for j in range(len(k)))
                    omega=[kval[j]*c[j]/L[j]/den for j in range(len(k))]
                    s=[Lprev[j]/L[j] for j in range(len(k))]
                    assert sum(omega)==1 and all(m<=sj<=M for sj in s)
                    U=sum(w*sj for w,sj in zip(omega,s));V=sum(w/sj for w,sj in zip(omega,s))
                    assert U*V==tangent*prevden/den**2 and 1<=U*V<=cap
                    H=r/tangent;out=r*prevden/den**2
                    assert H/out==1/(U*V) and 1/cap<=H/out<=1
                    ratios.append(H/out);ordinary.append(out);components+=1
                assert 1/cap<=ratios[0]/ratios[1]<=cap
                assert cap==(x+y)**2/(4*x*y)
                cases+=1
    proof=Path('proofs/mxn/differential_sinkhorn_comparison/VELOCITY_GAP.md')
    result=dict(status='PASS',started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        cases=cases,row_components=components,arithmetic='Exact unbounded Fractions',
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Finite rational calibration; universal log/Hilbert comparison uses complete proof, no convergence assertion.')
    assert not args.out.exists();args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))


if __name__=='__main__':main()
