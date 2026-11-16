"""Finite mocks of the campaign control flow; zero solver or child launches."""
import argparse
import ast
from contextlib import contextmanager, redirect_stdout
from datetime import datetime, timezone
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import types


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


@contextmanager
def patched(obj, **changes):
    old = {name:getattr(obj,name) for name in changes}
    for name,value in changes.items():
        setattr(obj,name,value)
    try:
        yield
    finally:
        for name,value in old.items():
            setattr(obj,name,value)


def base_manifest(source, jobs):
    return dict(source_hashes={str(source):digest(source)}, jobs=jobs,
                matrix_builder='fake_builder', legacy_backend='fake_legacy',
                cnf_backend='fake_cnf', budget_seconds=2)


def write_manifest(root, source, jobs):
    path = root/'manifest.json'
    path.write_text(json.dumps(base_manifest(source,jobs)))
    return path


def gate(module, manifest, runtime):
    runtime.mkdir(parents=True,exist_ok=True)
    data = json.loads(manifest.read_text())
    module.atomic(runtime/'AUDIT_GATE.json',dict(status='PASS',
        manifest_sha256=digest(manifest),source_hashes=data['source_hashes']))


def job(name='one'):
    return dict(name=name,group='finite_mock',kind='smt2',input='unused',
                input_sha256='',seed=17,variables=1,assertions=2,
                backend='native_nlsat_cnf',scope='mock only')


class Assertion:
    def __init__(self, index):
        self.index = index

    def eq(self, other):
        return isinstance(other,Assertion) and self.index == other.index


class Solver:
    def __init__(self, assertions, answer, reason):
        self.items,self.answer,self.reason = assertions,answer,reason
        self.calls,self.settings = 0,[]

    def assertions(self):
        return self.items

    def set(self, **kw):
        self.settings.append(kw)

    def check(self):
        self.calls += 1
        return self.answer

    def reason_unknown(self):
        return self.reason

    def model(self):
        return types.SimpleNamespace(eval=lambda *a,**kw:True,decls=lambda:[])


def worker_controls(module, source):
    outcomes = [('sat','','SAT_CANDIDATE_UNVERIFIED'),
                ('unsat','','UNSAT_UNVERIFIED'),
                ('unknown','timeout','BUDGET_FINISHED_UNKNOWN'),
                ('unknown','max. memory exceeded','UNKNOWN'),
                ('unknown','resource limit','UNKNOWN'),
                ('unknown','incomplete','UNKNOWN')]
    summaries = []
    for kind in ['smt2','matrix']:
        for answer,reason,expected in outcomes:
            with tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp)
                raw = b'(assert true)\n(assert true)\n'
                query = root/'input.smt2'
                query.write_bytes(raw)
                cfg = job()
                cfg.update(kind=kind,input=str(query),input_sha256=digest(query),
                           config=dict(seed=17,period=6),include_cuts=True)
                path = write_manifest(root,source,[cfg])
                runtime = root/'runtime'
                gate(module,path,runtime)
                assertions = [Assertion(0),Assertion(1)]
                solver = Solver(assertions,answer,reason)
                fake_z3 = types.SimpleNamespace(parse_smt2_string=lambda s:assertions,
                    sat='sat',unsat='unsat',is_true=lambda value:value is True,
                    get_full_version=lambda:'mock-no-solver')
                factory = types.SimpleNamespace(make_solver=lambda *a:solver)
                builder = types.SimpleNamespace(build=lambda *a,**kw:(
                    types.SimpleNamespace(sexpr=lambda:raw.decode()),
                    dict(variables=['v'],cut_assertions=1)))
                old_z3 = sys.modules.get('z3')
                sys.modules['z3'] = fake_z3
                try:
                    with patched(module,load=lambda name,path:builder if path=='fake_builder' else factory), \
                         patched(module.resource,setrlimit=lambda *a:None):
                        module.attempt(path,runtime,0,0,module.time.monotonic()+60)
                finally:
                    if old_z3 is None:
                        del sys.modules['z3']
                    else:
                        sys.modules['z3'] = old_z3
                record = json.loads((runtime/'one/attempt_0000/status.json').read_text())
                assert record['stage'] == expected and solver.calls == 1
                assert len(solver.settings) == 1
                timeout = solver.settings[0]['timeout']
                assert 1 <= timeout <= 60000 and record['check_calls'] == 1
                assert (runtime/'one/attempt_0000/input.smt2').read_bytes() == raw
                assert record['forwarded_AST_identical'] is True
                summaries.append(dict(kind=kind,answer=answer,reason=reason,
                                      stage=expected,check_calls=solver.calls))
    return summaries


def supervisor_control(module, source, count, mode):
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        jobs = [job('j%02d'%i) for i in range(count)]
        manifest = write_manifest(root,source,jobs)
        runtime = root/'runtime'
        clock = [0.0]
        children,events,maximum = [],[],[0]
        interrupted = [False]

        class Child:
            def __init__(self, argv, **kw):
                index = int(argv[argv.index('--worker')+1])
                retry = int(argv[argv.index('--retry')+1])
                assert all(p.done for p in children if p.index == index)
                self.index,self.retry,self.pid = index,retry,1000+len(children)
                self.done,self.terminated,self.killed = False,False,False
                self.returncode = None
                self.stdout = kw['stdout']
                if mode == 'resource_retry' and index == 0 and retry == 0:
                    stage,reason = 'UNKNOWN','max. memory exceeded'
                elif mode == 'resource_retry' and index == 1:
                    stage,reason = 'UNKNOWN','timeout'
                elif mode == 'resource_retry' and index == 2:
                    stage,reason = 'SAT_CANDIDATE_UNVERIFIED',''
                else:
                    stage,reason = 'UNSAT_UNVERIFIED',''
                directory = runtime/jobs[index]['name']/('attempt_%04d'%retry)
                directory.mkdir(parents=True)
                module.atomic(directory/'status.json',dict(stage=stage,
                    reason_unknown=reason,updated_utc='mock'))
                children.append(self)
                maximum[0] = max(maximum[0],sum(not p.done for p in children))
                events.append(('launch',index,retry))
                if mode == 'launch_interrupt' and not interrupted[0]:
                    interrupted[0] = True
                    handler = module.signal.getsignal(module.signal.SIGTERM)
                    handler(module.signal.SIGTERM,None)

            def poll(self):
                if self.done:
                    return self.returncode if self.returncode is not None else 0
                if mode in ['budget','interrupt','launch_interrupt']:
                    return None
                self.done = True
                self.returncode = 0
                events.append(('exit_observed',self.index,self.retry))
                return 0

            def terminate(self):
                self.terminated = True
                if mode not in ['interrupt','launch_interrupt']:
                    self.done = True
                    self.returncode = -15

            def wait(self,timeout=None):
                if not self.done:
                    raise subprocess.TimeoutExpired('mock-child',timeout)
                return self.returncode

            def kill(self):
                self.killed,self.done = True,True
                self.returncode = -9

        def sleep(seconds):
            clock[0] += seconds
            if not (runtime/'AUDIT_GATE.json').exists():
                assert children == []
                gate(module,manifest,runtime)
            elif mode == 'interrupt' and children and not interrupted[0]:
                interrupted[0] = True
                raise KeyboardInterrupt

        try:
            with redirect_stdout(io.StringIO()), \
                 patched(module.time,monotonic=lambda:clock[0],sleep=sleep), \
                 patched(module.subprocess,Popen=Child):
                module.supervise(manifest,runtime)
        except KeyboardInterrupt:
            assert mode in ['interrupt','launch_interrupt']
        final = json.loads((runtime/'final.json').read_text())
        assert all(p.done and p.stdout.closed for p in children)
        assert final['actual_live_workers'] == 0 and maximum[0] <= count <= 36
        if mode == 'resource_retry':
            assert len(children) == count+1
            assert [p.retry for p in children if p.index == 0] == [0,1]
            assert all(p.retry == 0 for p in children if p.index != 0)
        elif mode == 'budget':
            assert len(children) == count and all(p.terminated for p in children)
        elif mode == 'interrupt':
            assert len(children) == count and all(p.terminated and p.killed for p in children)
        elif mode == 'launch_interrupt':
            assert len(children) == 1 and children[0].terminated and children[0].killed
            assert final['stop_reason'] == 'owner_signal_15'
        else:
            assert len(children) == count
        return dict(jobs=count,mode=mode,fake_children=len(children),
                    maximum_live=maximum[0],all_owned_children_reaped=True,
                    gate_before_first_launch=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    source = args.source.resolve()
    tree = ast.parse(source.read_text())
    funcs = {n.name:n for n in tree.body if isinstance(n,ast.FunctionDef)}
    checks = [n for n in ast.walk(funcs['attempt']) if isinstance(n,ast.Call)
              and isinstance(n.func,ast.Attribute) and n.func.attr=='check']
    assert len(checks) == 1
    assert not any(isinstance(n,(ast.For,ast.While)) for n in ast.walk(funcs['attempt'])
                   if checks[0] in list(ast.walk(n)))
    spec = importlib.util.spec_from_file_location('audited_uninterrupted_campaign',source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    workers = worker_controls(module,source)
    supervisors = [supervisor_control(module,source,3,'resource_retry'),
                   supervisor_control(module,source,36,'terminal'),
                   supervisor_control(module,source,2,'budget'),
                   supervisor_control(module,source,2,'interrupt'),
                   supervisor_control(module,source,2,'launch_interrupt')]
    base = dict(period=6,seed=17,matrix_exponent=8,orbit_exponent=None,
                mass_floor_exponent=12)
    cfg = dict(base,attempt=2,period=10,seed=2035,matrix_exponent=24,
               mass_floor_exponent=28)
    original = dict(config=cfg,original_shard=True,base_config=base,snapshot_attempt=2)
    assert module.config_for_attempt(original,0) == cfg
    advanced = module.config_for_attempt(original,1)
    assert advanced['period'] == 12 and advanced['seed'] == 3044
    assert advanced['matrix_exponent'] == 32 and advanced['mass_floor_exponent'] == 36
    assert advanced['orbit_exponent'] is None
    generic = dict(config=dict(seed=17,period=7),seed=17)
    assert module.config_for_attempt(generic,2) == dict(seed=2035,period=7)
    record = dict(status='PASS finite procedural control-flow audit',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        source=str(source),source_sha256=digest(source),
        auditor_sha256=digest(Path(__file__)),worker_controls=workers,
        supervisor_controls=supervisors,original_retry_formula_checked=True,
        generic_retry_changes_seed_only=True,real_solver_checks=0,
        real_child_process_launches=0,
        scope='Mock procedural branches only. Full immutable query/manifest binding is a separate receipt.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k not in ['worker_controls']}))


if __name__ == '__main__':
    main()
