#!/usr/bin/env python3
"""Try a six-row periodic state in one block of a deformed merge kernel.

The kernel is frozen to positive rational entries before correction;
row masses are exactly uniform1/6. This is guidance, never a root proof.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as dynamics
from rotating_search import utc


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('trace',type=Path)
    parser.add_argument('--block',type=int,choices=(0,1),default=1)
    parser.add_argument('--dps',type=int,default=160)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();mp.mp.dps=args.dps
    raw=args.source.read_bytes();data=json.loads(raw);b=args.trace.read_bytes();b=b[:b.rfind(b'\n')+1]
    records=[json.loads(x) for x in b.splitlines()];start=records[0]
    assert start['source_sha256']==hashlib.sha256(raw).hexdigest()
    checkpoint=next(row for row in reversed(records) if row['event']=='progress')
    parameter=Q(checkpoint['parameter']);assert 0<=parameter<=1
    values=list(map(mp.mpf,checkpoint.get('log_variables',checkpoint.get('log_state'))))[:10];assert len(values)==10
    h=start['merge_pair'][0];assert start['merge_pair'][1]==5
    seed=list(map(Q,data['seed_centers'][args.block]));assert len(seed)==6 and min(seed)>0
    kernel=[]
    for shift in range(6):
        row=[seed[(j-shift)%6] for j in range(6)];row=[dynamics.number(v/sum(row)) for v in row]
        t=dynamics.number(parameter)
        row[5]=mp.exp((1-t)*mp.log(row[5])+t*mp.log(row[h]))
        rational=[Q(mp.nstr(v,args.dps-20)) for v in row]
        kernel.append([v/sum(rational) for v in rational])
    c=([Q(1,6)-parameter/15 if j in (h,5) else Q(1,6)+parameter/30 for j in range(6)]
       if start.get('uniform_five_column_endpoint',False) else [Q(1,6)]*6)
    r=[Q(1,6)]*6;assert min(c)>0 and sum(c)==1
    K=[list(map(dynamics.number,row)) for row in kernel];rn=list(map(dynamics.number,r));cn=list(map(dynamics.number,c))
    started=utc();tolerance=mp.mpf(10)**(-(args.dps-50))
    result,error,iterations,reason=dynamics.correct(K,rn,cn,values,tolerance)
    record={'event':'stop','started_utc':started,'stopped_utc':utc(),'shape':[6,6],'period':6,
            'source_sha256':hashlib.sha256(raw).hexdigest(),'trace_prefix_sha256':hashlib.sha256(b).hexdigest(),
            'evaluator_sha256':dynamics.RUNTIME_SOURCE_SHA256,'extractor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'source_block':args.block,'merge_pair':[h,5],'parameter':str(parameter),
            'variables':10,'equations':10,'decimal_digits':args.dps,'iterations':iterations,
            'log_residual':str(error),'reason':reason,'row_marginals':'exact uniform1/6',
            'scope':'Finite six-row correction only; no row lower bound from failure'}
    if result is not None:
        record.update({'event':'approximate_candidate','kernel':[[str(v) for v in row] for row in kernel],
                       'row_marginals':list(map(str,r)),'column_marginals':list(map(str,c)),
                       'current':[mp.nstr(mp.exp(v),args.dps) for v in result[:5]]+['1'],
                       'previous':[mp.nstr(mp.exp(v),args.dps) for v in result[5:]]+['1'],
                       'verification':'Approximate only; interval root/phase separation/original realization pending'})
    assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k not in ('kernel','row_marginals','column_marginals','current','previous')}),flush=True)


if __name__=='__main__':main()
