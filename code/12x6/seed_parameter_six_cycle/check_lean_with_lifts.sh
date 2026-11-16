#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/12x6/seed_parameter_six_cycle/check_lean.sh
# Rebuild exactly the additional local import chain of the frozen row lift.
sources=(
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/no_period_four/FourCycleOrder.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/row_ratio_reduction/TwoRowCycles.lean
  lean/2xn/no_period_four/TwoRowNoPeriodFour.lean
  lean/2xn/no_period_five/TwoRowReciprocal.lean
  lean/2xn/no_period_five/FiveCycleOrder.lean
  lean/2xn/no_period_five/TwoRowFiveOrder.lean
  lean/2xn/no_period_five/TwoRowNoPeriodFive.lean
  lean/mxn/row_direction_reduction/GroupedRows.lean
  lean/mxn/row_direction_reduction/GroupedRowsOriginal.lean
  lean/general/positive_row_splitting/PositiveRowSplit.lean
  lean/mx6/seed_parameter_six_cycle/CovariantRowLift.lean
  lean/12x6/seed_parameter_six_cycle/Lift12.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
