#!/usr/bin/env python3
"""Four-q-control raw quotient audit; no corrector or worker is executed."""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
from types import SimpleNamespace

import mpmath as mp
import audit_jacobians as audited

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT/'code/general/six_column_uniform_row_search.py'
BATCH = ROOT/'code/mx6/uniform_row_search/run_direct_batch.py'


def main():
    start = datetime.now(timezone.utc).isoformat()
    mp.mp.dps = 160
    q = list(map(Q, (256,8192,32768,2048,1,2)))
    seeds = [list(map(Q, row)) for row in ((1,3,5,7,11,13),(1,2,4,8,16,32),(1,5,2,9,3,7))]
    controls = [0,1,2,3]
    z = [q[(j+1)%6]**2/q[(j+2)%6] for j in range(6)]
    ratios = [z[j]/q[j] for j in range(6)]
    p = [v/sum(ratios) for v in ratios]
    blocks = [audited.raw_block(seed,z,controls) for seed in seeds]
    values = [mp.log(audited.number(v)) for seed in seeds for v in seed[1:]]
    values += [mp.log(audited.number(q[j])) for j in controls]
    assert len(values) == 19
    reference = [(sum(block[0][j] for block in blocks)/3-p[j])/p[j] for j in range(5)]
    reference_J = [[Q(0)]*19 for _ in range(5)]
    for j in range(5):
        for b,block in enumerate(blocks):
            for h in range(5):
                reference_J[j][5*b+h] = block[1][j][h]/3/p[j]
        for h,control in enumerate(controls):
            dr = [2*int((l+1)%6==control)-int((l+2)%6==control)-int(l==control) for l in range(6)]
            dp = p[j]*(dr[j]-sum(p[l]*dr[l] for l in range(6)))
            reference_J[j][15+h] = (sum(block[2][j][h] for block in blocks)/3-dp)/p[j]
    env={'mp':mp,'number':audited.number,'q_base':q,'q_controls':controls,'seed_count':15,
         'layout':[6,6,6],'initial':[[Q(1)]*6]*3,'initial_weights':[],
         'weights':[mp.mpf(1)/3]*3,'scale':list(map(audited.number,p)),
         'args':SimpleNamespace(path='direct',q_jacobian='analytic'),
         'response_q_jacobian':audited.production.response_q_jacobian}
    exec(audited.CORE,env)
    _,residual,J=env['core'](values,mp.mpf(1))
    assert J.rows == 5 and J.cols == 19
    errors=[abs(residual[j]-audited.number(reference[j])) for j in range(5)]
    errors += [abs(J[j,h]-audited.number(reference_J[j][h])) for j in range(5) for h in range(19)]
    maximum=max(errors)
    assert maximum<mp.mpf('1e-135')

    tree=ast.parse(SOURCE.read_text())
    node=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='main')
    begin=next(i for i,n in enumerate(node.body) if isinstance(n,ast.Assign)
               and any(isinstance(t,ast.Attribute) and t.attr=='dps' for t in n.targets))
    end=next(i for i,n in enumerate(node.body) if isinstance(n,ast.FunctionDef) and n.name=='core')
    prefix=compile(ast.fix_missing_locations(ast.Module(body=node.body[begin:end],type_ignores=[])),str(SOURCE),'exec')
    count=0
    for m in (18,30,42,44,48):
        path=(ROOT/'results/24x6/rotating_six_cycle/witness.json' if m==18 else
              ROOT/f'results/{m}x6/seed_parameter_six_cycle/interval_certificate.json')
        for maximum_exponent,fixed in zip((3,6,15,30),(1,2,4,8)):
            args=SimpleNamespace(source=path,rows=m,dps=160,rng_seed=4001+fixed,
                seed_jitter_exponents=8,q_max_exponent=maximum_exponent,q_jitter_exponents=12,
                path='direct',residual_digits=None,max_attempts=1,free_q_count=4,fixed_q5_exponent=fixed)
            init=dict(audited.production.__dict__);init['args']=args
            exec(prefix,init)
            assert init['q_controls']==controls
            assert init['q_base'][4]==1 and init['q_base'][5]==Q(2)**fixed>1
            assert init['q_base']==[Q(2)**e for e in init['q_exponents']]
            assert len(init['variables'])==init['seed_count']+4
            assert sum(map(len,init['initial']))==m
            assert all(seed[0]==1 and min(seed)>0 for seed in init['initial'])
            count+=1
    source_hash=hashlib.sha256(SOURCE.read_bytes()).hexdigest()
    assert audited.production.RUNTIME_SOURCE_SHA256==source_hash
    print(json.dumps({'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),
        'source_sha256':source_hash,'batch_sha256':hashlib.sha256(BATCH.read_bytes()).hexdigest(),
        'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'free_q_coordinates':controls,'jacobian_entries_checked':95,'residual_entries_checked':5,
        'initializations_checked':count,'implementation_decimal_digits':160,
        'reference_arithmetic':'exact Fraction raw quotient derivatives','maximum_absolute_error':mp.nstr(maximum,12),
        'solver':'none; function and initialization evaluations only','solver_variables':0,'solver_assertions':0,
        'scope':'Four-control uniform guidance encoding; nonconstancy only, full period certified separately'}),flush=True)


if __name__=='__main__':
    main()
