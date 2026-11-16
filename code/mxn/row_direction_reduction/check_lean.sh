#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/no_period_five/check_lean.sh
bash code/general/lean/check.sh -R lean/mx2/implicit_energy_extension \
  -o .work/lean/MatrixBridge.olean lean/mx2/implicit_energy_extension/MatrixBridge.lean
bash code/general/lean/check.sh -R lean/mxn/two_column_directions \
  -o .work/lean/RankOne.olean lean/mxn/two_column_directions/RankOne.lean
for module in GroupedRows GroupedRowsOriginal GroupedRowsNoPeriods; do
  bash code/general/lean/check.sh -R lean/mxn/row_direction_reduction \
    -o ".work/lean/$module.olean" "lean/mxn/row_direction_reduction/$module.lean"
done
