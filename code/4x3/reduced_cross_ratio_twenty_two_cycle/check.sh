#!/usr/bin/env bash
# Replay the 4x3 period-twenty-two certificate independently of Lean, in Python with mpmath.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$root"
results=results/4x3/reduced_cross_ratio_twenty_two_cycle
certificate="$results/stronger_attraction/certificate.json"
output="${1:-.work/4x3/reduced_cross_ratio_twenty_two_cycle}"
mkdir -p "$output"
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 code/general/periodic_state_interval/check.py \
  "$certificate" --dps 200 --output "$output/direct.json"
python3 code/general/periodic_state_interval/check_posterior.py \
  "$certificate" --dps 200 --output "$output/posterior.json"
python3 "$results/verify.py" "$certificate" > "$output/verified.json"
python3 - "$output" <<'PY'
from fractions import Fraction
import json
from pathlib import Path
import sys

result = Path(sys.argv[1])
for name in ("direct.json", "posterior.json", "verified.json"):
    check = json.loads((result / name).read_text())
    assert check["status"] == "PASS" and check["phase_pairs_separated"] == 231
verified = json.loads((result / "verified.json").read_text())
assert verified["least_period"] == 22
assert Fraction(verified["return_spectral_radius_upper"]) < Fraction(891, 1000)
ratio = Fraction(verified["exact_max_cross_ratio"])
assert 2**157 < ratio < 2**158
print("231 phase pairs separated. Return spectral radius below 0.891. "
      "Largest cross-ratio between 2^157 and 2^158.")
PY
