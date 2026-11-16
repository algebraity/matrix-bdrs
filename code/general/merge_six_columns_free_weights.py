#!/usr/bin/env python3
"""Unrestricted six-phase column merging with a free positive block mass.

One logistic parameter varies the two full-six-row block masses. The
state equations have11 variables and10 equalities, retaining a quantitative
phase-separation guard. Final rational marginals need a fixed-mass corrector.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

import mpmath as mp

import merge_six_columns as fixed
from rotating_search import utc

RUNTIME_SOURCE_SHA256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def masses(theta):
    x=mp.exp(theta)
    return x/(1+x),1/(1+x)


def system(K,c,values):
    state,theta=values[:-1],values[-1];w0,w1=masses(theta)
    r=[w0/6]*6+[w1/6]*6;dr=[rr*w1 for rr in r[:6]]+[-rr*w0 for rr in r[6:]]
    d=len(c)-1;current,previous=state[:d],state[d:];A=mp.eye(2*d);V=mp.matrix(2*d,1);phases=[]
    for _ in range(6):
        phases.append(current[:])
        following,old_current,L=fixed.log_step(K,r,c,current,previous)
        z=[mp.exp(2*a-b) for a,b in zip(current,previous)]+[mp.mpf(1)]
        den=[sum(a*b for a,b in zip(row,z)) for row in K]
        D=[sum(rr*row[j]/v for rr,row,v in zip(r,K,den)) for j in range(len(c))]
        derivative=[sum(rr*row[j]/v for rr,row,v in zip(dr,K,den)) for j in range(len(c))]
        forcing=mp.matrix([-derivative[j]/D[j]+derivative[-1]/D[-1] for j in range(d)]+[mp.mpf(0)]*d)
        V=L*V+forcing;A=L*A;current,previous=following,old_current
    residual=mp.matrix([a-b for a,b in zip(current+previous,state)])
    J=mp.matrix(2*d,2*d+1)
    for i in range(2*d):
        for j in range(2*d):J[i,j]=A[i,j]-int(i==j)
        J[i,2*d]=V[i]
    return max(abs(v) for v in residual),residual,J,phases


def correct(K,c,values,tolerance):
    for iteration in range(60):
        error,residual,J,phases=system(K,c,values)
        if error<tolerance:
            gap=min(max(abs(a-b) for a,b in zip(phases[i],phases[j])) for i in range(6) for j in range(i))
            if gap<mp.mpf('1e-5'):return None,error,iteration,'phase collapse'
            return values,error,iteration,'corrected'
        try:delta=J.T*mp.lu_solve(J*J.T,residual)
        except (ZeroDivisionError,ValueError):return None,error,iteration,'rank loss'
        maximum=max(abs(x) for x in delta);step=min(mp.mpf(1),2/maximum) if maximum else mp.mpf(1)
        for _ in range(35):
            trial=[v-step*x for v,x in zip(values,delta)]
            if max(abs(x) for x in trial)<1024 and system(K,c,trial)[0]<error:
                values=trial;break
            step/=2
        else:return None,error,iteration,'line search stalled'
    return None,error,60,'iteration limit'


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--merge-column',type=int,choices=range(5),required=True)
    parser.add_argument('--resume-trace',type=Path)
    parser.add_argument('--uniform-endpoint',action='store_true',
                        help='Move the four unmerged column masses to1/5 and the merging pair to1/10 each')
    parser.add_argument('--dps',type=int,default=140)
    parser.add_argument('--max-attempts',type=int,default=400)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();mp.mp.dps=args.dps
    raw=args.source.read_bytes();source_hash=hashlib.sha256(raw).hexdigest();data=json.loads(raw)
    seeds=[list(map(Q,row)) for row in data['seed_centers']];weights=list(map(Q,data['weight_centers']))
    assert len(seeds)==len(weights)==2 and all(len(row)==6 and min(row)>0 for row in seeds) and min(weights)>0
    weights=[w/sum(weights) for w in weights]
    Kq=[]
    for seed in seeds:
        for phase in range(6):
            row=[seed[(j-phase)%6] for j in range(6)];Kq.append([v/sum(row) for v in row])
    K0=[list(map(fixed.number,row)) for row in Kq];c=[mp.mpf(1)/6]*6
    q=list(map(Q,data['q']));d=q[1:]+q[:1];e=q[2:]+q[:2]
    state=[mp.log(fixed.number(v/d[-1])) for v in d[:-1]]+[mp.log(fixed.number(v/e[-1])) for v in e[:-1]]
    t=mp.mpf(0)
    if args.resume_trace:
        records=[json.loads(line) for line in args.resume_trace.read_text().splitlines()]
        assert records[0]['source_sha256']==source_hash and records[0]['merge_pair']==[args.merge_column,5]
        checkpoint=next(row for row in reversed(records) if row['event']=='progress')
        state=list(map(mp.mpf,checkpoint['log_state']));assert len(state)==10
        t=mp.mpf(checkpoint['parameter'])
    values=state+[mp.log(fixed.number(weights[0]/weights[1]))]
    h=args.merge_column;first=[mp.log(row[5]) for row in K0];last=[mp.log(row[h]) for row in K0]
    def kernel(parameter):
        if parameter==0:return K0
        if parameter==1:return [row[:5]+[row[h]] for row in K0]
        return [row[:5]+[mp.exp((1-parameter)*a+parameter*b)] for row,a,b in zip(K0,first,last)]
    def column_masses(parameter):
        if not args.uniform_endpoint:return c
        moving=mp.mpf(1)/6+parameter/30
        pair=mp.mpf(1)/6-parameter/15
        return [pair if j in (h,5) else moving for j in range(6)]
    tolerance=mp.mpf(10)**(-(args.dps-50));assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    with args.output.open('w') as out:
        def emit(record):
            out.write(json.dumps(record)+'\n');out.flush()
            print(json.dumps({k:v for k,v in record.items() if k not in ('log_variables','kernel','row_marginals','column_marginals','current','previous')}),flush=True)
        emit({'event':'start','time_utc':utc(),'source':str(args.source),'source_sha256':source_hash,
              'checker_sha256':RUNTIME_SOURCE_SHA256,'base_evaluator_sha256':fixed.RUNTIME_SOURCE_SHA256,
              'rows':12,'source_columns':6,'endpoint_columns':5,'period':6,'merge_pair':[h,5],
              'variables':11,'equations':10,'dps':args.dps,'mpmath_version':mp.__version__,
              'resume_trace':str(args.resume_trace) if args.resume_trace else None,
              'resume_trace_sha256':hashlib.sha256(args.resume_trace.read_bytes()).hexdigest() if args.resume_trace else None,
              'initial_parameter':str(t),'free_marginal':'r=(w0/6 repeated6,w1/6 repeated6), logistic w0+w1=1',
              'uniform_five_column_endpoint':args.uniform_endpoint,
              'column_mass_path':('unmerged:1/6+t/30, merging pair:1/6-t/15' if args.uniform_endpoint else 'fixed uniform six; merged endpoint1/6,1/6,1/6,1/6,1/3'),
              'phase_guard':'Six pairwise output log-direction gaps at least1e-5',
              'scope':'Numerical guidance only; independent interval/original realization required for endpoint'})
        result,error,iterations,reason=correct(kernel(t),column_masses(t),values[:],tolerance);attempts=0;step=mp.mpf('0.01')
        if result is None:emit({'event':'initial_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        else:
            values=result
            emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_variables':list(map(str,values))})
            while t<1 and attempts<args.max_attempts:
                attempts+=1;goal=min(mp.mpf(1),t+step)
                result,error,iterations,reason=correct(kernel(goal),column_masses(goal),values[:],tolerance)
                if result is None:
                    step/=2;emit({'event':'step_failed','time_utc':utc(),'parameter':str(goal),'new_step':str(step),
                                  'residual':str(error),'iterations':iterations,'reason':reason})
                    if step<mp.mpf(2)**-40:break
                    continue
                values,t=result,goal
                emit({'event':'progress','time_utc':utc(),'parameter':str(t),'residual':str(error),'iterations':iterations,'log_variables':list(map(str,values))})
                step=min(mp.mpf('0.05'),step*mp.mpf('1.35'))
            if t==1:
                keep=[j for j in range(5) if j!=h];K5q=[[row[j] for j in keep]+[2*row[h]] for row in Kq]
                wq=[Q(mp.nstr(w,args.dps)) for w in masses(values[-1])];wq=[w/sum(wq) for w in wq]
                rq=[w/6 for w in wq for _ in range(6)];r=list(map(fixed.number,rq))
                c5q=[Q(1,5)]*5 if args.uniform_endpoint else [Q(1,6)]*4+[Q(1,3)]
                K5=[list(map(fixed.number,row)) for row in K5q];c5=list(map(fixed.number,c5q))
                state5=[values[j]-values[h] for j in keep]+[values[5+j]-values[5+h] for j in keep]
                refined,error,iterations,reason=fixed.correct(K5,r,c5,state5,tolerance)
                if refined is not None:
                    emit({'event':'approximate_candidate','time_utc':utc(),'shape':[12,5],'period':6,
                          'kernel':[[str(v) for v in row] for row in K5q],'row_marginals':list(map(str,rq)),
                          'column_marginals':list(map(str,c5q)),
                          'current':[mp.nstr(mp.exp(v),args.dps) for v in refined[:4]]+['1'],
                          'previous':[mp.nstr(mp.exp(v),args.dps) for v in refined[4:]]+['1'],
                          'relative_log_residual':str(error),'verification':'Approximate fixed-rational-kernel/marginal cycle only; interval/phase/original checks pending'})
                else:emit({'event':'five_column_correction_failed','time_utc':utc(),'residual':str(error),'reason':reason})
        emit({'event':'stop','time_utc':utc(),'parameter_reached':str(t),'attempts':attempts,
              'scope':'Finite path only; no necessity/convergence conclusion'})


if __name__=='__main__':main()
