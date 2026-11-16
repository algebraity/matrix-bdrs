#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/output_log_convexity/check_lean.sh
for module in OutputLogEquality SwapSymmetry TranspositionFour; do
  bash code/general/lean/check.sh -R lean/general/transposition_four_cycle_exclusion \
    -o ".work/lean/$module.olean" "lean/general/transposition_four_cycle_exclusion/$module.lean"
done
