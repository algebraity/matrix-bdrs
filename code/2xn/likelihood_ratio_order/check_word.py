#!/usr/bin/env python3
"""Exact abstract six-word control; no physical/Stieltjes feasibility claim."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path


def utc():return datetime.now(timezone.utc).isoformat()


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();start=utc()
    word=list(map(Q,[1,3,10,18,6,2]))
    a,b,c,d,e,f=word
    assert a==1 and a<=f<b<e<c<=d
    assert b*d*f*f<a*e*c*c
    rows=[]
    for i in range(6):
        for j in range(6):
            if i==j:continue
            x,y=word[i],word[(i-1)%6]
            u,v=word[j],word[(j-1)%6]
            dx,dy=x-u,y-v
            A=(dy-2*dx,dy*(x+u)-2*dx*(y+v),dy*x*u-2*dx*y*v)
            A0,A1,A2=A
            guard=A0<=0 and A2<=0 and (A1<=0 or A1*A1<=4*A0*A2)
            outA,outB=word[(i+1)%6],word[(j+1)%6]
            if guard:
                assert outA>=outB
                if any(A):assert outA>outB
            rows.append({'phase_A':i,'phase_B':j,'A':list(map(str,A)),
                         'guard':guard,'next_A':str(outA),'next_B':str(outB)})
    assert len(rows)==30
    root=Path(__file__).resolve().parents[3]
    result={'status':'PASS abstract word survives all stated necessary tests',
            'started_utc':start,'stopped_utc':utc(),'arithmetic':'Exact unbounded Fraction comparisons',
            'word':list(map(str,word)),'product_left':str(b*d*f*f),'product_right':str(a*e*c*c),
            'ordered_phase_pairs':30,'pair_records':rows,
            'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'original_main_checker_sha256':hashlib.sha256((root/'code/2xn/likelihood_ratio_order/check.py').read_bytes()).hexdigest(),
            'solver':None,'solver_variables':0,'solver_assertions':0,
            'scope':'The temporal order, strict opposite-product and all30 likelihood-order implications do not exclude every abstract six-word. No positive kernel/masses/T or BDRS orbit is supplied or asserted.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='pair_records'}))


if __name__=='__main__':main()
