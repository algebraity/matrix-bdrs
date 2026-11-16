"""Pin the Gamma-class Lean source after Agent4's complete seven-body read.

No compiler, solver, physical trajectory or production worker is invoked.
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
    mp=root/'results/2xn/quadratic_crossratio_convergence/LEAN_SOURCE_MANIFEST.json'
    expected='cae40bdca2f52b911457dc55955d8c52e4ed9c5a390110dc2d94ddae0304e4fa'
    raw=mp.read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    m=json.loads(raw)
    assert len(m['files'])==31 and len(m['new_sources'])==7
    order=m['dependency_order']
    assert len(order)==len(set(order))==24
    assert set(order)==set(m['local_import_closure'])
    content={}
    for path,digest in m['files'].items():
        b=(root/path).read_bytes()
        assert hashlib.sha256(b).hexdigest()==digest,path
        content[path]=b.decode()
    assert {p for p in content if p.endswith('.lean')}==set(order)
    names={Path(p).stem:p for p in order};assert len(names)==24
    prior=set();edges=[]
    for path in order:
        for line in content[path].splitlines():
            if not line.startswith('import '):continue
            for name in line.removeprefix('import ').split():
                if name.startswith('Mathlib'):continue
                assert name in names,(path,name)
                dep=names[name];assert dep in prior,(path,dep)
                edges.append([path,dep])
        prior.add(path)
    inherited={}
    old_manifests={
      'results/2xn/no_period_six/LEAN_SOURCE_MANIFEST.json':
        '3112a3007abd93ede428f2df2ffbe702c45efde7921590da10617ea3a5f479f4',
      'results/general/hybrid_overlap_convergence/LEAN_SOURCE_MANIFEST.json':
        'cac034cffcd5329b7a52452b4ee82a424822278f1b6e33cd5e2238cf2ccd0745'}
    for path,digest in old_manifests.items():
        b=(root/path).read_bytes();assert hashlib.sha256(b).hexdigest()==digest
        for p,h in json.loads(b)['files'].items():
            if p in inherited:assert inherited[p]==h,p
            inherited[p]=h
    old=set(order)-set(m['new_sources']);assert len(old)==17
    for p in old:assert m['files'][p]==inherited[p],p
    declarations=[];lines=0
    for path in m['new_sources']:
        text=content[path]
        assert not re.search(r'^\s*(axiom|opaque|constant)\s',text,re.M),path
        assert not re.search(r'\b(sorry|admit)\b',text),path
        declarations+=re.findall(r'^\s*(?:theorem|lemma)\s+([A-Za-z_][A-Za-z_0-9]*)',text,re.M)
        lines+=len(text.splitlines())
    assert len(m['top_theorems'])==10
    assert all(t.rsplit('.',1)[-1] in declarations for t in m['top_theorems'])
    driver=content['code/2xn/quadratic_crossratio_convergence/check_lean.sh']
    assert re.findall(r'^\s*(lean/\S+\.lean)\s*$',driver,re.M)==order
    assert m['axioms']==['propext','Classical.choice','Quot.sound']
    assert m['contrast_bound']=='676/25' and m['integer_cap_corollary']==27
    assert m['scalar_log_energy_factor']=='99/100'
    record={
      'status':'PASS frozen Gamma-class closure after complete seven-source semantic read',
      'author':'agent4','started_utc':started,
      'finished_utc':datetime.now(timezone.utc).isoformat(),
      'manifest_sha256':expected,'source_hashes':m['files'],
      'lean_modules':24,'frozen_files':31,'new_sources':7,'new_source_lines':lines,
      'unchanged_inherited_sources':17,'top_theorems':m['top_theorems'],
      'local_imports_closed_and_topological':True,'import_edges':edges,
      'canonical_driver_matches':True,'all_named_tops_declared':True,
      'no_new_axiomatic_or_admitted_declarations':True,
      'compiler_calls':0,'solver_checks':0,'worker_launches':0,
      'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
      'scope':'Every positive original two-row input/start at cleared cross-ratio cap 676/25, including cap27: positive limiting factors and both equal-total prescribed marginals. Explicit scalar log-energy factor (99/100)^n. No unrestricted two-row/three-row convergence, new solver result, production cut or source change.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k not in
                      ['source_hashes','import_edges','top_theorems']}))


if __name__=='__main__':main()
