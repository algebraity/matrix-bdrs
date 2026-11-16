#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/mxn/row_direction_reduction/check_lean.sh
bash code/24x6/rotating_six_cycle/check_lean.sh
bash code/general/lean/check.sh -R lean/general/positive_row_splitting \
  -o .work/lean/PositiveRowSplit.olean lean/general/positive_row_splitting/PositiveRowSplit.lean
for module in Base24Phases Lift24 ConcreteLiftRows; do
  bash code/general/lean/check.sh -R lean/mx6/row_splitting_lift \
    -o ".work/lean/$module.olean" "lean/mx6/row_splitting_lift/$module.lean"
done
