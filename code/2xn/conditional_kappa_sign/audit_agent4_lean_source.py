"""Pin the complete physical Hankel-sign closure after full semantic read.

Read-only source/hash/import checks; no compiler, solver or search.
"""
import argparse
from datetime import datetime,timezone
import hashlib,json,re
from pathlib import Path


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    root=Path(__file__).resolve().parents[3]
    mp=root/'results/2xn/conditional_kappa_sign/LEAN_SOURCE_MANIFEST.json'
    expected='62eeb1c32ae93652b901051d001eb9d0720ab5e0313a5362d9340ab1d3f918a1'
    raw=mp.read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    m=json.loads(raw)
    assert len(m['files'])==29 and len(m['new_sources'])==6
    order=m['dependency_order'];assert len(order)==len(set(order))==21
    assert set(order)==set(m['local_import_closure'])
    text={}
    for p,h in m['files'].items():
        b=(root/p).read_bytes();assert hashlib.sha256(b).hexdigest()==h,p
        text[p]=b.decode()
    assert {p for p in text if p.endswith('.lean')}==set(order)
    names={Path(p).stem:p for p in order};assert len(names)==21
    previous=set();edges=[]
    for p in order:
        for line in text[p].splitlines():
            if not line.startswith('import '):continue
            for name in line.removeprefix('import ').split():
                if name.startswith('Mathlib'):continue
                assert name in names,(p,name)
                dep=names[name];assert dep in previous,(p,dep)
                edges.append([p,dep])
        previous.add(p)
    oldp=root/'results/2xn/threshold_jump_energy/LEAN_OUTPUT_SOURCE_MANIFEST.json'
    oldraw=oldp.read_bytes()
    assert hashlib.sha256(oldraw).hexdigest()=='4b2b0ce633104963628640374ada82c715d1444e4594a0104bd7b540a741d50c'
    inherited=json.loads(oldraw)['files']
    old=set(order)-set(m['new_sources']);assert len(old)==15
    for p in old:assert m['files'][p]==inherited[p],p
    lines=0;declarations=[]
    for p in m['new_sources']:
        t=text[p];lines+=len(t.splitlines())
        assert not re.search(r'^\s*(axiom|opaque|constant)\s',t,re.M),p
        assert not re.search(r'\b(sorry|admit)\b',t),p
        declarations+=re.findall(r'^\s*(?:theorem|lemma)\s+([A-Za-z_][A-Za-z_0-9]*)',t,re.M)
    assert lines==731 and len(m['top_theorems'])==15
    assert all(t.rsplit('.',1)[-1] in declarations for t in m['top_theorems'])
    driver=text['code/2xn/conditional_kappa_sign/check_lean.sh']
    assert re.findall(r'^\s*(lean/\S+\.lean)\s*$',driver,re.M)==order
    assert m['axioms']==['propext','Classical.choice','Quot.sound']
    result={'status':'PASS complete physical Hankel-sign source audit',
      'author':'agent4','started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
      'manifest_sha256':expected,'source_hashes':m['files'],
      'lean_modules':21,'frozen_files':29,'new_sources':6,'new_source_lines':731,
      'unchanged_inherited_sources':15,'top_theorems':m['top_theorems'],
      'imports_closed_and_topological':True,'import_edges':edges,
      'canonical_driver_matches':True,'all_named_tops_declared':True,
      'no_new_axiomatic_or_admitted_declarations':True,
      'compiler_calls':0,'solver_calls':0,'worker_launches':0,
      'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
      'scope':'Same finite positive physical scalar F defect: exact Hankel derivative, guarded factorization and both strict sign equivalences away from diagonal; strict fixed-current lag ordering at three distinct ratio values and p1/p2 physical ratio derivatives. No current-Z orientation, work budget, new original convergence, period or solver claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                      ['source_hashes','import_edges','top_theorems']}))


if __name__=='__main__':main()
