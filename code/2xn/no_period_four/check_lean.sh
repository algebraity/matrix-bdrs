#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/row_ratio_reduction/check_lean.sh
for module in ImplicitEnergy ScalarBridge; do
  bash code/general/lean/check.sh -R lean/2x2/implicit_energy \
    -o ".work/lean/$module.olean" "lean/2x2/implicit_energy/$module.lean"
done
bash code/general/lean/check.sh -R lean/mx2/implicit_energy_extension \
  -o .work/lean/TwoColumn.olean lean/mx2/implicit_energy_extension/TwoColumn.lean
for module in TwoRowProperties TwoRowDiagonal FourCycleOrder TwoRowNoPeriodFour; do
  bash code/general/lean/check.sh -R lean/2xn/no_period_four \
    -o ".work/lean/$module.olean" "lean/2xn/no_period_four/$module.lean"
done
