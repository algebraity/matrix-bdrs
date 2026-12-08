"""Run the chunk modules with at most WORKERS concurrent Lean processes (default 9).

Memory: each process gets Lean's -M 2400 limit (the largest module peaks at about 2.3 GB), no new
process starts while the total resident memory of running checks exceeds RSS_START_LIMIT_KB, and
a watchdog kills and requeues the largest check if the total exceeds KILL_LIMIT_KB. An
address-space limit is not used, because Lean then fails to create its threads.
"""
import json
import os
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(os.environ.get('BDRS_CR43_BUILD', ROOT / '.work/lean/cross_ratio_43_convergence'))
MATHLIB = Path(os.environ.get('BDRS_MATHLIB_PROJECT', ROOT / '.lean'))
LEAN = os.environ.get('BDRS_LEAN_BIN', str(MATHLIB / '.tools/lean-4.35.0-linux/bin/lean'))
WORKERS = int(sys.argv[1]) if len(sys.argv) > 1 else 9
GEN = ROOT / 'lean/general/cross_ratio_43_convergence/certificate'
RSS_START_LIMIT_KB = 16_000_000
KILL_LIMIT_KB = 20_000_000
LOG = HERE / 'run_chunks.log'


def rss_kb(pid):
    try:
        for line in open(f'/proc/{pid}/status'):
            if line.startswith('VmRSS:'):
                return int(line.split()[1])
    except OSError:
        pass
    return 0


def log(msg):
    stamp = time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())
    with open(LOG, 'a') as f:
        f.write(f'{stamp} {msg}\n')


def main():
    summary = json.load(open(GEN / 'plan_summary.json'))
    mods = sorted(summary['modules'], key=lambda m: -m[1])
    done = {line.split()[3] for line in open(LOG) if ' end OK ' in line} if LOG.exists() else set()
    queue = [m for m, _ in mods if m not in done]
    (HERE / 'build').mkdir(parents=True, exist_ok=True)
    (HERE / 'logs').mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, LEAN_PATH=str(HERE / 'build'))
    running = {}
    log(f'start {len(queue)} modules, workers {WORKERS}')
    while queue or running:
        for mod, (proc, t0, fh) in list(running.items()):
            if proc.poll() is not None:
                fh.close()
                status = 'OK' if proc.returncode == 0 else f'FAIL({proc.returncode})'
                log(f'end {status} {mod} {time.time() - t0:.0f}s')
                del running[mod]
        total = sum(rss_kb(p.pid) for p, _, _ in running.values())
        if total > KILL_LIMIT_KB:
            # Watchdog: keep the total resident memory under the 20 GB cap.
            mod, (proc, _, _) = max(running.items(), key=lambda kv: rss_kb(kv[1][0].pid))
            proc.kill()
            log(f'watchdog killed {mod} at total rss {total} KiB')
            queue.append(mod)
        if queue and len(running) < WORKERS and total < RSS_START_LIMIT_KB:
            mod = queue.pop(0)
            fh = open(HERE / 'logs' / f'{mod}.log', 'w')
            proc = subprocess.Popen(
                ['/usr/bin/time', '-f', 'Elapsed %e s, peak RSS %M KiB', LEAN, '-j', '1', '-M', '2400',
                 '-o', str(HERE / 'build' / f'{mod}.olean'), str(GEN / f'{mod}.lean')],
                stdout=fh, stderr=subprocess.STDOUT, env=env, cwd=ROOT)
            running[mod] = (proc, time.time(), fh)
            log(f'launch {mod} (running rss {total} KiB)')
        time.sleep(1)
    log('all done')


if __name__ == '__main__':
    main()
