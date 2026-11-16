"""Pin the complete no-six source after Agent4's full nine-body read.

No compiler, solver, physical evaluator or production worker is invoked.
The temporal generator is replayed only through its read-only prefix.
"""
import argparse
from datetime import datetime,timezone
import hashlib,json,re
from pathlib import Path


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    started=datetime.now(timezone.utc).isoformat()
    root=Path(__file__).resolve().parents[3]
    mp=root/'results/2xn/no_period_six/LEAN_SOURCE_MANIFEST.json'
    raw=mp.read_bytes()
    expected='3112a3007abd93ede428f2df2ffbe702c45efde7921590da10617ea3a5f479f4'
    assert hashlib.sha256(raw).hexdigest()==expected
    m=json.loads(raw)
    assert len(m['files'])==39 and len(m['new_sources'])==9
    order=m['dependency_order']
    assert len(order)==len(set(order))==28
    assert set(order)==set(m['local_import_closure'])
    contents={}
    for p,h in m['files'].items():
        b=(root/p).read_bytes()
        assert hashlib.sha256(b).hexdigest()==h,p
        contents[p]=b.decode()
    leans={p for p in contents if p.endswith('.lean')}
    extra=leans-set(order)
    assert extra=={'lean/2xn/reciprocal_symmetric_no_six/SixTemporalOrder.lean'}
    names={Path(p).stem:p for p in order}
    assert len(names)==28
    previous,edges=set(),[]
    for p in order:
        for line in contents[p].splitlines():
            if line.startswith('import '):
                for name in line.removeprefix('import ').split():
                    if name.startswith('Mathlib'):continue
                    assert name in names,(p,name)
                    dep=names[name]
                    assert dep in previous,(p,dep)
                    edges.append([p,dep])
        previous.add(p)
    old_manifests={
      'results/2xn/reciprocal_symmetric_no_six/LEAN_SOURCE_MANIFEST.json':
        '854da86f4e6516080300c58a8ed38727a5b17827793f3c63311fbaaaaedf0761',
      'results/2xn/one_sided_orbit_convergence/LEAN_SOURCE_MANIFEST.json':
        '262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478'}
    inherited={}
    for p,h in old_manifests.items():
        b=(root/p).read_bytes();assert hashlib.sha256(b).hexdigest()==h,p
        for source,digest in json.loads(b)['files'].items():
            if source in inherited:assert inherited[source]==digest,source
            inherited[source]=digest
    old=set(order)-set(m['new_sources'])
    assert len(old)==19
    for p in old|extra:assert m['files'][p]==inherited[p],p
    lines=0;decls=[]
    for p in m['new_sources']:
        text=contents[p]
        assert not re.search(r'^\s*(axiom|opaque|constant)\s',text,re.M),p
        assert not re.search(r'\b(sorry|admit)\b',text),p
        lines+=len(text.splitlines())
        decls+=re.findall(r'^\s*(?:theorem|lemma)\s+([A-Za-z_][A-Za-z_0-9]*)',text,re.M)
    assert lines==1046
    assert len(m['top_theorems'])==8
    assert all(t.rsplit('.',1)[-1] in decls for t in m['top_theorems'])
    driver=contents['code/2xn/no_period_six/check_lean.sh']
    assert re.findall(r'^\s*(lean/\S+\.lean)\s*$',driver,re.M)==order
    genpath='code/2xn/no_period_six/generate_dual_temporal.py'
    generator=contents[genpath]
    assert generator.count('assert not target.exists()')==1
    prefix=generator.split('assert not target.exists()',1)[0]
    assert 'write_text' not in prefix
    env={'__file__':str(root/genpath)}
    exec(compile(prefix,str(root/genpath),'exec'),env)
    assert env['text']==contents['lean/2xn/no_period_six/DualSixTemporalOrder.lean']
    dual=contents['lean/2xn/no_period_six/DualSixTemporalOrder.lean']
    assert 'D.reciprocal' not in dual and 'C.inverse D' not in dual
    assert 'G (1/x) (1/y)=1/F x y' in dual
    final=contents['lean/2xn/no_period_six/OriginalNoSix.lean']
    assert 'original_six_periodic_tail_from_any_time_is_constant' in final
    assert m['axioms']==['propext','Classical.choice','Quot.sound']
    record={'status':'PASS frozen universal no-six closure after complete nine-source semantic read',
        'author':'agent4','started_utc':started,'finished_utc':datetime.now(timezone.utc).isoformat(),
        'manifest_sha256':expected,'source_hashes':m['files'],
        'compiled_lean_closure_modules':28,'frozen_files':39,'new_sources':9,
        'new_source_lines':lines,'unchanged_inherited_compiled_sources':19,
        'extra_frozen_generator_reference_sources':sorted(extra),
        'local_imports_closed_and_topological':True,'import_edges':edges,
        'canonical_driver_matches':True,'temporal_generator_replayed_in_memory':True,
        'different_dual_map_explicit':True,'any_original_tail_start_including_zero':True,
        'all_named_tops_declared':True,'top_theorems':m['top_theorems'],
        'no_new_axiomatic_or_admitted_declarations':True,
        'compiler_calls':0,'solver_checks':0,'worker_launches':0,
        'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'scope':'All positive finite two-row scalar six-words/projective profiles and actual matrix tails are constant; arbitrary row ratio/gauges/repeats/initialization, no auxiliary periodicity or universal convergence premise. No higher-period/global convergence/solver or literal production-query claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items()
                     if k not in ['source_hashes','import_edges','top_theorems']}))


if __name__=='__main__':main()
