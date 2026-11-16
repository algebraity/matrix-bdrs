"""Validate the immutable sufficient-family query; no check() or process spawn."""
import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
from pathlib import Path
import sys


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def load(name,path):
    spec = importlib.util.spec_from_file_location(name,path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest',type=Path,required=True)
    parser.add_argument('--metadata',type=Path,required=True)
    parser.add_argument('--runtime',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    raw_manifest = args.manifest.read_bytes()
    manifest = json.loads(raw_manifest)
    assert manifest['budget_seconds'] == 14400 and len(manifest['jobs']) == 1
    sources = manifest['source_hashes']
    assert len(sources) == 10
    for p,h in sources.items():
        assert Path(p).is_absolute() and digest(Path(p).read_bytes()) == h,p
    root = Path(__file__).resolve().parents[3]
    builder_path = Path(__file__).with_name('build.py')
    emitter_path = Path(__file__).with_name('polynomials.py')
    assert sources[str(builder_path)] == '8f57b2890993b4a2cb8f79f4b1a21bf68d51803c835ef7222b1e642d137d0edb'
    assert sources[str(emitter_path)] == 'a8b4199be98734001b7cf84c1250215817e037b869e6800a02ec9ac34e006111'
    assert sources[str(root/'code/general/uninterrupted_smt_campaign.py')] == '30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249'
    assert sources[manifest['cnf_backend']] == '8988b584c388b97e2ab5efc7c53042341458054a27328be43d0b2ce344d6b881'
    job = manifest['jobs'][0]
    assert (job['kind'],job['variables'],job['assertions'],job['backend'],job['seed']) == ('smt2',5,13,'native_nlsat_cnf',17)
    metadata_raw = args.metadata.read_bytes()
    meta = json.loads(metadata_raw)
    assert meta['encoding'] == 'compressed_T_eta_eliminated' and meta['period'] == 8
    assert meta['variables'] == ['T','d','a','q','p'] and meta['assertions'] == 13
    assert meta['seed'] == job['seed'] and meta['solver_checks'] == 0
    assert meta['eta_reconstruction'] == '-g0/p0'
    assert meta['temporal_word'] == '(1/d,a,q,p,d,1/a,1/q,1/p)'
    assert meta['first_original_output'] == 'B(q)'
    for path,h in meta['source_hashes'].items():
        assert sources[str(root/path)] == h
    sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    assert z3.get_full_version() == '5.4.1.0'
    builder = load('frozen_actual_family_builder',builder_path)
    emitter = load('frozen_pure_family_arithmetic',emitter_path)
    generated,data = builder.build(z3,17)
    raw = Path(job['input']).read_bytes()
    assert raw == generated.sexpr().encode()
    assert digest(raw) == job['input_sha256'] == meta['input_sha256']
    assert Path(job['input']).resolve() == Path(meta['input']).resolve()
    parsed = z3.parse_smt2_string(raw.decode())
    assert len(parsed) == 13
    T,d,a,q,p = z3.Reals('T d a q p')
    pairs = emitter.compressed_polynomials(T,d,a,q,p)
    (g0,p0),(g1,p1),(g2,p2),(g3,p3) = pairs
    expected = [d>1,d*a>=1,a<1,d*q>=1,q<=d,d*p>=1,p<=d,
                T>2,T*d>d*d+1,p0>0,g1*p0-g0*p1==0,
                g2*p0-g0*p2==0,g3*p0-g0*p3==0]
    assert meta['max_degree_upper_bound'] == 13
    assert [max(builder.degree(z3,a.arg(0)),builder.degree(z3,a.arg(1))) for a in parsed] == meta['assertion_degree_upper_bounds']
    # Exact serialization covers only harmless parser association changes.
    assert [a.sexpr() for a in parsed] == [a.sexpr() for a in expected]
    seen,variables,stack = set(),set(),list(parsed)
    while stack:
        expr = stack.pop()
        key = expr.get_id()
        if key in seen:
            continue
        seen.add(key)
        assert not z3.is_quantifier(expr)
        if expr.decl().kind() == z3.Z3_OP_UNINTERPRETED:
            assert expr.num_args() == 0 and expr.sort().kind() == z3.Z3_REAL_SORT
            variables.add(expr.decl().name())
        assert expr.decl().kind() != z3.Z3_OP_DIV
        stack.extend(expr.children())
    assert variables == {'T','d','a','q','p'}
    factory = load('frozen_native_CNF_factory',manifest['cnf_backend'])
    forwarded = factory.make_solver(z3,parsed,job['backend'],17)
    assert len(forwarded.assertions()) == 13
    assert all(a.eq(b) for a,b in zip(parsed,forwarded.assertions()))
    # Collapsing the word violates the emitted domain and p0 sign.
    collapsed = [(T,z3.RealVal(3)),(d,z3.RealVal(1)),(a,z3.RealVal(1)),(q,z3.RealVal(1)),(p,z3.RealVal(1))]
    truth = [z3.simplify(z3.substitute(a,*collapsed)) for a in parsed]
    assert all(z3.is_true(v) or z3.is_false(v) for v in truth)
    assert z3.is_false(truth[0]) and z3.is_false(truth[9])
    status_path = args.runtime/'status.json'
    status_bytes = status_path.read_bytes()
    status = json.loads(status_bytes)
    assert status['stage'] == 'waiting_for_audit'
    assert status['requested_jobs'] == 1 and status['actual_live_workers'] == 0
    assert status['manifest_sha256'] == digest(raw_manifest)
    result = dict(status='PASS',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        manifest=str(args.manifest.resolve()),manifest_sha256=digest(raw_manifest),
        source_hashes=sources,input_sha256=digest(raw),metadata_sha256=digest(metadata_raw),
        waiting_status_sha256=digest(status_bytes),
        variables=sorted(variables),assertions=13,backend=job['backend'],seed=17,
        encoding=meta['encoding'],all_thirteen_expected_assertions_identical=True,
        all_assertions_forwarded_AST_identically=True,
        strict_positive_eta_sign_present=True,collapsed_word_rejected=True,
        budget_seconds=14400,one_check_per_fresh_attempt_source_unchanged=True,
        solver_checks=0,worker_launches=0,
        auditor_sha256=digest(Path(__file__).read_bytes()),
        scope='Prelaunch source/input/backend gate for one sufficient balanced symmetric physical family. No feasible tuple, verified SAT/UNSAT or universal two-row result.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_hashes'}))


if __name__ == '__main__':
    main()
