#!/usr/bin/env python3
"""Continue a six-phase state until two row directions coincide.

All physical row probabilities remain positive. At the endpoint the
proportional rows are compressed and a fixed rational new model is
recorrected before emission. Independent certification is still required.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import mpmath as mp

import merge_six_columns as fixed
import periodic_row_merge_controls as model

RUNTIME_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA256 = hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()
FULL_MODEL_SHA256 = hashlib.sha256(Path(model.full.__file__).read_bytes()).hexdigest()


def utc():
    return datetime.now(timezone.utc).isoformat()


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--removed-row',type=int,required=True)
    parser.add_argument('--target-row',type=int,required=True)
    parser.add_argument('--dps',type=int,default=150)
    parser.add_argument('--max-attempts',type=int,default=300)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    assert args.dps >= 100 and args.max_attempts >= 1
    mp.mp.dps=args.dps
    raw=args.source.read_bytes()
    data=json.loads(raw)
    kq=[list(map(Q,row)) for row in data['kernel']]
    rq,cq=list(map(Q,data['row_marginals'])),list(map(Q,data['column_marginals']))
    m,n=data['shape'];d=n-1;sd=2*d
    assert m == len(kq) == len(rq) and n == len(cq) and m >= 3 and n >= 2
    assert all(len(row)==n and min(row)>0 for row in kq)
    assert min(rq)>0 and min(cq)>0 and sum(rq)==sum(cq)==1 and data['period']==6
    removed,target=args.removed_row,args.target_row
    assert 0 <= removed < m and 0 <= target < m and removed != target
    base=[list(map(fixed.number,row)) for row in kq]
    r0,c=list(map(fixed.number,rq)),list(map(fixed.number,cq))
    centers=list(map(Q,data['state_centers']))
    assert len(centers)==sd and min(centers)>0
    values=[mp.log(fixed.number(x)) for x in centers]
    values += [mp.log(r0[i]/r0[-1]) for i in range(m-1)]
    values += [mp.mpf(0)]*(d*(m-1))
    tolerance=mp.mpf(10)**(-(args.dps-50))
    live=[i for i in range(m) if i != removed]
    assert not args.output.exists()
    args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(record)+'\n');out.flush()
            omitted=('log_variables','kernel','row_marginals','column_marginals','current','previous')
            print(json.dumps({k:v for k,v in record.items() if k not in omitted}),flush=True)

        emit({'event':'start','time_utc':utc(),'source':str(args.source),
              'source_sha256':hashlib.sha256(raw).hexdigest(),'checker_sha256':RUNTIME_SHA256,
              'model_sha256':MODEL_SHA256,'full_model_sha256':FULL_MODEL_SHA256,
              'base_evaluator_sha256':fixed.RUNTIME_SOURCE_SHA256,
              'source_shape':[m,n],'endpoint_shape':[m-1,n],'period':6,
              'merged_rows':[removed,target],'endpoint_row_order':live,
              'variables':len(values),'equations':sd,'dps':args.dps,'mpmath_version':mp.__version__,
              'path':'Removed anchored log-kernel ratios interpolate to live target; all conditional masses free and strictly positive',
              'scope':'Finite numerical guidance only; endpoint requires independent fixed-model certification'})
        t,step,attempts=mp.mpf(0),mp.mpf('0.025'),0

        def correct(parameter,guess):
            return model.correct(base,c,removed,target,parameter,guess,tolerance)

        def progress(error,iterations):
            r=model.evaluate(base,c,removed,target,t,values)[4]
            emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),
                  'iterations':iterations,'log_variables':list(map(str,values)),
                  'minimum_row_probability':str(min(r)),
                  'merging_pair_probability_total':str(r[removed]+r[target])})

        result,error,iterations,reason=correct(t,values[:])
        if result is None:
            emit({'event':'initial_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        else:
            values=result;progress(error,iterations)
            while t<1 and attempts<args.max_attempts:
                attempts+=1;goal=min(mp.mpf(1),t+step)
                result,error,iterations,reason=correct(goal,values[:])
                if result is None:
                    step/=2
                    emit({'event':'step_failed','time_utc':utc(),'parameter':str(goal),'new_step':str(step),
                          'residual':str(error),'iterations':iterations,'reason':reason})
                    if step<mp.mpf(2)**-80:break
                    continue
                values,t=result,goal;progress(error,iterations)
                step=min(mp.mpf('0.1'),step*mp.mpf('1.35'))
            if t==1:
                _,_,_,_,r,k=model.evaluate(base,c,removed,target,t,values)
                kernel=[[Q(mp.nstr(x,args.dps)) for x in k[i]] for i in live]
                kernel=[[x/sum(row) for x in row] for row in kernel]
                rowq=[Q(mp.nstr(r[i]+(r[removed] if i==target else 0),args.dps)) for i in live]
                rowq=[x/sum(rowq) for x in rowq]
                refined,error,iterations,reason=fixed.correct(
                    [list(map(fixed.number,row)) for row in kernel],list(map(fixed.number,rowq)),
                    c,values[:sd],tolerance)
                if refined is None:
                    emit({'event':'endpoint_recorrection_failed','time_utc':utc(),'residual':str(error),'reason':reason})
                else:
                    emit({'event':'approximate_candidate','time_utc':utc(),'shape':[m-1,n],'period':6,
                          'kernel':[[str(x) for x in row] for row in kernel],
                          'row_marginals':list(map(str,rowq)),'column_marginals':list(map(str,cq)),
                          'current':[mp.nstr(mp.exp(x),args.dps) for x in refined[:d]]+['1'],
                          'previous':[mp.nstr(mp.exp(x),args.dps) for x in refined[d:]]+['1'],
                          'relative_log_residual':str(error),
                          'verification':'Approximate only; independent interval/phase/original-start binding required'})
        emit({'event':'stop','time_utc':utc(),'parameter_reached':str(t),'attempts':attempts,
              'scope':'Finite row-merging path; no universal deletion, dimension lower bound or convergence claim'})


if __name__=='__main__':
    main()
