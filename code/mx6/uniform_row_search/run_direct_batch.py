#!/usr/bin/env python3
"""Sequential high-precision direct uniform-row probes at one requested size.

One process, no worker children. Stop when an approximate endpoint appears
so root can independently certify it. Finite failures prove no exclusion.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/"code/general"))
from rotating_search import utc
from six_column_uniform_row_search import main as probe, RUNTIME_SOURCE_SHA256

LAUNCHER_RUNTIME_SHA256 = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--rows", type=int, choices=[18, 30, 42, 44, 48], required=True)
    ap.add_argument("--trials", type=int, default=200)
    ap.add_argument("--dps", type=int, default=120)
    ap.add_argument("--seed", type=int, default=3001)
    ap.add_argument("--label", default="")
    ap.add_argument("--free-q-count", type=int, choices=(3, 4), default=3)
    args = ap.parse_args()
    source = (ROOT/"results/24x6/rotating_six_cycle/witness.json" if args.rows == 18 else
              ROOT/f"results/{args.rows}x6/seed_parameter_six_cycle/interval_certificate.json")
    assert not args.label or re.fullmatch(r"[A-Za-z0-9_-]{1,32}", args.label)
    suffix = "-"+args.label if args.label else ""
    prefix = f"direct-uniform-{args.rows}x6{suffix}"
    batch_path = ROOT/f".work/orbits/{prefix}-batch.jsonl"
    batch_path.parent.mkdir(parents=True, exist_ok=True)
    with batch_path.open("w") as batch:
        def emit(record):
            batch.write(json.dumps(record)+"\n")
            batch.flush()
            print(json.dumps(record), flush=True)
        emit({"event": "batch_start", "time_utc": utc(), "rows": args.rows,
              "trials": args.trials, "dps": args.dps, "rng_seed_base": args.seed,
              "probe_runtime_sha256": RUNTIME_SOURCE_SHA256,
              "launcher_runtime_sha256": LAUNCHER_RUNTIME_SHA256,
              "free_q_count": args.free_q_count,
              "source": str(source.relative_to(ROOT)),
              "scope": "High-precision guidance; no certified endpoint or exclusion"})
        for trial in range(args.trials):
            output = ROOT/f".work/orbits/{prefix}-{trial}.jsonl"
            maximum = (3, 6, 15, 30)[trial%4]
            jitter = 0 if trial < 4 else (8, 12, 16)[trial%3]
            sys.argv = ["six_column_uniform_row_search.py", str(source),
                        "--rows", str(args.rows), "--path", "direct",
                        "--q-jacobian", "analytic", "--dps", str(args.dps),
                        "--free-q-count", str(args.free_q_count),
                        "--fixed-q5-exponent", str((1, 2, 4, 8)[trial%4]),
                        "--rng-seed", str(args.seed+trial),
                        "--q-max-exponent", str(maximum), "--q-jitter-exponents", "12",
                        "--seed-jitter-exponents", str(jitter), "--max-attempts", "1",
                        "--output", str(output)]
            probe()
            records = [json.loads(line) for line in output.read_text().splitlines()]
            candidate = any(record.get("event") == "approximate_candidate" for record in records)
            emit({"event": "trial_stop", "time_utc": utc(), "trial": trial,
                  "q_base_max_exponent": maximum, "seed_jitter_exponents": jitter,
                  "approximate_endpoint": candidate, "trace": str(output.relative_to(ROOT))})
            if candidate:
                emit({"event": "candidate_for_certification", "time_utc": utc(),
                      "trial": trial, "trace": str(output.relative_to(ROOT)),
                      "verification": "Approximate only; interval and valid-start checks required"})
                break
        emit({"event": "batch_stop", "time_utc": utc(),
              "scope": "Finite high-precision search only; no exclusion inferred"})


if __name__ == "__main__":
    main()
