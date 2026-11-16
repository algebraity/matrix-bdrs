#!/usr/bin/env python3
"""Try one fewer column while all column probabilities are free and positive."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
import mpmath as mp
import free_column_mass_model as model

fixed=model.physical.fixed
RUNTIME_SHA=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
MODEL_SHA=hashlib.sha256(Path(model.__file__).read_bytes()).hexdigest()
PHYSICAL_SHA=hashlib.sha256(Path(model.physical.__file__).read_bytes()).hexdigest()

def utc():return datetime.now(timezone.utc).isoformat()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--merge-column',type=int,required=True)
    parser.add_argument('--anchors',action='store_true')
    parser.add_argument('--dps',type=int,default=150)
    parser.add_argument('--max-attempts',type=int,default=300)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();assert args.dps>=100 and args.max_attempts>=1
    mp.mp.dps=args.dps
    raw=args.source.read_bytes();data=json.loads(raw)
    kq=[list(map(Q,row)) for row in data['kernel']]
    rq,cq=list(map(Q,data['row_marginals'])),list(map(Q,data['column_marginals']))
    m,n=data['shape'];d=n-1;sd=2*d;h=args.merge_column
    assert m==len(kq)==len(rq) and n==len(cq) and n>=3 and 0<=h<d
    assert all(len(row)==n and min(row)>0 for row in kq)
    assert min(rq)>0 and min(cq)>0 and sum(rq)==sum(cq)==1 and data['period']==6
    centers=list(map(Q,data['state_centers']));assert len(centers)==sd and min(centers)>0
    base=[list(map(fixed.number,row)) for row in kq]
    r0,c0=list(map(fixed.number,rq)),list(map(fixed.number,cq))
    values=[mp.log(fixed.number(x)) for x in centers]
    values += [mp.log(x/r0[-1]) for x in r0[:-1]]
    values += [mp.mpf(0)]*len(model.physical.coordinate_pairs(m,n,h))
    values += [mp.log(x/c0[-1]) for x in c0[:-1]]
    targets=model.source_targets(base,c0,h,values) if args.anchors else None
    tolerance=mp.mpf(10)**(-(args.dps-50))
    assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(record)+'\n');out.flush()
            omitted=('log_variables','kernel','row_marginals','column_marginals','current','previous')
            print(json.dumps({k:v for k,v in record.items() if k not in omitted}),flush=True)
        emit({'event':'start','time_utc':utc(),'source':str(args.source),
              'source_sha256':hashlib.sha256(raw).hexdigest(),'checker_sha256':RUNTIME_SHA,
              'model_sha256':MODEL_SHA,'physical_model_sha256':PHYSICAL_SHA,
              'base_evaluator_sha256':fixed.RUNTIME_SOURCE_SHA256,'source_shape':[m,n],
              'endpoint_shape':[m,n-1],'period':6,'merge_pair':[h,n-1],
              'free_column_marginals':True,'column_logit_reference':n-1,
              'anchors':args.anchors,'anchor_target_log_coordinates':
                  [[str(x) for x in row] for row in targets] if targets else None,
              'variables':len(values),'equations':sd+(3*(n-2) if targets else 0),
              'dps':args.dps,'mpmath_version':mp.__version__,
              'path':'Inherited live kernel merge and simplex row masses; n-1 free column logits, unequal pair probabilities allowed',
              'scope':'Finite numerical guidance; no endpoint or excluded parameter region certified'})
        def correct(t,guess):return model.correct(base,c0,h,t,guess,tolerance,targets)
        def progress(error,iterations):
            _,r,c=model.physical_data(base,c0,h,t,values)
            emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),
                  'iterations':iterations,'log_variables':list(map(str,values)),
                  'minimum_row_probability':str(min(r)),'minimum_column_probability':str(min(c)),
                  'merged_pair_mass_ratio':str(c[h]/c[-1])})
        t,step,attempts=mp.mpf(0),mp.mpf('0.025'),0
        result,error,iterations,reason=correct(t,values[:])
        if result is None:emit({'event':'initial_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        else:
            values=result;progress(error,iterations)
            while t<1 and attempts<args.max_attempts:
                attempts+=1;goal=min(mp.mpf(1),t+step)
                result,error,iterations,reason=correct(goal,values[:])
                if result is None:
                    step/=2;emit({'event':'step_failed','time_utc':utc(),'parameter':str(goal),
                        'new_step':str(step),'residual':str(error),'iterations':iterations,'reason':reason})
                    if step<mp.mpf(2)**-60:break
                    continue
                values,t=result,goal;progress(error,iterations);step=min(mp.mpf('0.1'),step*mp.mpf('1.35'))
            if t==1:
                k,r,c=model.physical_data(base,c0,h,t,values)
                exact_c=[Q(mp.nstr(x,args.dps)) for x in c]
                exact_c=[x/sum(exact_c) for x in exact_c]
                factor=(exact_c[h]+exact_c[-1])/exact_c[-1]
                keep=[j for j in range(d) if j!=h]
                kernel=[[Q(mp.nstr(row[j],args.dps)) for j in keep]
                        +[factor*Q(mp.nstr(row[-1],args.dps))] for row in k]
                kernel=[[x/sum(row) for x in row] for row in kernel]
                rowq=[Q(mp.nstr(x,args.dps)) for x in r];rowq=[x/sum(rowq) for x in rowq]
                columnq=[exact_c[j] for j in keep]+[exact_c[h]+exact_c[-1]]
                # Anchor is the OLD last direction, whose normalized log is0.
                # The other merged direction is log(c[h]/c[-1]), generally not0.
                state=[values[j] for j in keep]+[values[d+j] for j in keep]
                refined,error,iterations,reason=fixed.correct(
                    [list(map(fixed.number,row)) for row in kernel],list(map(fixed.number,rowq)),
                    list(map(fixed.number,columnq)),state,tolerance)
                if refined is None:emit({'event':'endpoint_recorrection_failed','time_utc':utc(),'residual':str(error),'reason':reason})
                else:
                    dd=n-2
                    emit({'event':'approximate_candidate','time_utc':utc(),'shape':[m,n-1],'period':6,
                          'kernel':[[str(x) for x in row] for row in kernel],
                          'row_marginals':list(map(str,rowq)),'column_marginals':list(map(str,columnq)),
                          'current':[mp.nstr(mp.exp(x),args.dps) for x in refined[:dd]]+['1'],
                          'previous':[mp.nstr(mp.exp(x),args.dps) for x in refined[dd:]]+['1'],
                          'relative_log_residual':str(error),
                          'verification':'Approximate fixed-rational compressed model; independent interval/phase/original-start binding required'})
        emit({'event':'stop','time_utc':utc(),'parameter_reached':str(t),'attempts':attempts,
              'scope':'Finite free-column-marginal continuation only; no global convergence or minimum-width theorem'})

if __name__=='__main__':main()
