#!/usr/bin/env python3
"""Exact linear weighted-square separators for prescribed C4 profiles.

SAT means a checked polynomial decomposition candidate, not a matrix
counterexample. UNSAT concerns this sufficient cone only.
"""
import argparse
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from math import lcm
from pathlib import Path
import sys
from datetime import datetime,timezone

ROOT=Path(__file__).resolve().parents[3]


def utc():return datetime.now(timezone.utc).isoformat(timespec='microseconds')


def rotate(m):return m[1:4]+m[:1]+m[4:]


def features(Z):
    result={}
    for columns in product(range(5),repeat=4):
        monomial=[0]*5;coefficient=Q(1)
        for phase,j in enumerate(columns):
            monomial[(j-phase)%4 if j<4 else 4]+=1;coefficient*=Z[j]
        row=result.setdefault(tuple(monomial),[Q(0)]*5)
        for j in range(5):row[j]+=coefficient*columns.count(j)
    assert len(result)==70
    assert all(result[rotate(m)]==row for m,row in result.items())
    return result


def query(z3,packet,q,a,timeout_ms,weak):
    started=utc();c=[a]*4+[1-4*a]
    d=q[1:4]+q[:1]+q[4:];e=q[2:4]+q[:2]+q[4:]
    z=[x*x/y for x,y in zip(d,e)];scale=lcm(*(v.denominator for v in z))
    Z=[scale*v for v in z];raw=[cj*zj/qj for cj,zj,qj in zip(c,z,q)];target=[v/sum(raw) for v in raw]
    rows=features(Z);reps=list(map(tuple,packet['orbit_representatives']))
    orbit_representatives=set()
    for monomial in rows:
        orbit=[monomial]
        for _ in range(3):orbit.append(rotate(orbit[-1]))
        orbit_representatives.add(min(orbit))
    assert len(reps)==20 and set(reps)==orbit_representatives
    generators=[x['basis_coefficients'] for x in packet['primitive_weighted_square_columns']]
    generators += [x['basis_coefficients'] for x in packet['optional_cyclic_center_deficit_columns']]
    assert len(generators)==48
    y=[z3.Real(f'y{j}') for j in range(5)];weights=[z3.Real(f'w{k}') for k in range(48)]
    solver=z3.SolverFor('QF_LRA');solver.set(timeout=timeout_ms)
    for weight in weights:solver.add(weight>=0)
    residual=[]
    for i,rep in enumerate(reps):
        value=z3.Sum([z3.RealVal(str(coefficient))*v for coefficient,v in zip(rows[rep],y)])
        value-=z3.Sum([column[i]*v for column,v in zip(generators,weights)])
        residual.append(value);solver.add(value>=0)
    target_expr=z3.Sum([z3.RealVal(str(v))*yy for v,yy in zip(target,y)])
    solver.add(target_expr<=(0 if weak else -1))
    if weak:solver.add(z3.Sum(residual)>=1)
    status=solver.check()
    result={'started_utc':started,'stopped_utc':utc(),'shape_scope':'arbitrary positive m-by5',
            'period':4,'q':list(map(str,q)),'c':list(map(str,c)),'Z':list(map(str,Z)),
            'positive_input_scale':str(scale),'target':list(map(str,target)),
            'solver':'Z3 '+z3.get_version_string(),'solver_result':str(status),
            'variables':53,'assertions':len(solver.assertions()),'timeout_ms':timeout_ms,'weak_target':weak,
            'scope':'Sufficient weighted-square/center-deficit cone only; no actual kernel feasibility inferred'}
    if status==z3.sat:
        model=solver.model();yv=[Q(str(model.eval(v,model_completion=True))) for v in y]
        wv=[Q(str(model.eval(v,model_completion=True))) for v in weights];assert min(wv)>=0
        alpha=[sum(v*yy for v,yy in zip(rows[rep],yv))-sum(column[i]*w for column,w in zip(generators,wv))
               for i,rep in enumerate(reps)]
        assert min(alpha)>=0
        if weak:assert sum(alpha)>0
        target_dot=sum(v*yy for v,yy in zip(target,yv));assert target_dot<=(0 if weak else -1)
        index={rep:i for i,rep in enumerate(reps)}
        for monomial,row in rows.items():
            orbit=[monomial];m=rotate(monomial)
            while m!=monomial:orbit.append(m);m=rotate(m)
            i=index[min(orbit)]
            assert sum(v*yy for v,yy in zip(row,yv))==alpha[i]+sum(column[i]*w for column,w in zip(generators,wv))
        result.update({'separator':list(map(str,yv)),'monomial_weights':list(map(str,alpha)),
                       'square_weights':list(map(str,wv[:39])),'center_deficit_weights':list(map(str,wv[39:])),
                       'target_dot':str(target_dot),'all70_coefficient_equalities_checked':True,
                       'verification':'Exact generated full-polynomial identity and signs PASS; independent coefficient reconstruction required before result curation'})
    elif status==z3.unknown:result['reason']=solver.reason_unknown()
    else:result['verification']='Solver template UNSAT only; no independently checked UNSAT proof or matrix-existence inference'
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--timeout-ms',type=int,default=10000)
    parser.add_argument('--weak',action='store_true')
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--z3-path',type=Path,default=Path('/hdd/math/matrix-bdrs-verification/.work/deps'))
    args=parser.parse_args();sys.path.insert(0,str(args.z3_path));import z3
    sys.set_int_max_str_digits(0)
    catalogue=ROOT/'results/5columns/cyclic_quartic_square_cone/catalogue.json';raw=catalogue.read_bytes();packet=json.loads(raw)
    assert not args.output.exists();args.output.parent.mkdir(parents=True,exist_ok=True)
    profiles=[[Q(2)**e for e in exps] for exps in [(14,13,0,9,0),(14,13,0,8,0),(14,13,0,10,0),(14,12,0,9,0),(15,13,0,9,0),(13,12,0,9,0),(15,14,0,9,0)]]
    profiles += [[Q(2*t),Q(t),Q(1),Q(t,8),Q(1)] for t in (2048,512,128)]
    source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    with args.output.open('w') as out:
        for a in (Q(1,6),Q(1,5)):
            for q in profiles:
                result=query(z3,packet,q,a,args.timeout_ms,args.weak)
                result.update({'source_sha256':source_hash,'catalogue_sha256':hashlib.sha256(raw).hexdigest()})
                out.write(json.dumps(result)+'\n');out.flush()
                print(json.dumps({k:v for k,v in result.items() if k not in ('separator','monomial_weights','square_weights','center_deficit_weights','Z','target')}),flush=True)


if __name__=='__main__':main()
