#!/usr/bin/env python3
"""Remove a block with fixed retained total and free conditional row proportions.

The kernel is fixed rational. Only projective states and positive row
weights vary; the six temporal states need not be column rotations.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
import conditional_row_weight_model as model
from rotating_search import utc

RUNTIME_SOURCE_SHA256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--keep-block',type=int,choices=(0,1),required=True)
    parser.add_argument('--dps',type=int,default=150)
    parser.add_argument('--max-attempts',type=int,default=300)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();mp.mp.dps=args.dps
    raw=args.source.read_bytes();data=json.loads(raw)
    seeds=[list(map(Q,row)) for row in data['seed_centers']];blocks=list(map(Q,data['weight_centers']))
    assert len(seeds)==len(blocks)==2 and all(len(row)==6 and min(row)>0 for row in seeds) and min(blocks)>0
    blocks=[x/sum(blocks) for x in blocks]
    Kq=[];rq=[]
    for seed,weight in zip(seeds,blocks):
        for shift in range(6):
            row=[seed[(j-shift)%6] for j in range(6)];Kq.append([v/sum(row) for v in row]);rq.append(weight/6)
    K=[list(map(fixed.number,row)) for row in Kq];r0=list(map(fixed.number,rq));c=[mp.mpf(1)/6]*6
    q=list(map(Q,data['q']));d=q[1:]+q[:1];e=q[2:]+q[:2]
    state=[mp.log(fixed.number(x/d[-1])) for x in d[:-1]]+[mp.log(fixed.number(x/e[-1])) for x in e[:-1]]
    controlled=list(range(6*args.keep_block,6*args.keep_block+6))
    removed=[i for i in range(12) if i not in controlled]
    values=state+[mp.log(r0[i]/r0[controlled[-1]]) for i in controlled[:-1]]
    def background(parameter):return [mp.mpf(0) if i in controlled else (1-parameter)*r0[i] for i in range(12)]
    tolerance=mp.mpf(10)**(-(args.dps-50));assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(record)+'\n');out.flush()
            print(json.dumps({k:v for k,v in record.items() if k not in ('log_variables','kernel','row_marginals','column_marginals','current','previous')}),flush=True)
        emit({'event':'start','time_utc':utc(),'source':str(args.source),'source_sha256':hashlib.sha256(raw).hexdigest(),
              'checker_sha256':RUNTIME_SOURCE_SHA256,'model_sha256':hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest(),
              'source_shape':[12,6],'endpoint_shape':[6,6],'period':6,'variables':15,'equations':10,
              'retained_block':args.keep_block,'controlled_rows':controlled,'removed_rows':removed,
              'dps':args.dps,'mpmath_version':mp.__version__,
              'path':'Auxiliary probabilities=(1-t)*source; retained total=1-sum(aux); five conditional proportions free',
              'phase_guard':'six pairwise log-direction gaps at least1e-5',
              'scope':'Unrestricted phase/individual-row-mass guidance; no certified endpoint'})
        t,step,attempts=mp.mpf(0),mp.mpf('0.025'),0
        result,error,iterations,reason=model.correct(K,c,values[:],background(t),controlled,tolerance)
        if result is None:emit({'event':'initial_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        else:
            values=result
            emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_variables':list(map(str,values))})
            while t<1 and attempts<args.max_attempts:
                attempts+=1;goal=min(mp.mpf(1),t+step)
                result,error,iterations,reason=model.correct(K,c,values[:],background(goal),controlled,tolerance)
                if result is None:
                    step/=2;emit({'event':'step_failed','time_utc':utc(),'parameter':str(goal),'new_step':str(step),
                                  'residual':str(error),'iterations':iterations,'reason':reason})
                    if step<mp.mpf(2)**-80:break
                    continue
                values,t=result,goal
                emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_variables':list(map(str,values))})
                step=min(mp.mpf('0.1'),step*mp.mpf('1.35'))
            if t==1:
                row=model.weights(values,background(t),controlled,10)
                rational=[Q(mp.nstr(row[i],args.dps)) for i in controlled];rational=[x/sum(rational) for x in rational]
                kernel=[Kq[i] for i in controlled];numeric=[list(map(fixed.number,r)) for r in kernel]
                refined,error,iterations,reason=fixed.correct(numeric,list(map(fixed.number,rational)),c,values[:10],tolerance)
                if refined is not None:
                    emit({'event':'approximate_candidate','time_utc':utc(),'shape':[6,6],'period':6,
                          'kernel':[[str(v) for v in row] for row in kernel],
                          'row_marginals':list(map(str,rational)),'column_marginals':['1/6']*6,
                          'current':[mp.nstr(mp.exp(v),args.dps) for v in refined[:5]]+['1'],
                          'previous':[mp.nstr(mp.exp(v),args.dps) for v in refined[5:]]+['1'],
                          'relative_log_residual':str(error),'verification':'Approximate fixed-rational-kernel/marginal period point; interval/phase/original checks required'})
                else:emit({'event':'endpoint_recorrection_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        emit({'event':'stop','time_utc':utc(),'parameter_reached':str(t),'attempts':attempts,
              'scope':'Finite path only; no row lower bound or convergence inference'})


if __name__=='__main__':main()
