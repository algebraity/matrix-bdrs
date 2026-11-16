"""Bind the replacement portfolio without solver checks or worker launches."""
import argparse
from collections import Counter
from datetime import datetime, timezone
import gc
import hashlib
import importlib.util
import json
from pathlib import Path
import sys


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def load(name,path):
    spec = importlib.util.spec_from_file_location(name,path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest',type=Path,required=True)
    parser.add_argument('--snapshot',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    raw = args.manifest.read_bytes()
    manifest = json.loads(raw)
    snap_raw = args.snapshot.read_bytes()
    snap = json.loads(snap_raw)
    assert snap['manifest_sha256'] == sha(raw)
    assert Path(snap['manifest']).resolve() == args.manifest.resolve()
    jobs = manifest['jobs']
    assert len(jobs) == snap['jobs'] == 36
    assert manifest['budget_seconds'] == 14400
    assert len({j['name'] for j in jobs}) == 36
    sources = manifest['source_hashes']
    assert sources == snap['source_hashes']
    assert len(sources) == 40
    for p,expected in sources.items():
        assert Path(p).is_absolute() and sha(Path(p).read_bytes()) == expected,p
    driver_path = Path('code/general/uninterrupted_smt_campaign.py').resolve()
    assert sources[str(driver_path)] == '30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249'
    expected_code = {
        manifest['matrix_builder']:'6d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019',
        manifest['legacy_backend']:'1bfe174113fa389f4822197ed22f1a667110f0d450a87d59f4e795c229077d0d',
        manifest['cnf_backend']:'8988b584c388b97e2ab5efc7c53042341458054a27328be43d0b2ce344d6b881',
    }
    for p,h in expected_code.items():
        assert sources[p] == h
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    assert z3.get_full_version() == '5.4.1.0'
    builder = load('audited_matrix_builder',manifest['matrix_builder'])
    legacy = load('audited_legacy_factory',manifest['legacy_backend'])
    cnf = load('audited_cnf_factory',manifest['cnf_backend'])
    driver = load('audited_campaign_driver',driver_path)
    snapshot_entries = {item['job']:item for item in snap['snapshots']}
    assert set(snapshot_entries) == {j['name'] for j in jobs}
    records = []
    for job in jobs:
        entry = snapshot_entries[job['name']]
        saved = Path(entry['old_status'])
        old_bytes = saved.read_bytes()
        assert sha(old_bytes) == entry['old_status_sha256']
        old = json.loads(old_bytes)
        inp = Path(job['input'])
        inp_bytes = inp.read_bytes()
        assert sha(inp_bytes) == job['input_sha256'] == entry['query_bytes_sha256']
        assert sources[str(inp)] == job['input_sha256']
        if old.get('query_sha256'):
            assert old['query_sha256'] == job['input_sha256']
        assert old['assertions'] == job['assertions']
        if 'variables' in old:
            assert old['variables'] == job['variables']
        if job['kind'] == 'matrix':
            assert job['config'] == old['config']
            assert driver.config_for_attempt(job,0) == old['config']
            assert job['seed'] == old['config']['seed']
            original,data = builder.build(z3,job['config'],include_cuts=job['include_cuts'])
            assert original.sexpr().encode() == inp_bytes
            assert len(data['variables']) == job['variables']
            if job['original_shard']:
                assert job['include_cuts'] and job['snapshot_attempt'] == old['attempt']
                base = dict(job['base_config'])
                attempt = job['snapshot_attempt']
                expected = dict(base,attempt=attempt,seed=base['seed']+1009*attempt)
                if attempt:
                    palette = [4,5,6,8,10,12]
                    expected['period'] = palette[(palette.index(base['period'])+attempt)%6]
                    for key in ['matrix_exponent','orbit_exponent','mass_floor_exponent']:
                        if expected.get(key) is not None:
                            expected[key] += 8*attempt
                assert expected == job['config']
                for retry in [1,2]:
                    later = driver.config_for_attempt(job,retry)
                    assert later['attempt'] == attempt+retry
                    assert later['seed'] == base['seed']+1009*(attempt+retry)
            else:
                assert not job['include_cuts']
                later = driver.config_for_attempt(job,1)
                assert later == dict(job['config'],seed=job['seed']+1009)
        else:
            assert job['kind'] == 'smt2'
            originals = [p for p in old['source_hashes'] if p.endswith('.smt2')]
            assert len(originals) == 1
            assert inp_bytes == Path(originals[0]).read_bytes()
            assert sha(inp_bytes) == old['source_hashes'][originals[0]]
            assert old['backend'] == job['backend'] and old['seed'] == job['seed']
        assertions = z3.parse_smt2_string(inp_bytes.decode())
        assert len(assertions) == job['assertions']
        stack,seen,variables = list(assertions),set(),set()
        while stack:
            node = stack.pop()
            identity = node.get_id()
            if identity in seen:
                continue
            seen.add(identity)
            if node.decl().kind() == z3.Z3_OP_UNINTERPRETED and node.num_args() == 0:
                variables.add(node.decl().name())
            stack.extend(node.children())
        assert len(variables) == job['variables']
        assert job['backend'] in ['default_smt','smt_no_elimination','native_nlsat','native_nlsat_cnf']
        factory = legacy if job['backend']=='native_nlsat' else cnf
        forwarded = factory.make_solver(z3,assertions,job['backend'],job['seed'])
        assert len(forwarded.assertions()) == len(assertions)
        assert all(a.eq(b) for a,b in zip(assertions,forwarded.assertions()))
        records.append(dict(name=job['name'],kind=job['kind'],group=job['group'],
            backend=job['backend'],seed=job['seed'],variables=len(variables),
            assertions=len(assertions),input_sha256=sha(inp_bytes),
            source_snapshot_preserved=True,forwarded_AST_identical=True))
        del assertions,forwarded
        gc.collect()
    assert sum(j.get('original_shard',False) for j in jobs) == 20
    assert sum(j['kind']=='matrix' for j in jobs) == 22
    record = dict(status='PASS',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        manifest=str(args.manifest.resolve()),manifest_sha256=sha(raw),
        snapshot_sha256=sha(snap_raw),source_hashes=sources,
        jobs=len(jobs),generated_matrix_queries=22,immutable_smt2_queries=14,
        requested_original_shards=20,budget_seconds=14400,
        backend_counts=dict(Counter(j['backend'] for j in jobs)),
        group_counts=dict(Counter(j['group'] for j in jobs)),
        all_initial_bytes_configs_seeds_and_ASTs_preserved=True,
        real_solver_checks=0,real_child_process_launches=0,
        auditor_sha256=sha(Path(__file__).read_bytes()),records=records,
        scope='Source/initial-query forwarding and procedural gate only. No verified SAT, UNSAT, physical cycle or convergence conclusion.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k not in ['source_hashes','records']}))


if __name__ == '__main__':
    main()
