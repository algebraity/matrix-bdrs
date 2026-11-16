#!/usr/bin/env python3
"""Raw differentiation and endpoint compression checks for row merging."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys
import mpmath as mp

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/general'))
import periodic_row_merge_controls as model


def utc():
    return datetime.now(timezone.utc).isoformat()


def number(x):
    q=Q(x)
    return mp.mpf(q.numerator)/q.denominator


def physical(base,removed,target,t,values):
    m,n=len(base),len(base[0]);d=n-1;sd=2*d
    live=[i for i in range(m) if i!=removed]
    offset=sd+m-1
    k=[row[:] for row in base]
    for a,i in enumerate(live):
        for j in range(d):
            k[i][j]*=mp.exp(values[offset+d*a+j])
    for j in range(d):
        k[removed][j]=base[removed][-1]*mp.exp(
            (1-t)*mp.log(base[removed][j]/base[removed][-1])
            +t*mp.log(k[target][j]/k[target][-1]))
    masses=[mp.exp(values[sd+i]) for i in range(m-1)]+[mp.mpf(1)]
    return k,[x/sum(masses) for x in masses]


def quotient(k,r,c,values):
    m,n=len(r),len(c);d=n-1
    cur,prev=values[:d],values[d:2*d]
    for _ in range(6):
        z=[mp.exp(2*x-y) for x,y in zip(cur,prev)]+[mp.mpf(1)]
        den=[sum(k[i][j]*z[j] for j in range(n)) for i in range(m)]
        gradient=[sum(r[i]*k[i][j]/den[i] for i in range(m)) for j in range(n)]
        nxt=[mp.log(c[j]*gradient[-1]/(c[-1]*gradient[j])) for j in range(d)]
        cur,prev=nxt,cur
    return [x-y for x,y in zip(cur+prev,values[:2*d])]


def raw(base,c,removed,target,t,values):
    return quotient(*physical(base,removed,target,t,values),c,values)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    assert not args.output.exists()
    mp.mp.dps=150
    started=utc();records=[];worst=mp.mpf(0);entries=0
    cases=[('7x6',0,1,Q(3,8)),('7x6',0,1,Q(1)),('9x5',7,0,Q(1))]
    for shape,removed,target,tq in cases:
        path=ROOT/'results'/shape/'compact_state_six_cycle/interval_certificate.json'
        source_raw=path.read_bytes();data=json.loads(source_raw)
        base=[list(map(number,row)) for row in data['kernel']]
        r0,c=list(map(number,data['row_marginals'])),list(map(number,data['column_marginals']))
        m,n=data['shape'];d=n-1;sd=2*d;t=number(tq)
        values=[mp.log(number(x)) for x in data['state_centers']]
        values += [mp.log(r0[i]/r0[-1]) for i in range(m-1)]
        values += [mp.mpf(0)]*(d*(m-1))
        values=[x+mp.mpf((a%7)-3)/1000 for a,x in enumerate(values)]
        assert len(values)==n*(m+1)-2
        _,f,j,_,r,k=model.evaluate(base,c,removed,target,t,values)
        direct=raw(base,c,removed,target,t,values)
        assert max(abs(f[i]-direct[i]) for i in range(sd))<mp.mpf('1e-125')
        assert min(r)>0 and abs(sum(r)-1)<mp.mpf('1e-145')
        assert all(k[i][-1]==base[i][-1] for i in range(m))
        compression=False
        if t==1:
            assert max(abs(k[removed][h]/k[removed][-1]-k[target][h]/k[target][-1])
                       /(1+abs(k[target][h]/k[target][-1])) for h in range(n))<mp.mpf('1e-140')
            live=[i for i in range(m) if i!=removed]
            compressed=quotient([k[i] for i in live],
                                [r[i]+(r[removed] if i==target else 0) for i in live],c,values)
            assert max(abs(f[i]-compressed[i]) for i in range(sd))<mp.mpf('1e-125')
            compression=True
        for a in range(len(values)):
            for i in range(sd):
                def scalar(x):
                    trial=values[:];trial[a]=x
                    return raw(base,c,removed,target,t,trial)[i]
                derivative=mp.diff(scalar,values[a])
                error=abs(derivative-j[i,a]);worst=max(worst,error)
                assert error<mp.mpf('1e-125')*(1+abs(derivative)),(shape,tq,i,a,error)
                entries+=1
        records.append({'source_shape':[m,n],'target_shape':[m-1,n],'removed_row':removed,
                        'target_row':target,'parameter':str(tq),'variables':len(values),'equations':sd,
                        'source_sha256':hashlib.sha256(source_raw).hexdigest(),
                        'entries_checked':sd*len(values),'endpoint_compression_checked':compression})
        print(json.dumps({'event':'case_pass',**records[-1]}),flush=True)
    result={'status':'PASS','started_utc':started,'stopped_utc':utc(),'dps':mp.mp.dps,
            'mpmath_version':mp.__version__,'entries_checked':entries,
            'worst_absolute_derivative_error':str(worst),'cases':records,
            'hashes':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in
                      [Path(__file__),Path(model.__file__),ROOT/'code/general/merge_rows_generic.py',
                       Path(model.full.__file__),ROOT/'code/general/merge_six_columns.py']},
            'scope':'Finite raw Jacobian and endpoint row-compression guidance audit; no periodic root, universal row reduction or UNSAT claim'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result),flush=True)


if __name__=='__main__':
    main()
