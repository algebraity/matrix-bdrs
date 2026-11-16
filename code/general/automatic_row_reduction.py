#!/usr/bin/env python3
"""Run at most two row-deletion guidance chains through certified seeds.

The existing supervisor alone certifies candidates. This process chooses
one row from center posterior data, runs the frozen generic guidance
driver, and waits for both independent certificate receipts before using
an endpoint as the next seed. It neither proves a deletion theorem nor
equates a new physical model with an older root.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

import mpmath as mp

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "code/general"))
import merge_six_columns as fixed

RAW_CHECKER_SHA256 = "7a4f18a5c23231a733214594f2383e917b54506d5ac9469c79f2edfa4417a511"
POSTERIOR_CHECKER_SHA256 = "23cb8d263fac2934a84527fc334ad6f410fea0c5308a4c7ae1d00b5e3f1cbf57"


def utc():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_ready(path):
    try:
        return json.loads(path.read_text())
    except (FileNotFoundError, json.JSONDecodeError):
        return None


def atomic_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + f".{os.getpid()}.tmp")
    temporary.write_text(json.dumps(value, indent=2) + "\n")
    temporary.replace(path)


def certified_data(path):
    raw_bytes = path.read_bytes()
    data = json.loads(raw_bytes)
    m, n = data["shape"]
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    assert m == len(K) == len(r) and n == len(c) and n >= 2
    assert all(len(row) == n and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    assert data["period"] == 6 and len(data["state_centers"]) == 2 * (n - 1)
    assert min(map(Q, data["state_centers"])) > 0
    digest = hashlib.sha256(raw_bytes).hexdigest()
    receipt_pair = None
    for prefix in ("AUTO", "ROOT"):
        raw = read_ready(path.parent / f"{prefix}_QUOTIENT_REPLAY.json")
        posterior = read_ready(path.parent / f"{prefix}_POSTERIOR_REPLAY.json")
        if raw is None or posterior is None:
            continue
        if all(x.get("status") == "PASS" and x.get("certificate_sha256") == digest
               and x.get("interval_decimal_digits", 0) >= 200
               and x.get("phase_pairs_separated") == 15
               and x.get("strict_self_map") is True
               and x.get("checker_sha256") == expected
               for x, expected in ((raw, RAW_CHECKER_SHA256), (posterior, POSTERIOR_CHECKER_SHA256))):
            receipt_pair = prefix
            break
    assert receipt_pair is not None, "Both independently checked certificate receipts are required"
    return data, digest, receipt_pair


def choose_row(data, dps):
    """Posterior values here are high-precision guidance, never a deletion proof."""
    mp.mp.dps = dps
    K = [[fixed.number(Q(x)) for x in row] for row in data["kernel"]]
    r, c = [fixed.number(Q(x)) for x in data["row_marginals"]], [fixed.number(Q(x)) for x in data["column_marginals"]]
    d = len(c) - 1
    state = [mp.log(fixed.number(Q(x))) for x in data["state_centers"]]
    current, previous = state[:d], state[d:]
    peaks = [mp.mpf(0)] * len(r)
    for _ in range(6):
        z = [mp.exp(2 * x - y) for x, y in zip(current, previous)] + [mp.mpf(1)]
        den = [sum(a * b for a, b in zip(row, z)) for row in K]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(len(r))) for j in range(len(c))]
        for i in range(len(r)):
            peaks[i] = max(peaks[i], max(r[i] * K[i][j] / (den[i] * D[j]) for j in range(len(c))))
        current, previous, _ = fixed.log_step(K, r, c, current, previous)
    selected = min(range(len(r)), key=lambda i: peaks[i])
    return selected, [mp.nstr(x, 30) for x in peaks]


def register_case(configuration, name, destination):
    lock = configuration.with_suffix(".lock")
    with lock.open("a+") as handle:
        fcntl.flock(handle.fileno(), fcntl.LOCK_EX)
        cases = json.loads(configuration.read_text())
        assert name not in cases or cases[name] == destination
        cases[name] = destination
        atomic_json(configuration, cases)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--chain", action="append", required=True, help="label=source-certificate")
    parser.add_argument("--runtime-dir", type=Path, required=True)
    parser.add_argument("--case-config", type=Path, default=ROOT / ".work/candidate_watch_cases.json")
    parser.add_argument("--watch-status", type=Path, default=ROOT / ".work/candidate_watch_status.json")
    parser.add_argument("--dps", type=int, default=150)
    parser.add_argument("--max-attempts", type=int, default=300)
    parser.add_argument("--minimum-rows", type=int, default=2)
    args = parser.parse_args()
    assert 1 <= len(args.chain) <= 2 and args.minimum_rows >= 2 and args.dps >= 100
    assert not args.runtime_dir.exists(), "Preserve previous campaigns"
    args.runtime_dir.mkdir(parents=True)
    states, live = [], {}
    for entry in args.chain:
        label, source = entry.split("=", 1)
        assert re.fullmatch("[a-z][a-z0-9_]*", label)
        assert not any(s["label"] == label for s in states)
        states.append({"label": label, "source": str(Path(source).resolve()), "stage": "ready", "history": []})
    driver = ROOT / "code/general/remove_rows_generic.py"
    driver_digest = sha(driver)
    helper = ROOT / "code/general/periodic_row_kernel_controls_generic.py"
    helper_digest = sha(helper)
    runtime_digest = sha(Path(__file__))
    started = utc()

    def save():
        atomic_json(args.runtime_dir / "status.json", {
            "started_utc": started, "updated_utc": utc(), "max_guidance_children": 2,
            "live_guidance_children": len(live), "chain_states": states,
            "orchestrator_sha256": runtime_digest, "driver_sha256": driver_digest,
            "fixed_log_step_sha256": fixed.RUNTIME_SOURCE_SHA256,
            "helper_sha256": helper_digest, "dps": args.dps,
            "scope": "Finite guidance through dual-certified seeds; teammate proofs and concrete Lean remain separate"})

    try:
        while True:
            assert len(live) <= 2
            for state in states:
                label = state["label"]
                if state["stage"] == "ready":
                    data, source_digest, receipts = certified_data(Path(state["source"]))
                    m, n = data["shape"]
                    if m <= args.minimum_rows:
                        state["stage"] = "reached_minimum_configured_rows"
                        continue
                    assert sha(driver) == driver_digest and sha(helper) == helper_digest
                    row, peaks = choose_row(data, args.dps)
                    name = f"chain_{label}_{m}x{n}_drop_{row}"
                    trace = ROOT / ".work/orbits" / (name + ".jsonl")
                    assert not trace.exists()
                    destination = f"{m-1}x{n}/automatic_{label}_row_deletion_six_cycle"
                    register_case(args.case_config, name, destination)
                    log_path = args.runtime_dir / (name + ".log")
                    output = log_path.open("w")
                    keep = [i for i in range(m) if i != row]
                    command = [sys.executable, str(driver), state["source"], "--retain", ",".join(map(str, keep)),
                               "--dps", str(args.dps), "--max-attempts", str(args.max_attempts), "--output", str(trace)]
                    env = os.environ.copy()
                    env.update({"OMP_NUM_THREADS": "1", "OPENBLAS_NUM_THREADS": "1"})
                    process = subprocess.Popen(command, cwd=ROOT, stdout=output, stderr=subprocess.STDOUT, env=env)
                    live[label] = (process, output)
                    state.update({"stage": "guidance_running", "pid": process.pid, "case_name": name,
                                  "source_sha256": source_digest, "seed_receipts": receipts,
                                  "source_shape": [m, n], "target_shape": [m-1, n],
                                  "removed_row": row, "peak_posterior_guidance": peaks,
                                  "trace": str(trace), "destination": destination, "child_started_utc": utc()})
                    print(json.dumps({"event": "guidance_started", "label": label, "pid": process.pid,
                                      "source_shape": [m, n], "target_shape": [m-1, n], "removed_row": row,
                                      "source_sha256": source_digest}), flush=True)
                if state["stage"] == "guidance_running":
                    process, output = live[label]
                    result = process.poll()
                    if result is None:
                        continue
                    output.close()
                    del live[label]
                    state["child_exit_code"] = result
                    state["child_stopped_utc"] = utc()
                    if result != 0:
                        state["stage"] = "guidance_process_failed"
                        continue
                    try:
                        rows = [json.loads(line) for line in Path(state["trace"]).read_text().splitlines()]
                    except (FileNotFoundError, json.JSONDecodeError):
                        state["stage"] = "guidance_trace_incomplete"
                        continue
                    complete = rows and rows[-1].get("event") == "stop"
                    candidate = any(row.get("event") == "approximate_candidate" for row in rows)
                    state["stage"] = ("awaiting_dual_certificate" if result == 0 and complete and candidate
                                      else "finite_path_finished_without_certified_candidate")
                if state["stage"] == "awaiting_dual_certificate":
                    watch = read_ready(args.watch_status)
                    event = (watch or {}).get("events", {}).get(state["case_name"])
                    if event is None:
                        continue
                    if event["status"] in ("finished without candidate", "failed; manual review needed"):
                        state["stage"] = "endpoint_certification_not_passed"
                        state["verification_event"] = event
                        continue
                    if event["status"] != "both interval methods PASS":
                        continue
                    certificate = ROOT / "results" / state["destination"] / "interval_certificate.json"
                    data, digest, _ = certified_data(certificate)
                    assert digest == event["certificate_sha256"]
                    assert data["shape"] == state["target_shape"]
                    assert data["source_sha256"] == sha(Path(state["trace"]))
                    state["history"].append({"source_sha256": state["source_sha256"], "case": state["case_name"],
                                             "certificate": str(certificate), "certificate_sha256": digest,
                                             "shape": data["shape"], "certified_utc": event["stopped_utc"]})
                    state["source"] = str(certificate)
                    state["stage"] = "ready"
                    print(json.dumps({"event": "dual_certified_seed_ready", "label": label,
                                      "shape": data["shape"], "certificate_sha256": digest}), flush=True)
            save()
            if not live and not any(s["stage"] in ("ready", "awaiting_dual_certificate") for s in states):
                break
            time.sleep(2)
    except BaseException as error:
        for label, (process, output) in live.items():
            if process.poll() is None:
                process.terminate()
                try:
                    process.wait(timeout=10)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait()
            output.close()
            state = next(s for s in states if s["label"] == label)
            state["stage"] = ("interrupted_finite_guidance" if isinstance(error, KeyboardInterrupt)
                              else "orchestrator_error_finite_guidance_stopped")
            state["orchestrator_error"] = repr(error)
        live.clear()
        save()
        raise


if __name__ == "__main__":
    main()
