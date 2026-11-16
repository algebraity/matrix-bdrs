"""Frozen OUTPUT source closure after Agent4's complete semantic read.

No compiler, numerical evaluator, solver or production worker is invoked.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    mp = root / 'results/2xn/threshold_jump_energy/LEAN_OUTPUT_SOURCE_MANIFEST.json'
    raw = mp.read_bytes()
    expected = '4b2b0ce633104963628640374ada82c715d1444e4594a0104bd7b540a741d50c'
    assert hashlib.sha256(raw).hexdigest() == expected
    manifest = json.loads(raw)
    assert len(manifest['files']) == 29
    order = manifest['dependency_order']
    assert len(order) == len(set(order)) == 23
    assert set(order) == set(manifest['local_import_closure'])
    assert len(manifest['new_sources']) == 2
    contents = {}
    for p, h in manifest['files'].items():
        data = (root / p).read_bytes()
        assert hashlib.sha256(data).hexdigest() == h, p
        contents[p] = data.decode()
    leans = {p for p in contents if p.endswith('.lean')}
    assert leans == set(order)
    names = {Path(p).stem: p for p in leans}
    assert len(names) == 23
    previous, edges = set(), []
    for p in order:
        for line in contents[p].splitlines():
            if line.startswith('import '):
                for name in line.removeprefix('import ').split():
                    if name.startswith('Mathlib'):
                        continue
                    assert name in names, (p, name)
                    dep = names[name]
                    assert dep in previous, (p, dep)
                    edges.append([p, dep])
        previous.add(p)
    inherited = {}
    for p, h in manifest['inherited_sources_verified_against'].items():
        b = (root / p).read_bytes()
        assert hashlib.sha256(b).hexdigest() == h, p
        for source, digest in json.loads(b)['files'].items():
            if source in inherited:
                assert inherited[source] == digest, source
            inherited[source] = digest
    old_leans = leans - set(manifest['new_sources'])
    assert len(old_leans) == 21
    assert all(manifest['files'][p] == inherited[p] for p in old_leans)
    declarations = []
    lines = 0
    for p in manifest['new_sources']:
        text = contents[p]
        assert not re.search(r'^\s*(axiom|opaque|constant)\s', text, re.M), p
        assert not re.search(r'\b(sorry|admit)\b', text), p
        lines += len(text.splitlines())
        declarations += re.findall(r'^\s*(?:theorem|lemma)\s+([A-Za-z_][A-Za-z_0-9]*)', text, re.M)
    assert lines == 240
    assert all(t.rsplit('.', 1)[-1] in declarations for t in manifest['top_theorems'])
    driver = contents['code/2xn/threshold_jump_energy/check_output_lean.sh']
    driver_order = re.findall(r'^\s*(lean/\S+\.lean)\s*$', driver, re.M)
    assert driver_order == order
    assert manifest['axioms'] == ['propext', 'Classical.choice', 'Quot.sound']
    required = ['momentRatio_bounds', 'actual_output_ratio', 'originalDefect',
                'original_scalar_spec', 'original_output_defect_tendsto_zero_of_log_velocity']
    combined = '\n'.join(contents[p] for p in manifest['new_sources'])
    assert all(re.search(r'\b' + s + r'\b', combined) for s in required)
    record = {
        'status': 'PASS frozen OUTPUT closure after full two-source semantic read',
        'author': 'agent4', 'started_utc': start,
        'finished_utc': datetime.now(timezone.utc).isoformat(),
        'manifest_sha256': expected, 'source_hashes': manifest['files'],
        'lean_modules': 23, 'frozen_files': 29, 'new_modules': 2,
        'new_source_lines': lines, 'unchanged_inherited_lean_sources': 21,
        'all_local_imports_closed_and_topological': True,
        'local_import_edges': edges, 'canonical_driver_order_matches': True,
        'all_named_tops_declared': True, 'top_theorems': manifest['top_theorems'],
        'no_admitted_or_new_axiomatic_declarations': True,
        'compiler_calls': 0, 'solver_checks': 0, 'worker_launches': 0,
        'auditor_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'scope': 'Exact SAME physical OUTPUT ratio and one-cap/logcosh/quadratic errors, with deterministic original-history binding and only conditional velocity-to-defect decay. No energy, global convergence, unconditional defect decay, topology or production cut.',
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps({k: v for k, v in record.items()
                      if k not in ['source_hashes', 'local_import_edges', 'top_theorems']}))


if __name__ == '__main__':
    main()
