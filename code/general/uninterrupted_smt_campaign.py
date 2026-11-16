#!/usr/bin/env python3
"""Audited immutable queries, one uninterrupted check per fresh worker attempt."""
import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
import math
import os
from pathlib import Path
import resource
import signal
import subprocess
import sys
import time


def utc():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def atomic(path, value):
    temp = path.with_name(path.name + '.tmp')
    temp.write_text(json.dumps(value, indent=2) + '\n')
    temp.replace(path)


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify_gate(manifest_path, runtime):
    manifest = json.loads(manifest_path.read_text())
    gate = json.loads((runtime / 'AUDIT_GATE.json').read_text())
    assert gate['status'] == 'PASS'
    assert gate['manifest_sha256'] == sha(manifest_path)
    for path, digest in manifest['source_hashes'].items():
        assert gate['source_hashes'].get(path) == digest == sha(path), path
    return manifest


def config_for_attempt(job, retry):
    cfg = dict(job['config'])
    if retry == 0:
        return cfg
    if job.get('original_shard'):
        base = job['base_config']
        attempt = job['snapshot_attempt'] + retry
        cfg = dict(base)
        cfg.update(attempt=attempt, seed=base['seed'] + 1009 * attempt)
        palette = [4, 5, 6, 8, 10, 12]
        cfg['period'] = palette[(palette.index(base['period']) + attempt) % len(palette)]
        for key in ['matrix_exponent', 'orbit_exponent', 'mass_floor_exponent']:
            if cfg.get(key) is not None:
                cfg[key] += 8 * attempt
    else:
        cfg['seed'] = job['seed'] + 1009 * retry
    return cfg


def attempt(manifest_path, runtime, index, retry, deadline):
    resource.setrlimit(resource.RLIMIT_AS, (3 * 1024**3, 3 * 1024**3))
    manifest = verify_gate(manifest_path, runtime)
    job = manifest['jobs'][index]
    directory = runtime / job['name'] / ('attempt_%04d' % retry)
    directory.mkdir(parents=True)
    status_path = directory / 'status.json'
    record = dict(stage='building', started_utc=utc(), updated_utc=utc(),
                  job=job['name'], group=job['group'], retry=retry,
                  pid=os.getpid(), input_kind=job['kind'],
                  scope=job['scope'], source_manifest_sha256=sha(manifest_path))
    atomic(status_path, record)
    try:
        sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
        import z3
        if job['kind'] == 'matrix':
            cfg = config_for_attempt(job, retry)
            builder = load('frozen_matrix_query', manifest['matrix_builder'])
            original, data = builder.build(z3, cfg, include_cuts=job['include_cuts'])
            raw = original.sexpr().encode()
            seed = cfg['seed']
            record.update(config=cfg, variables=len(data['variables']),
                          derived_cuts=data['cut_assertions'])
        else:
            assert job['kind'] == 'smt2'
            assert sha(job['input']) == job['input_sha256']
            raw = Path(job['input']).read_bytes()
            seed = job['seed'] + 1009 * retry
            record['variables'] = job['variables']
        digest = hashlib.sha256(raw).hexdigest()
        if retry == 0:
            assert digest == job['input_sha256'], (job['name'], digest)
        (directory / 'input.smt2').write_bytes(raw)
        assertions = z3.parse_smt2_string(raw.decode())
        if retry == 0:
            assert len(assertions) == job['assertions']
        backend = job['backend']
        factory_path = manifest['legacy_backend'] if backend == 'native_nlsat' else manifest['cnf_backend']
        factory = load('frozen_backend_factory', factory_path)
        solver = factory.make_solver(z3, assertions, backend, seed)
        assert len(solver.assertions()) == len(assertions)
        assert all(a.eq(b) for a, b in zip(assertions, solver.assertions()))
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            record.update(stage='BUDGET_FINISHED_UNKNOWN', updated_utc=utc(), check_calls=0)
            atomic(status_path, record)
            return
        timeout_ms = max(1, math.ceil(1000 * remaining))
        solver.set(timeout=timeout_ms)
        record.update(stage='solving', solve_started_utc=utc(), updated_utc=utc(),
                      solver='Z3', version=z3.get_full_version(), backend=backend,
                      seed=seed, threads=1, solver_memory_mb=2048,
                      address_space_mb=3072, assertions=len(assertions),
                      input_sha256=digest, uninterrupted_timeout_ms=timeout_ms,
                      check_calls=1, forwarded_AST_identical=True,
                      timeout_strategy='ONE check call; no timeout retry or search-resume claim')
        atomic(status_path, record)
        answer = solver.check()
        record.update(updated_utc=utc(), last_answer=str(answer))
        if answer == z3.sat:
            model = solver.model()
            assert all(z3.is_true(model.eval(a, model_completion=True)) for a in assertions)
            values = {}
            for decl in model.decls():
                if decl.arity() == 0:
                    value = model.eval(decl(), model_completion=True)
                    item = {'exact': value.sexpr()}
                    if z3.is_rational_value(value) or z3.is_algebraic_value(value):
                        item['decimal_guidance'] = value.as_decimal(260)
                    values[decl.name()] = item
            record.update(stage='SAT_CANDIDATE_UNVERIFIED', candidate_assignments=values,
                          verification='Exact model evaluation only. Interpret scope; independent physical/original certificate required. State-only models are abstract.')
        elif answer == z3.unsat:
            record.update(stage='UNSAT_UNVERIFIED', verification='No independently checked proof; no solver proof stored.')
        else:
            reason = solver.reason_unknown()
            stage = 'BUDGET_FINISHED_UNKNOWN' if 'timeout' in reason.lower() else 'UNKNOWN'
            record.update(stage=stage, reason_unknown=reason)
        atomic(directory / 'result.json', record)
        atomic(status_path, record)
    except Exception as exc:
        record.update(stage='ERROR', updated_utc=utc(), error=repr(exc))
        atomic(status_path, record)
        raise


def supervise(manifest_path, runtime):
    assert not runtime.exists()
    runtime.mkdir(parents=True)
    manifest = json.loads(manifest_path.read_text())
    assert 1 <= len(manifest['jobs']) <= 36
    names = [job['name'] for job in manifest['jobs']]
    assert len(set(names)) == len(names)
    assert all(name and set(name) <= set('abcdefghijklmnopqrstuvwxyz0123456789_-') for name in names)
    atomic(runtime / 'status.json', dict(stage='waiting_for_audit', started_utc=utc(),
           updated_utc=utc(), requested_jobs=len(names), actual_live_workers=0,
           manifest_sha256=sha(manifest_path)))
    while not (runtime / 'AUDIT_GATE.json').exists():
        time.sleep(1)
    manifest = verify_gate(manifest_path, runtime)
    started = utc()
    deadline = time.monotonic() + manifest['budget_seconds']
    active, retries, terminals = {}, {}, {}
    logs = {}
    interrupts = dict(deferred=False, pending=None, reason=None)
    previous_handlers = {sig: signal.getsignal(sig) for sig in [signal.SIGINT, signal.SIGTERM]}

    def stop_owned(sig, _frame):
        interrupts['reason'] = 'owner_signal_%d' % sig
        if interrupts['deferred']:
            interrupts['pending'] = sig
        else:
            raise KeyboardInterrupt('owned campaign stop')

    for sig in previous_handlers:
        signal.signal(sig, stop_owned)

    def launch(index, retry):
        job = manifest['jobs'][index]
        directory = runtime / job['name']
        directory.mkdir(exist_ok=True)
        log = (directory / ('attempt_%04d.stdout.log' % retry)).open('w')
        env = dict(os.environ)
        env.update(PYTHONDONTWRITEBYTECODE='1', OMP_NUM_THREADS='1',
                   OPENBLAS_NUM_THREADS='1', MKL_NUM_THREADS='1')
        interrupts['deferred'] = True
        try:
            proc = subprocess.Popen([sys.executable, str(Path(__file__).resolve()),
                   str(manifest_path), str(runtime), '--worker', str(index),
                   '--retry', str(retry), '--deadline', str(deadline)],
                   stdout=log, stderr=subprocess.STDOUT, env=env)
            active[index] = proc
            retries[index] = retry
            logs[index] = log
        except BaseException:
            log.close()
            raise
        finally:
            interrupts['deferred'] = False
            if interrupts['pending'] is not None:
                raise KeyboardInterrupt('owned stop deferred until child registration')

    try:
        for index in range(len(names)):
            launch(index, 0)
        print(json.dumps(dict(event='uninterrupted_workers_started', utc=utc(), jobs=len(names))), flush=True)
        while active:
            rows = []
            expired = time.monotonic() >= deadline
            for index, proc in list(active.items()):
                retry = retries[index]
                path = runtime / names[index] / ('attempt_%04d/status.json' % retry)
                try:
                    rec = json.loads(path.read_text())
                except (FileNotFoundError, json.JSONDecodeError):
                    rec = {}
                code = proc.poll()
                if code is not None:
                    del active[index]
                    logs.pop(index).close()
                    stage = rec.get('stage', 'ERROR_PROCESS_EXIT')
                    reported_stage = stage
                    if stage in ['building', 'solving', 'starting', 'waiting_for_audit']:
                        stage = 'ERROR_PROCESS_EXIT'
                    reason = rec.get('reason_unknown', '').lower()
                    if stage == 'UNKNOWN' and ('memory' in reason or 'resource' in reason) and not expired:
                        launch(index, retry + 1)
                        rows.append(dict(job=names[index], live=True, retry=retry+1, stage='starting_fresh_after_resource_unknown'))
                    else:
                        terminals[index] = dict(job=names[index], live=False,
                            retry=retry, exit_code=code, stage=stage,
                            reported_stage=reported_stage, updated_utc=rec.get('updated_utc'))
                        print(json.dumps(dict(event='terminal_job', utc=utc(), **terminals[index])), flush=True)
                else:
                    rows.append(dict(job=names[index], live=True, retry=retry,
                               stage=rec.get('stage', 'starting'), pid=proc.pid,
                               updated_utc=rec.get('updated_utc')))
            rows.extend(terminals.values())
            atomic(runtime / 'status.json', dict(stage='running', started_utc=started,
                   updated_utc=utc(), requested_jobs=len(names),
                   actual_live_workers=sum(p.poll() is None for p in active.values()),
                   jobs=rows, uninterrupted_budget_seconds=manifest['budget_seconds']))
            if expired and time.monotonic() >= deadline + 5:
                interrupts['reason'] = 'time_budget'
                break
            time.sleep(1)
    finally:
        interrupts['deferred'] = True
        stopped = []
        for proc in active.values():
            if proc.poll() is None:
                stopped.append(proc.pid)
                proc.terminate()
        for proc in active.values():
            try:
                proc.wait(timeout=5)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()
        for log in logs.values():
            log.close()
        final = dict(stage='all_owned_workers_terminal',
               updated_utc=utc(), started_utc=started, actual_live_workers=0,
               requested_jobs=len(names), stop_reason=interrupts['reason'] or 'all_jobs_terminal_or_exception',
               terminal_jobs=list(terminals.values()),
               cleanup_owned_jobs=[dict(job=names[i], pid=p.pid, exit_code=p.returncode,
                                       termination_requested=p.pid in stopped)
                                   for i, p in active.items()])
        atomic(runtime / 'final.json', final)
        atomic(runtime / 'status.json', final)
        for sig, old_handler in previous_handlers.items():
            signal.signal(sig, old_handler)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('manifest', type=Path)
    ap.add_argument('runtime', type=Path)
    ap.add_argument('--worker', type=int)
    ap.add_argument('--retry', type=int, default=0)
    ap.add_argument('--deadline', type=float)
    args = ap.parse_args()
    if args.worker is None:
        supervise(args.manifest, args.runtime)
    else:
        assert args.deadline is not None
        attempt(args.manifest, args.runtime, args.worker, args.retry, args.deadline)


if __name__ == '__main__':
    main()
