#!/usr/bin/env python3
"""Append a UTC event to the coordinator's universal research ledger."""
import datetime as dt
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
LEDGER = ROOT / "results/general/provenance/RESEARCH_LOG.md"

if len(sys.argv) != 2 or not sys.argv[1].strip():
    raise SystemExit('usage: record.py "event and evidence"')
stamp = dt.datetime.now(dt.timezone.utc).isoformat(timespec="microseconds")
message = " ".join(sys.argv[1].splitlines()).strip()
with LEDGER.open("a") as stream:
    stream.write(f"\n* {stamp}: {message}\n")
print(f"{stamp}: {message}")
