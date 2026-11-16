#!/usr/bin/env python3
"""Raw free-column-mass Jacobians and unequal-pair compression checks."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json
from pathlib import Path
import sys
import mpmath as mp

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/general'))
import free_column_mass_model as model

def utc():return datetime.now(timezone.utc).isoformat()
def number(x):
    q=Q(x);return mp.mpf(q.numerator)/q.denominator

def raw_physical(base,h,t,values):
    m,n=len(base),len(base[0]);d=n-1;sd=2*d
    reference=(h+1)%d
    controls=[(i,j) for i in range(m) for j in range(d) if j!=reference]
    offset=sd+m-1
    k=[row[:-1] for row in base]
    for a,(i,j) in enumerate(controls):k[i][j]*=mp.exp(values[offset+a])
    for i in range(m):
        last=(base[i][-1] if t==0 else k[i][h] if t==1 else
              mp.exp((1-t)*mp.log(base[i][-1])+t*mp.log(k[i][h])))
        k[i].append(last)
    rowraw=[mp.exp(values[sd+i]) for i in range(m-1)]+[mp.mpf(1)]
    column_offset=offset+len(controls)
    colraw=[mp.exp(values[column_offset+j]) for j in range(d)]+[mp.mpf(1)]
    return k,[x/sum(rowraw) for x in rowraw],[x/sum(colraw) for x in colraw]

def quotient(k,r,c,values):
    m,n=len(r),len(c);d=n-1
    cur,prev=values[:d],values[d:2*d];first=None
    for time in range(6):
        z=[mp.exp(2*x-y) for x,y in zip(cur,prev)]+[mp.mpf(1)]
        den=[sum(k[i][j]*z[j] for j in range(n)) for i in range(m)]
        gradient=[sum(r[i]*k[i][j]/den[i] for i in range(m)) for j in range(n)]
        nxt=[mp.log(c[j]*gradient[-1]/(c[-1]*gradient[j])) for j in range(d)]
        if time==0:first=nxt[:]
        cur,prev=nxt,cur
    return [x-y for x,y in zip(cur+prev,values[:2*d])],first

def raw(base,h,t,values,targets):
    result,first=quotient(*raw_physical(base,h,t,values),values)
    d=len(base[0])-1
    if targets is not None:
        keep=[j for j in range(d) if j!=h]
        result += [values[j]-targets[0][a] for a,j in enumerate(keep)]
        result += [values[d+j]-targets[1][a] for a,j in enumerate(keep)]
        result += [first[j]-targets[2][a] for a,j in enumerate(keep)]
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();assert not args.output.exists()
    mp.mp.dps=150;started=utc();entries=0;worst=mp.mpf(0);records=[]
    cases=[('9x5',1,Q(3,8),False),('12x5',3,Q(1),True)]
    for shape,h,tq,anchored in cases:
        source=ROOT/'results'/shape/'compact_state_six_cycle/interval_certificate.json'
        source_raw=source.read_bytes();data=json.loads(source_raw)
        base=[list(map(number,row)) for row in data['kernel']]
        r0,c0=list(map(number,data['row_marginals'])),list(map(number,data['column_marginals']))
        m,n=data['shape'];d=n-1;sd=2*d;t=number(tq)
        count=sd+m-1+m*(n-2)
        values=[mp.log(number(x)) for x in data['state_centers']]
        values += [mp.log(x/r0[-1]) for x in r0[:-1]]
        values += [mp.mpf(0)]*(m*(n-2))
        values += [mp.log(x/c0[-1]) for x in c0[:-1]]
        targets=model.source_targets(base,c0,h,values) if anchored else None
        values=[x+mp.mpf((a%5)-2)/1000 for a,x in enumerate(values)]
        values[count+h]=mp.log(mp.mpf(7)/3)
        assert len(values)==m*(n-1)+3*n-4
        _,f,j,phases=model.evaluate(base,c0,h,t,values,targets)
        direct=raw(base,h,t,values,targets)
        assert len(direct)==j.rows==sd+(3*(n-2) if anchored else 0)
        assert max(abs(f[i]-direct[i]) for i in range(len(direct)))<mp.mpf('1e-125')
        k,r,c=raw_physical(base,h,t,values)
        assert min(r)>0 and min(c)>0 and abs(sum(r)-1)<mp.mpf('1e-145') and abs(sum(c)-1)<mp.mpf('1e-145')
        endpoint=False
        if t==1:
            assert all(row[h]==row[-1] for row in k)
            assert abs(c[h]/c[-1]-mp.mpf(7)/3)<mp.mpf('1e-145')
            assert abs(f[h]-(values[count+h]-values[h]))<mp.mpf('1e-125')
            assert abs(f[d+h]-(values[count+h]-values[d+h]))<mp.mpf('1e-125')
            aligned=values[:];aligned[h]=aligned[d+h]=values[count+h]
            full=raw(base,h,t,aligned,None)
            keep=[x for x in range(d) if x!=h]
            factor=1+c[h]/c[-1]
            compressed_k=[[row[x] for x in keep]+[factor*row[-1]] for row in k]
            compressed_c=[c[x] for x in keep]+[c[h]+c[-1]]
            state=[aligned[x] for x in keep]+[aligned[d+x] for x in keep]
            compressed,_=quotient(compressed_k,r,compressed_c,state)
            selected=[full[x] for x in keep]+[full[d+x] for x in keep]
            assert max(abs(x-y) for x,y in zip(selected,compressed))<mp.mpf('1e-125')
            endpoint=True
        for axis in range(len(values)):
            for i in range(len(direct)):
                def scalar(x):
                    trial=values[:];trial[axis]=x
                    return raw(base,h,t,trial,targets)[i]
                derivative=mp.diff(scalar,values[axis]);error=abs(derivative-j[i,axis])
                worst=max(worst,error);entries+=1
                assert error<mp.mpf('1e-125')*(1+abs(derivative)),(shape,i,axis,error)
        records.append({'source_shape':[m,n],'target_shape':[m,n-1],'merge_column':h,'parameter':str(tq),
                        'anchors':anchored,'variables':len(values),'equations':len(direct),
                        'entries_checked':len(values)*len(direct),'source_sha256':hashlib.sha256(source_raw).hexdigest(),
                        'column_probability_ratio_test':'7/3','unequal_endpoint_compression_checked':endpoint})
        print(json.dumps({'event':'case_pass',**records[-1]}),flush=True)
    result={'status':'PASS','started_utc':started,'stopped_utc':utc(),'dps':mp.mp.dps,'mpmath_version':mp.__version__,
            'entries_checked':entries,'worst_absolute_derivative_error':str(worst),'cases':records,
            'hashes':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in
                      [Path(__file__),Path(model.__file__),ROOT/'code/general/merge_periodic_columns_free_marginals.py',
                       Path(model.physical.__file__),ROOT/'code/general/merge_six_columns.py']},
            'scope':'Finite raw differentiation and nonuniform paired-mass endpoint compression guidance audit; no periodic root, four-column counterexample or UNSAT claim'}
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result),flush=True)

if __name__=='__main__':main()
