#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/mx6/rational_seed_parameter_certificate/QuotientBounds.lean
  lean/mx6/rational_seed_parameter_certificate/AffinePosterior.lean
  lean/general/periodic_state_multiple_shooting/ShootingModel.lean
  lean/general/periodic_state_multiple_shooting/ShootingScalarBounds.lean
  lean/general/periodic_state_multiple_shooting/ShootingVariation.lean
  lean/mx6/rational_seed_parameter_certificate/ModelBounds.lean
  lean/mx6/rational_seed_parameter_certificate/ModelDerivative.lean
  lean/general/periodic_state_multiple_shooting/ShootingDerivative.lean
  lean/mx6/rational_seed_parameter_certificate/ClosedBallRoot.lean
  lean/general/finite_newton/FiniteNewtonBounds.lean
  lean/general/finite_newton/FiniteNewtonRoot.lean
  lean/general/periodic_state_multiple_shooting/ShootingRoot.lean
  lean/general/dynamics/Cycle.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveData.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveIntegerChecks.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveProbabilities.lean
  lean/general/periodic_state_multiple_shooting/PosteriorIntervalBounds.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveRounding.lean
  lean/general/periodic_state_multiple_shooting/ShootingIntegerCenter.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveSelectorCheck.lean
  lean/general/periodic_state_multiple_shooting/ShootingCenterApprox.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveCenterBounds.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveRoot.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/projective_cycle_realization/ProjectiveLift.lean
  lean/general/projective_cycle_realization/PositiveStateOrbit.lean
  lean/10x5/compact_state_six_cycle/CompactTenFivePhysical.lean
  lean/general/projective_cycle_realization/ProjectivePeriod.lean
  lean/general/projective_cycle_realization/PositiveStateRealization.lean
  lean/10x5/compact_state_six_cycle/CompactTenFiveCounterexample.lean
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
  lean/10x5/compact_state_six_cycle/CompactTenFiveRowLifts.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done

bash code/general/lean/check.sh -R lean/mxn/positive_column_splitting -o .work/lean/PositiveColumnSplit.olean lean/mxn/positive_column_splitting/PositiveColumnSplit.lean
bash code/general/lean/check.sh -R lean/mxn/positive_column_splitting -o .work/lean/ColumnFailureLift.olean lean/mxn/positive_column_splitting/ColumnFailureLift.lean
bash code/general/lean/check.sh -R lean/10x5/compact_state_six_cycle -o .work/lean/CompactTenFiveAmbientLifts.olean lean/10x5/compact_state_six_cycle/CompactTenFiveAmbientLifts.lean
