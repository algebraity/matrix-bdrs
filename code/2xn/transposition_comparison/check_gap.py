#!/usr/bin/env python3
"""Exact finite calibration of the uniform velocity-gap inequality."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json

ROOT=Path(__file__).resolve().parents[3]


def main():
    start=datetime.now(timezone.utc).isoformat(timespec='microseconds')
    supports=[[Q(1)],[Q(3)]*3,[Q(1),Q(2),Q(4)],
              [Q(2)**v for v in [-28,-31,13,34,25]],
              [Q(2)**v for v in [20,-6,-24,-35,-17]]]
    cases=cells=0
    for k in supports:
        weights=list(map(Q,range(1,len(k)+1)))
        c=[v/sum(weights) for v in weights]
        for rho in [Q(1,16),Q(1),Q(8)]:
            for x,y in [(Q(1),Q(1)),(Q(1,2),Q(3,4)),(Q(2)**-30,Q(2)**30),
                        (Q(16384),Q(2147483648)),(Q(9,1879048192),Q(96))]:
                alpha=(x-y)**2/(x*y)
                bound=1+alpha/4
                actual=[c[j]*(1+k[j]*y)/(1+k[j]*x)**2 for j in range(len(k))]
                dual=[c[j]/(1+k[j]*x*x/y) for j in range(len(k))]
                for j in range(len(k)):
                    p=k[j]*x/(1+k[j]*x)
                    assert actual[j]/dual[j]==1+alpha*p*(1-p)
                    assert 1<=actual[j]/dual[j]<=bound
                    cells+=1
                ha=[rho/sum(k[j]*actual[j] for j in range(len(k))),1/sum(actual)]
                hd=[rho/sum(k[j]*dual[j] for j in range(len(k))),1/sum(dual)]
                assert all(1/bound<=ha[i]/hd[i]<=1 for i in range(2))
                fa,fd=ha[0]/ha[1],hd[0]/hd[1]
                a=sum(c[j]/(1+k[j]*x)**2 for j in range(len(k)))
                b=sum(c[j]*k[j]/(1+k[j]*x)**2 for j in range(len(k)))
                cc=sum(c[j]*k[j]**2/(1+k[j]*x)**2 for j in range(len(k)))
                assert fa==rho*(a+y*b)/(b+y*cc)
                q=x*x/y
                assert fd==rho*sum(c[j]/(1+k[j]*q) for j in range(len(k)))/sum(c[j]*k[j]/(1+k[j]*q) for j in range(len(k)))
                assert max(fa/fd,fd/fa)<=bound==(x+y)**2/(4*x*y)
                cases+=1
    proof=ROOT/'proofs/2xn/transposition_comparison/VELOCITY_GAP.md'
    record={'agent':'Agent2','started':start,'stopped':datetime.now(timezone.utc).isoformat(timespec='microseconds'),
            'status':'PASS exact identity and multiplicative gap bounds','cases':cases,'cells':cells,
            'arithmetic':'Exact Fraction; no project/solver imports','solver':None,
            'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'proof_sha256':sha256(proof.read_bytes()).hexdigest(),
            'scope':'Universal quadratic log-velocity comparison uses complete proof; finite checks are calibration, no global convergence claim.'}
    out=ROOT/'results/2xn/transposition_comparison/gap_exact_check.json'
    out.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record,indent=2),flush=True)


if __name__=='__main__':main()
