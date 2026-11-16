#!/usr/bin/env python3
"""Exact fixed-fixture calibration; no search or floating logarithms.

Raw kappa values are built from normalized physical conditionals.
The pair/polynomial branch is evaluated independently with Fractions.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json
from itertools import combinations
from pathlib import Path


def multiply(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):out[i+j]+=a*b
    return out


def evaluate(p,y):
    return sum(a*y**i for i,a in enumerate(p))


def conditional_kappa(k,c,x,y):
    def rows(z):
        raw1=[v/(1+t*z) for t,v in zip(k,c)]
        raw0=[t*v for t,v in zip(k,raw1)]
        return [[v/sum(raw0) for v in raw0],[v/sum(raw1) for v in raw1]]
    current,previous=rows(x),rows(y)
    return [sum(a*a/b for a,b in zip(p,q)) for p,q in zip(current,previous)]


def grouped(k,c):
    groups={}
    for t,v in zip(k,c):groups[t]=groups.get(t,F(0))+v
    keys=sorted(groups)
    return keys,[groups[t] for t in keys]


def polynomial(k,c,x):
    d=len(k)
    A=[1+t*x for t in k]
    W1=sum(v/a for v,a in zip(c,A))
    W0=sum(t*v/a for t,v,a in zip(k,c,A))
    weights=[v/a**2 for v,a in zip(c,A)]
    p=[F(0)]*max(1,d-1)
    for i,j in combinations(range(d),2):
        term=[weights[i]*weights[j]*(k[i]-k[j])**2*(W0**2-k[i]*k[j]*W1**2)]
        for l in range(d):
            if l not in [i,j]:term=multiply(term,[1,k[l]])
        for n,v in enumerate(term):p[n]+=v
    return p,W0,W1,weights


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    # These fixed physical supports occur in earlier accepted controls.
    controls=[([3,3],[1,2]),([F(1,19),19],[1,1]),
              ([F(22,3),F(2,3)],[1,1]),
              ([F(1,256),1,256],[256,1,256]),
              ([F(1,9),F(2,3),4],[2,7,5]),
              ([1,1,2,2,4],[1,2,3,4,5]),
              ([2**27,2**22,2**18,2**53,F(1,4)],[1,2**16,2**36,2**24,2**15])]
    xs=list(map(F,[F(1,8),1,F(9,8),5]))
    ys=list(map(F,[F(1,4),1,F(9,8),7]))
    counts=dict(models=0,current_models=0,raw_grouping=0,raw_pair_polynomial=0,
                derivative_identities=0,three_class_covariances=0,
                three_class_sign_cases=0,three_class_increasing_pairs=0,
                identically_zero_controls=0)
    sign_cases=set()
    for rawk,rawc in controls:
        rawk,rawc=list(map(F,rawk)),list(map(F,rawc))
        k,c=grouped(rawk,rawc)
        d=len(k)
        for x in xs:
            p,W0,W1,v=polynomial(k,c,x)
            A=[1+t*x for t in k]
            dW0=-sum(cc*kk**2/aa**2 for kk,cc,aa in zip(k,c,A))
            dW1=-sum(cc*kk/aa**2 for kk,cc,aa in zip(k,c,A))
            derivative=(dW0*W1-W0*dW1)/W1**2
            pair=-sum(c[i]*c[j]*(k[i]-k[j])**2/(A[i]**2*A[j]**2)
                      for i,j in combinations(range(d),2))/W1**2
            assert derivative==pair
            assert derivative<0 if d>=2 else derivative==0
            counts['derivative_identities']+=1
            previous_phi=[]
            if d==3:
                Z=[]
                H=k[0]*k[1]*k[2]*W1**2
                h=[W0**2-H/t for t in k]
                for l in range(3):
                    i,j=[i for i in range(3) if i!=l]
                    Z.append(v[i]*v[j]*(k[i]-k[j])**2)
                Z0,Z1=sum(Z),sum(a*b for a,b in zip(Z,k))
                L,M=sum(a*b for a,b in zip(Z,h)),sum(a*b*cc for a,b,cc in zip(Z,k,h))
                assert p==[L,M]
                covariance=H*sum(Z[i]*Z[j]*(k[i]-k[j])**2/(k[i]*k[j])
                                 for i,j in combinations(range(3),2))
                assert M*Z0-L*Z1==covariance>0
                assert L!=0 or M!=0
                if L>=0:
                    assert M>0;case='all positive'
                elif M<=0:
                    assert L<0;case='all negative'
                else:
                    assert L<0<M;case='negative-to-positive root'
                    root=-L/M
                    assert root>0 and evaluate(p,root)==0
                sign_cases.add(case)
                counts['three_class_covariances']+=1
                counts['three_class_sign_cases']+=1
            if not any(p):counts['identically_zero_controls']+=1
            for y in ys:
                raw=conditional_kappa(rawk,rawc,x,y)
                kap=conditional_kappa(k,c,x,y)
                assert raw==kap and all(v>=1 for v in kap)
                counts['raw_grouping']+=2
                Q=F(1)
                for t in k:Q*=1+t*y
                rhs=(x-y)**2*evaluate(p,y)/(W0**2*W1**2*Q)
                assert kap[1]-kap[0]==rhs
                counts['raw_pair_polynomial']+=1
                if x==y:assert kap==[1,1]
                if d==3:previous_phi.append((y,evaluate(p,y)/(Z0+Z1*y)))
            if d==3:
                previous_phi.sort()
                for (y,a),(z,b) in zip(previous_phi,previous_phi[1:]):
                    assert y<z and a<b
                    counts['three_class_increasing_pairs']+=1
            counts['current_models']+=1
        counts['models']+=1
    assert counts['identically_zero_controls']>=1
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/conditional_kappa_sign/PROOF.md'
    record=dict(status='PASS exact conditional-sign calibration',author='agent4',
        started_utc=start,finished_utc=datetime.now(timezone.utc).isoformat(),counts=counts,
        observed_three_class_sign_cases=sorted(sign_cases),
        proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
        checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        arithmetic='Unbounded Fraction probabilities and polynomial convolution; no logarithms/floats',
        solver_checks=0,worker_launches=0,compiler_calls=0,
        scope='Finite implementation controls after universal analytic derivation; no branch-work, energy, crossing-return, higher-period or global convergence conclusion.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record))


if __name__=='__main__':main()
