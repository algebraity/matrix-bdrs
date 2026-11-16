#!/usr/bin/env python3
"""Continue an unrestricted six-phase state while two physical columns merge.

The10-dimensional log state is free to leave the rotating profile.
At exact column equality it reduces to an8-dimensional five-column
state. Guidance candidates require independent interval certification.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

from rotating_search import utc

RUNTIME_SOURCE_SHA256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def number(x):return mp.mpf(x.numerator)/x.denominator


def log_step(K,r,c,current,previous):
    n=len(c);d=n-1
    z=[mp.exp(2*a-b) for a,b in zip(current,previous)]+[mp.mpf(1)]
    row_den=[sum(Kij*zj for Kij,zj in zip(row,z)) for row in K]
    gradient=[sum(ri*row[j]/den for ri,row,den in zip(r,K,row_den)) for j in range(n)]
    output=[c[j]/gradient[j] for j in range(n)]
    following=[mp.log(output[j]/output[-1]) for j in range(d)]
    T=[[z[h]/gradient[j]*sum(ri*row[j]*row[h]/den**2 for ri,row,den in zip(r,K,row_den))
        for h in range(d)] for j in range(n)]
    J=[[T[j][h]-T[-1][h] for h in range(d)] for j in range(d)]
    A=mp.matrix(2*d,2*d)
    for j in range(d):
        for h in range(d):A[j,h]=2*J[j][h];A[j,h+d]=-J[j][h]
        A[j+d,j]=1
    return following,current[:],A


def period_system(K,r,c,values):
    d=len(c)-1;current=values[:d];previous=values[d:];A=mp.eye(2*d);phases=[]
    for _ in range(6):
        phases.append(current[:]);current,previous,one=log_step(K,r,c,current,previous);A=one*A
    result=current+previous
    residual=mp.matrix([a-b for a,b in zip(result,values)])
    return max(abs(x) for x in residual),residual,A-mp.eye(2*d),phases


def correct(K,r,c,values,tolerance):
    for iteration in range(60):
        error,residual,J,phases=period_system(K,r,c,values)
        if error<tolerance:
            gap=min(max(abs(a-b) for a,b in zip(phases[i],phases[j]))
                    for i in range(6) for j in range(i))
            if gap<mp.mpf('1e-5'):return None,error,iteration,'phase collapse'
            return values,error,iteration,'corrected'
        try:delta=mp.lu_solve(J,residual)
        except (ZeroDivisionError,ValueError):return None,error,iteration,'singular periodic Jacobian'
        maximum=max(abs(x) for x in delta);step=min(mp.mpf(1),2/maximum) if maximum else mp.mpf(1)
        for _ in range(35):
            trial=[v-step*x for v,x in zip(values,delta)]
            if max(abs(x) for x in trial)<1024 and period_system(K,r,c,trial)[0]<error:
                values=trial;break
            step/=2
        else:return None,error,iteration,'line search stalled'
    return None,error,60,'iteration limit'


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--merge-column',type=int,choices=range(5),required=True)
    parser.add_argument('--dps',type=int,default=140)
    parser.add_argument('--max-attempts',type=int,default=400)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();mp.mp.dps=args.dps
    raw=args.source.read_bytes();data=json.loads(raw)
    seeds=[list(map(Q,row)) for row in data['seed_centers']]
    weights=list(map(Q,data['weight_centers']));total=sum(weights);weights=[x/total for x in weights]
    assert len(seeds)==len(weights) and all(len(row)==6 and min(row)>0 for row in seeds) and min(weights)>0
    Kq=[];rq=[]
    for seed,weight in zip(seeds,weights):
        for phase in range(6):
            row=[seed[(j-phase)%6] for j in range(6)];Kq.append([x/sum(row) for x in row]);rq.append(weight/6)
    assert sum(rq)==1
    K0=[list(map(number,row)) for row in Kq];r=list(map(number,rq));c=[mp.mpf(1)/6]*6
    q=list(map(Q,data['q']));d=q[1:]+q[:1];e=q[2:]+q[:2]
    values=[mp.log(number(x/d[-1])) for x in d[:-1]]+[mp.log(number(x/e[-1])) for x in e[:-1]]
    h=args.merge_column;log_initial=[mp.log(row[5]) for row in K0];log_target=[mp.log(row[h]) for row in K0]
    def kernel(t):
        if t==0:return K0
        if t==1:return [row[:5]+[row[h]] for row in K0]
        return [row[:5]+[mp.exp((1-t)*a+t*b)] for row,a,b in zip(K0,log_initial,log_target)]
    assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    tolerance=mp.mpf(10)**(-(args.dps-50))
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(record)+'\n');out.flush()
            print(json.dumps({k:v for k,v in record.items() if k not in ('log_state','kernel','row_marginals','column_marginals','current','previous')}),flush=True)
        emit({'event':'start','time_utc':utc(),'source':str(args.source),'source_sha256':hashlib.sha256(raw).hexdigest(),
              'checker_sha256':RUNTIME_SOURCE_SHA256,'rows':len(Kq),'source_columns':6,'endpoint_columns':5,'period':6,
              'merge_pair':[h,5],'variables':10,'equations':10,'dps':args.dps,'mpmath_version':mp.__version__,
              'phase_guard':'All six output log directions have pairwise sup-norm gap at least1e-5',
              'path':'Geometric interpolation of column5 to columnh; other entries and positive probability marginals fixed',
              'scope':'Unrestricted projective six-phase continuation; no certified SAT/UNSAT from numerical output'})
        t,step,attempts=mp.mpf(0),mp.mpf('0.01'),0
        initial,error,iterations,reason=correct(kernel(t),r,c,values[:],tolerance)
        if initial is None:
            emit({'event':'initial_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        else:
            values=initial
            emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_state':list(map(str,values))})
            while t<1 and attempts<args.max_attempts:
                attempts+=1;goal=min(mp.mpf(1),t+step)
                result,error,iterations,reason=correct(kernel(goal),r,c,values[:],tolerance)
                if result is None:
                    step/=2;emit({'event':'step_failed','time_utc':utc(),'parameter':str(goal),'new_step':str(step),
                                  'residual':str(error),'iterations':iterations,'reason':reason})
                    if step<mp.mpf(2)**-40:break
                    continue
                values,t=result,goal
                emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_state':list(map(str,values))})
                step=min(mp.mpf('0.05'),step*mp.mpf('1.35'))
            if t==1:
                keep=[j for j in range(5) if j!=h]
                K5q=[[row[j] for j in keep]+[2*row[h]] for row in Kq]
                c5q=[Q(1,6)]*4+[Q(1,3)];c5=list(map(number,c5q));K5=[list(map(number,row)) for row in K5q]
                state5=[values[j]-values[h] for j in keep]+[values[5+j]-values[5+h] for j in keep]
                refined,error,iterations,reason=correct(K5,r,c5,state5,tolerance)
                if refined is not None:
                    emit({'event':'approximate_candidate','time_utc':utc(),'shape':[len(Kq),5],'period':6,
                          'kernel':[[str(v) for v in row] for row in K5q],'row_marginals':list(map(str,rq)),
                          'column_marginals':list(map(str,c5q)),
                          'current':[mp.nstr(mp.exp(v),args.dps) for v in refined[:4]]+['1'],
                          'previous':[mp.nstr(mp.exp(v),args.dps) for v in refined[4:]]+['1'],
                          'relative_log_residual':str(error),
                          'verification':'Approximate only; independent rational interval root/phase/original-start realization required'})
                else:emit({'event':'five_column_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        emit({'event':'stop','time_utc':utc(),'parameter_reached':str(t),'attempts':attempts,
              'scope':'Finite path only; no conclusion about six-column necessity or five-column convergence'})


if __name__=='__main__':main()
