#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
for module in Cycle Dynamics; do
  bash code/general/lean/check.sh -R lean/general/dynamics \
    -o ".work/lean/$module.olean" "lean/general/dynamics/$module.lean"
done
bash code/general/lean/check.sh -R lean/general/projective_reduction \
  -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
bash code/general/lean/check.sh -R lean/general/no_period_two \
  -o .work/lean/NoPeriodTwo.olean lean/general/no_period_two/NoPeriodTwo.lean
bash code/general/lean/check.sh -R lean/general/no_period_three \
  -o .work/lean/NoPeriodThree.olean lean/general/no_period_three/NoPeriodThree.lean
for module in MixedInvolution PermutationProfile FiniteOrbit ColumnNecessity; do
  bash code/general/lean/check.sh -R lean/general/six_cycle_column_necessity \
    -o ".work/lean/$module.olean" "lean/general/six_cycle_column_necessity/$module.lean"
done
bash code/general/lean/check.sh -R lean/5columns/order_six_permutation_exclusion \
  -o .work/lean/FiveColumnAction.olean lean/5columns/order_six_permutation_exclusion/FiveColumnAction.lean
