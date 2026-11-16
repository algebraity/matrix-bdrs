#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/row_ratio_reduction/check_lean.sh
bash code/general/lean/check.sh -R lean/2xn/coefficient_cycle_exclusions \
  -o .work/lean/PeriodSixSeparator.olean lean/2xn/coefficient_cycle_exclusions/PeriodSixSeparator.lean
