#!/usr/bin/env python3
"""Independent minimal phase1-phase4 exact all-rho point certificates."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def multiply(a,b):
    result=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):result[i+j]+=x*y
    return result


def numerator(word,rho):
    a,b,c,d,e,f=word
    left=multiply(multiply([1,a],[-rho,c]),multiply([1,e],[1,e]))
    right=multiply(multiply([1,d],[-rho,f]),multiply([1,b],[1,b]))
    return [x-y for x,y in zip(left,right)]


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc()
    data=[([1,3,10,18,6,2],[8,82,246,36],[11,69,126,0]),
          ([1,4,16,32,8,2],[14,192,736,0],[23,192,448,0])]
    records=[]
    for raw,base,slope in data:
        word=list(map(Q,raw));P0=numerator(word,Q(0));P1=numerator(word,Q(1))
        assert P0==[Q(0)]+list(map(Q,base))
        assert [x-y for x,y in zip(P1,P0)]==[Q(0)]+list(map(Q,slope))
        assert min(base+slope)>=0 and base[0]>0
        for rho in [Q(1,1000),Q(1,2),Q(1),Q(7),Q(1000)]:
            assert numerator(word,rho)==[Q(0)]+[a+rho*b for a,b in zip(base,slope)]
        records.append({'word':list(map(str,word)),'constant_coefficients':base,
                        'rho_coefficients':slope,'strict_for_every_positive_k_rho':True})
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/all_rho_six_word_exclusion/SIMPLER_POINT_CERTIFICATES.md'
    out={'status':'PASS exact all-rho point identities','started_utc':start,'stopped_utc':utc(),
         'arithmetic':'Exact unbounded Fraction polynomial identities; no solver or floating point',
         'records':records,'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Both literal scalar six-words excluded for every positive rho and finite positive column support; no full convergence or all-period theorem.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'}))


if __name__=='__main__':main()
