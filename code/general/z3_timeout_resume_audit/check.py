#!/usr/bin/env python3
"""Pin installed Z3 bindings, official source paths and bare-check worker loops.

No solver check, production query, live process mutation or search experiment.
"""
import argparse
import ast
from datetime import datetime, timezone
import hashlib
import inspect
import json
from pathlib import Path
import sys


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def blob(raw):
    return hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    reference = Path('references/general/z3_5_4_1_solver_resume/FETCH_MANIFEST.json')
    manifest = json.loads(reference.read_text())
    assert manifest['commit'] == '145c0c51570a357cc558ce898ce77573ba9d4fbf'
    snapshots = []
    for record in manifest['source']:
        path = Path(record['local_path'])
        raw = path.read_bytes()
        assert blob(raw) == record['git_blob_sha']
        snapshots.append(dict(path=str(path), git_blob_sha=record['git_blob_sha'],
                              sha256=hashlib.sha256(raw).hexdigest(), url=record['url']))
    binding = manifest['python_binding']
    path = Path(binding['installed_path'])
    assert sha(path) == binding['sha256'] and blob(path.read_bytes()) == binding['git_blob_sha']
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    assert z3.get_full_version() == '5.4.1.0'
    assert Path(inspect.getfile(z3.Tactic)).resolve() == path.resolve()
    source = inspect.getsource(z3.Tactic.solver)
    assert 'always solve each `check()` from scratch' in source
    assert 'Z3_mk_solver_from_tactic' in source
    assert 'Z3_mk_solver_for_logic' in inspect.getsource(z3.SolverFor)
    engine = z3.SolverFor('QF_NRA')
    help_text = z3.Z3_solver_get_help(engine.ctx.ref(), engine.solver)
    defaults = [line for line in help_text.splitlines()
                if any(key in line for key in ('ignore_solver1', 'solver2_timeout', 'solver2_unknown'))]
    assert any('ignore_solver1' in line and 'default: false' in line for line in defaults)
    paths = ['code/3x3/periodic_smt_campaign/worker.py',
             'code/3x3/periodic_smt_campaign/comparison.py',
             'code/2xn/stieltjes_periodic_search/search.py',
             'code/general/solver_backend_compare.py',
             'code/general/solver_backend_compare_cnf.py']
    loops = []
    for name in paths:
        tree = ast.parse(Path(name).read_text())
        checks = [node for node in ast.walk(tree) if isinstance(node, ast.Call)
                  and isinstance(node.func, ast.Attribute) and node.func.attr == 'check']
        assert len(checks) == 1
        call = checks[0]
        assert not call.args and not call.keywords
        enclosing = [node for node in ast.walk(tree) if isinstance(node, ast.While)
                     and node.lineno <= call.lineno <= node.end_lineno]
        loop = min(enclosing, key=lambda n:n.end_lineno-n.lineno)
        altered = [node for node in ast.walk(loop) if isinstance(node, ast.Call)
                   and isinstance(node.func, ast.Attribute) and node.func.attr in ('add','push','pop','reset','set')
                   and isinstance(node.func.value, ast.Name) and node.func.value.id == 'solver']
        assert not altered
        loops.append(dict(path=name, sha256=sha(name), bare_check_line=call.lineno,
                          loop_start=loop.lineno, loop_end=loop.end_lineno,
                          no_solver_assert_push_pop_reset_param_change_in_retry_loop=True))
    libraries = {line.split()[-1] for line in Path('/proc/self/maps').read_text().splitlines()
                 if 'libz3.so' in line and line.split()[-1].startswith('/')}
    assert len(libraries) == 1
    library = Path(next(iter(libraries))).resolve()
    result = dict(status='PASS source-contract and worker-path audit', started_utc=start,
                  stopped_utc=datetime.now(timezone.utc).isoformat(), z3_version=z3.get_full_version(),
                  official_ref=manifest['ref'], official_commit=manifest['commit'],
                  installed_python_byte_identical_to_official_tag=True,
                  installed_binding_sha256=sha(path), installed_library_path=str(library),
                  installed_library_sha256=sha(library),
                  installed_api_header_sha256=sha(path.parent/'include/z3_api.h'),
                  source_snapshots=snapshots, actual_combined_solver_default_help=defaults,
                  production_loop_sources=loops, auditor_sha256=sha(__file__),
                  native_tactic_checks_resume_NLSAT_state=False,
                  current_bare_SolverFor_QF_NRA_checks_resume_tactic_state=False,
                  assertion_object_context_persistence_distinct_from_search_state=True,
                  repeated_traces_proven_bit_identical=False, solver_checks_run=0,
                  binary_reproducible_build_verified=False,
                  scope='Installed binding/API contract plus exact official version source and current driver paths. No live job changed, no empirical search run, no solver result or universal claim about every incremental backend.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({key:value for key,value in result.items() if key not in ('source_snapshots','production_loop_sources')},indent=2))


if __name__ == '__main__':
    main()
