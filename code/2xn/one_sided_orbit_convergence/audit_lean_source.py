"""Check the frozen source closure after Agent4's full semantic read.

No Lean compiler, solver, worker or production gate is invoked.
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
    manifest_path=root/'results/2xn/one_sided_orbit_convergence/LEAN_SOURCE_MANIFEST.json'
    raw=manifest_path.read_bytes()
    expected='262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478'
    assert hashlib.sha256(raw).hexdigest()==expected
    manifest=json.loads(raw)
    assert len(manifest['files'])==18
    assert len(manifest['new_sources'])==3
    assert len(manifest['dependency_order'])==14
    assert len(set(manifest['dependency_order']))==14
    assert set(manifest['local_import_closure'])==set(manifest['dependency_order'])
    sources={}
    for file,h in manifest['files'].items():
        b=(root/file).read_bytes()
        assert hashlib.sha256(b).hexdigest()==h,file
        sources[file]=b.decode()
    leans=[file for file in sources if file.endswith('.lean')]
    assert set(leans)==set(manifest['dependency_order'])
    basename={Path(file).stem:file for file in leans}
    assert len(basename)==14
    previous=set()
    edges=[]
    for file in manifest['dependency_order']:
        for line in sources[file].splitlines():
            if line.startswith('import '):
                for name in line.removeprefix('import ').split():
                    if name.startswith('Mathlib'):
                        continue
                    assert name in basename,(file,name)
                    dep=basename[name]
                    assert dep in previous,(file,dep)
                    edges.append([file,dep])
        previous.add(file)
    new_lines=0
    declarations=[]
    for file in manifest['new_sources']:
        text=sources[file]
        assert not re.search(r'^\s*(axiom|opaque|constant)\s',text,re.M),file
        assert not re.search(r'\b(sorry|admit)\b',text),file
        new_lines+=len(text.splitlines())
        for name in re.findall(r'^\s*(?:theorem|lemma)\s+([A-Za-z_][A-Za-z_0-9]*)',text,re.M):
            declarations.append({'source':file,'name':name})
    assert new_lines==499
    decl_names={d['name'] for d in declarations}
    assert all(name.rsplit('.',1)[-1] in decl_names for name in manifest['top_theorems'])
    assert manifest['axioms']==['propext','Classical.choice','Quot.sound']
    required=['originalQ','originalScalar','hside']
    assert all(any(re.search(r'\b'+word+r'\b',sources[p]) for p in manifest['new_sources']) for word in required)
    output=dict(status='PASS frozen source closure after full three-source semantic audit',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        manifest_sha256=expected,source_hashes=manifest['files'],
        lean_modules=14,frozen_files=18,new_modules=3,new_source_lines=new_lines,
        all_local_imports_closed_and_topological=True,local_import_edges=edges,
        all_named_tops_declared=True,top_theorems=manifest['top_theorems'],
        no_admitted_or_new_axiomatic_declarations=True,
        compiler_calls=0,solver_checks=0,worker_launches=0,
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        scope='Actual eventually-one-sided two-row scalar/original convergence and both-strict-sides contrapositive ONLY; no universal scalar convergence premise, topology/energy/horizon/global theorem.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(output,indent=2)+'\n')
    print(json.dumps({k:v for k,v in output.items() if k not in ['source_hashes','local_import_edges','top_theorems']}))


if __name__=='__main__':main()
