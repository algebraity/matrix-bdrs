#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$root"
results=results/5x4/attracting_ten_cycle
certificate="$results/interval_certificate.json"
output="${1:-.work/5x4/attracting_ten_cycle}"
mkdir -p "$output"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 code/general/periodic_state_interval/check.py \
  "$certificate" --dps 200 --output "$output/CHECK_DIRECT.json"
python3 code/general/periodic_state_interval/check_posterior.py \
  "$certificate" --dps 200 --output "$output/CHECK_POSTERIOR.json"
python3 code/5x4/attracting_six_cycle/stability.py \
  "$certificate" 200 eig > "$output/STABILITY.json"
python3 code/5x4/continuation_six_cycle/literal_replay.py \
  "$certificate" 140 > "$output/LITERAL_REPLAY.json"
python3 - "$output" <<'PY'
from decimal import Decimal
import json
from pathlib import Path
import sys

result = Path(sys.argv[1])
for name in ("CHECK_DIRECT.json", "CHECK_POSTERIOR.json"):
    check = json.loads((result / name).read_text())
    assert check["status"] == "PASS" and check["phase_pairs_separated"] == 45
stability = json.loads((result / "STABILITY.json").read_text())
assert stability["status"] == "ATTRACTING: PASS"
assert Decimal(stability["certified_spectral_radius_upper"]) < Decimal("0.971")
print("45 phase pairs separated. Return spectral radius below 0.971.")
PY
