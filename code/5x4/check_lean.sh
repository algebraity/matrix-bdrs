#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$project_root"

# Lean uses one thread, and modules are checked one at a time.
ulimit -Sv 19000000
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/projective_cycle_realization/ProjectiveLift.lean
  lean/general/projective_cycle_realization/ProjectivePeriod.lean
  lean/general/projective_cycle_realization/PositiveStateOrbit.lean
  lean/general/projective_cycle_realization/PositiveStateRealization.lean
  lean/mx6/rational_seed_parameter_certificate/ClosedBallRoot.lean
  lean/mx6/rational_seed_parameter_certificate/QuotientBounds.lean
  lean/mx6/rational_seed_parameter_certificate/AffinePosterior.lean
  lean/mx6/rational_seed_parameter_certificate/ModelBounds.lean
  lean/mx6/rational_seed_parameter_certificate/ModelDerivative.lean
  lean/general/finite_newton/FiniteNewtonBounds.lean
  lean/general/finite_newton/FiniteNewtonRoot.lean
  lean/general/periodic_state_multiple_shooting/ShootingScalarBounds.lean
  lean/general/periodic_state_multiple_shooting/ShootingModel.lean
  lean/general/periodic_state_multiple_shooting/ShootingVariation.lean
  lean/general/periodic_state_multiple_shooting/ShootingDerivative.lean
  lean/general/periodic_state_multiple_shooting/ShootingRoot.lean
  lean/general/periodic_state_multiple_shooting/PosteriorIntervalBounds.lean
  lean/general/periodic_state_multiple_shooting/ShootingCenterApprox.lean
  lean/general/periodic_state_multiple_shooting/ShootingIntegerCenter.lean
  lean/mxn/positive_column_splitting/PositiveColumnSplit.lean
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
  lean/mxn/positive_column_splitting/ColumnFailureLift.lean
  lean/mxn/counterexample_lifts/CounterexampleLifts.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourData.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourIntegerChecks.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourProbabilities.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourRounding.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourSelectorCheck.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourCenterBounds.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourRoot.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourPhysical.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourCounterexample.lean
  lean/5x4/continuation_six_cycle/ContinuationFiveFourLifts.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourData.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourIntegerChecks.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourProbabilities.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourRounding.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourSelectorCheck.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourCenterBounds.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourRoot.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourPhysical.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourCounterexample.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourReturnData.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourReturnBounds.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourReturn.lean
  lean/5x4/attracting_six_cycle/AttractingFiveFourStability.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourData.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourIntegerChecks.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourProbabilities.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourRounding.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourSelectorCheck.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourCenterBounds.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourRoot.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourPhysical.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourContrast.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourCounterexample.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourLifts.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourReturnData.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourReturnBounds.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourReturn.lean
  lean/5x4/attracting_ten_cycle/RefinedFiveFourStability.lean
)
if (( $# )); then
  sources=("$@")
fi
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -s 65536 -M 10000 -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
