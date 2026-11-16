#!/usr/bin/env python3
"""Independent exact minimal pair convolution for all-rho word exclusions."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def mul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out


def direct(word,rho):
    a,b,c,d,e,f=word
    first=mul(mul([1,f],[-rho,b]),mul([1,e],[1,e]))
    second=mul(mul([1,d],[-rho,f]),mul([1,a],[1,a]))
    out=[x-y for x,y in zip(first,second)]
    assert out[0]==0
    return out[1:]


def closed(word,rho):
    a,b,c,d,e,f=word;assert a==1
    return [b-f+rho*(d-f-2*e+2),
            2*e*b+b*f-2*f-d*f+rho*(1+2*d-e*e-2*e*f),
            b*e*e+2*b*e*f-f-2*d*f+rho*(d-f*e*e),
            f*(b*e*e-d)]


def mirror(word):
    d=word[3]
    return [d/word[(t+3)%6] for t in range(6)]


def guard(c):
    c0,c1,c2,c3=c
    return c0>0 and c2>0 and c3>0 and (c1>=0 or c1*c1<4*c0*c2)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc()
    words=[list(map(Q,[1,3,10,18,6,2])),list(map(Q,[1,4,16,32,8,2]))]
    expected=[
        [[Q(1),Q(2),Q(106),Q(180)],[Q(7),Q(-21),Q(52),Q(180)]],
        [[Q(2),Q(4),Q(254),Q(448)],[Q(18),Q(-27),Q(158),Q(448)]]]
    records=[]
    for index,word in enumerate(words):
        reflected=mirror(word);assert mirror(reflected)==word
        for label,w in [('original',word),('mirror',reflected)]:
            zero,one=direct(w,Q(0)),direct(w,Q(1))
            assert zero==closed(w,Q(0)) and one==closed(w,Q(1))
            assert guard(zero) and guard(one)
            if label=='original':assert [zero,one]==expected[index]
            if index==0 and label=='mirror':
                assert reflected==[Q(1),Q(3),Q(9),Q(18),Q(6),Q(9,5)]
                assert zero==[Q(6,5),Q(27,5),Q(531,5),Q(162)]
                assert one==[Q(37,5),Q(-76,5),Q(297,5),Q(162)]
            for rho in [Q(1,7),Q(1,2),Q(3,4)]:
                assert direct(w,rho)==[(1-rho)*a+rho*b for a,b in zip(zero,one)]
            records.append({'word_index':index+1,'orientation':label,'word':list(map(str,w)),
                            'rho_zero_coefficients':list(map(str,zero)),
                            'rho_one_coefficients':list(map(str,one)),
                            'rho_one_quadratic_discriminant':str(one[1]**2-4*one[0]*one[2]),
                            'strict_open_region_guard':True})
        assert word[0]==1
    assert mirror(words[1])==words[1]
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/all_rho_six_word_exclusion/PROOF.md'
    out={'status':'PASS exact endpoint certificates for two all-rho open word families',
         'started_utc':start,'stopped_utc':utc(),'arithmetic':'Exact unbounded Fractions; no solver, floating point or interval precision',
         'records':records,'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),
         'period':6,'rho_scope':'Every positive rho, by endpoint affinity and actual reciprocal row exchange',
         'solver':None,'solver_variables':0,'solver_assertions':0,
         'scope':'Open families of excluded positive scalar six-words at any finite positive column support; not a global convergence or all-period theorem.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'}))


if __name__=='__main__':main()
