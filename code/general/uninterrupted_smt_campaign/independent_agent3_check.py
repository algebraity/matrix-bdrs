"""Procedural runner controls using fake solver objects; no Z3 solver check.

Imports the runner as a module, replaces its Z3 import with a tiny in-memory
interface, and exercises the actual frozen backend factory functions. No worker
subprocess, production input, signal, lock or live runtime is touched.
"""
import argparse
import ast
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
from pathlib import Path
import resource
import sys
import tempfile
import types


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


class Expr:
    def __init__(self, name): self.name = name
    def eq(self, other): return isinstance(other, Expr) and self.name == other.name


class Value:
    def sexpr(self): return '(/ 1.0 2.0)'
    def as_decimal(self, places): return '0.5'


class Decl:
    def __init__(self, name): self._name = name
    def arity(self): return 0
    def name(self): return self._name
    def __call__(self): return Expr(self._name)


class Model:
    def eval(self, expr, model_completion=False):
        return True if expr.name.startswith('assert') else Value()
    def decls(self): return [Decl('x'), Decl('y')]


class FakeSolver:
    def __init__(self, world):
        self.world, self.parameters, self.forwarded = world, {}, []
        world.solvers.append(self)
    def set(self, **kwargs): self.parameters.update(kwargs)
    def add(self, *assertions): self.forwarded.extend(assertions)
    def assertions(self): return self.forwarded
    def check(self):
        self.world.fake_checks += 1
        return self.world.answer
    def model(self): return Model()
    def reason_unknown(self): return self.world.reason


class Tactic:
    def __init__(self, world): self.world = world
    def solver(self): return FakeSolver(self.world)


class FakeZ3(types.ModuleType):
    def __init__(self, answer, reason):
        super().__init__('z3')
        self.answer, self.reason = answer, reason
        self.solvers, self.fake_checks = [], 0
        self.sat, self.unsat, self.unknown = 'sat', 'unsat', 'unknown'
    def SolverFor(self, logic):
        assert logic == 'QF_NRA'
        return FakeSolver(self)
    def Tactic(self, name): return Tactic(self)
    def With(self, tactic, **kwargs): return tactic
    def Then(self, *args): return Tactic(self)
    def parse_smt2_string(self, raw): return [Expr('assert0'), Expr('assert1')]
    def get_full_version(self): return 'MOCK: NO REAL Z3 SOLVER CHECK'
    def is_true(self, value): return value is True
    def is_rational_value(self, value): return isinstance(value, Value)
    def is_algebraic_value(self, value): return False


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    root = Path(__file__).resolve().parents[3]
    runner_path = root/'code/general/uninterrupted_smt_campaign.py'
    pinned = sha(runner_path)
    tree = ast.parse(runner_path.read_text())
    checks = [(n.name, c.lineno) for n in tree.body if isinstance(n, ast.FunctionDef)
              for c in ast.walk(n) if isinstance(c, ast.Call) and
              isinstance(c.func, ast.Attribute) and c.func.attr == 'check']
    assert len(checks) == 1 and checks[0][0] == 'attempt', checks
    spec = importlib.util.spec_from_file_location('agent3_mock_audited_runner', runner_path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    original_z3 = sys.modules.get('z3')
    original_limit = resource.setrlimit
    original_clock = module.time.monotonic
    original_limits = resource.getrlimit(resource.RLIMIT_AS)
    resource.setrlimit = lambda kind, bounds: None
    module.time.monotonic = lambda: 100.0
    sources = [runner_path, root/'code/general/solver_backend_compare.py',
               root/'code/general/solver_backend_compare_cnf.py']
    source_hashes = {str(p): sha(p) for p in sources}
    records = []
    try:
        with tempfile.TemporaryDirectory(prefix='agent3-uninterrupted-mock-', dir=root/'.work') as td:
            parent = Path(td)
            fixtures = [('native_nlsat','unknown','timeout',200.0),
                        ('native_nlsat_cnf','unknown','max. memory exceeded',200.0),
                        ('smt_no_elimination','unknown','resource limit',200.0),
                        ('default_smt','sat','',200.0),
                        ('native_nlsat_cnf','unsat','',200.0),
                        ('default_smt','unknown','timeout',99.0)]
            for index,(backend,answer,reason,deadline) in enumerate(fixtures):
                runtime = parent/f'case_{index}'
                runtime.mkdir()
                query = parent/f'fixture_{index}.mock-input'
                query.write_text('MOCK INPUT: not an actual SMT query\n')
                job = {'name':'mock_job','group':'mock_only','kind':'smt2',
                       'scope':'MOCK CONTROL; NOT A REAL SOLVER ANSWER',
                       'input':str(query),'input_sha256':sha(query),
                       'seed':17,'variables':2,'assertions':2,'backend':backend}
                data = {'source_hashes':source_hashes,'jobs':[job],
                        'legacy_backend':str(sources[1]),'cnf_backend':str(sources[2]),
                        'budget_seconds':14400}
                manifest = parent/f'manifest_{index}.json'
                manifest.write_text(json.dumps(data))
                (runtime/'AUDIT_GATE.json').write_text(json.dumps({
                    'status':'PASS','manifest_sha256':sha(manifest),
                    'source_hashes':source_hashes}))
                world = FakeZ3(answer,reason)
                sys.modules['z3'] = world
                module.attempt(manifest,runtime,0,0,deadline)
                status = json.loads((runtime/'mock_job/attempt_0000/status.json').read_text())
                expected = 0 if deadline <= 100 else 1
                assert world.fake_checks == expected
                assert status['check_calls'] == expected
                solver = world.solvers[-1]
                assert len(solver.forwarded) == 2
                if expected:
                    assert solver.parameters['timeout'] == 100000
                    assert status['uninterrupted_timeout_ms'] == 100000
                    assert status['forwarded_AST_identical'] is True
                if answer == 'sat':
                    assert status['stage'] == 'SAT_CANDIDATE_UNVERIFIED'
                    assert set(status['candidate_assignments']) == {'x','y'}
                elif answer == 'unsat':
                    assert status['stage'] == 'UNSAT_UNVERIFIED'
                elif not expected or reason == 'timeout':
                    assert status['stage'] == 'BUDGET_FINISHED_UNKNOWN'
                else:
                    assert status['stage'] == 'UNKNOWN'
                records.append({'backend':backend,'fake_answer':answer,
                                'fake_checks':world.fake_checks,'stage':status['stage'],
                                'remaining_timeout_overrode_factory':bool(expected)})
    finally:
        resource.setrlimit = original_limit
        module.time.monotonic = original_clock
        if original_z3 is None: sys.modules.pop('z3',None)
        else: sys.modules['z3'] = original_z3
    assert resource.getrlimit(resource.RLIMIT_AS) == original_limits
    assert sha(runner_path) == pinned, 'Runner changed during the controls; rerun after freeze.'
    result = {'status':'PASS static and mock-only attempt controls',
              'started_utc':start,'stopped_utc':now(), 'runner_sha256':pinned,
              'source_hashes':source_hashes,'static_check_locations':checks,
              'controls':records,'real_solver_checks':0,'worker_subprocesses_launched':0,
              'live_handles_touched':0,
              'scope':'One-check/remaining-timeout/forwarded-assertion/model-status attempt logic only. No supervisor signal or live-worker test; full procedural review and final immutable manifest gate separate.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
