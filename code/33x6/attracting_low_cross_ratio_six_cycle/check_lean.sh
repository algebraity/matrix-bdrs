#!/usr/bin/env bash
# Check the Lean proof of the attracting 33x6 six-cycle of cross-ratio below 2^48.
# Run from anywhere; pass module paths to check only those.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/../../.." && pwd)"
case_dir="$root/lean/33x6/attracting_low_cross_ratio_six_cycle"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_CASE_BUILD:-$root/.work/lean/33x6/attracting_low_cross_ratio_six_cycle}"
mkdir -p "$build"
build="$(cd "$build" && pwd)"

# Linux ulimit uses KiB. This hard address-space limit is exactly 10 GB.
# Check one module at a time, with one Lean worker and an internal limit of 9000 MB.
ulimit -v 9765625
export LEAN_PATH="$build"
if [[ -n "${BDRS_GENERIC_BUILD:-}" ]]; then
  export LEAN_PATH="$LEAN_PATH:$BDRS_GENERIC_BUILD"
fi
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
"$lean" --version
echo "Address space limit: $(ulimit -v) KiB"
cd "$root"
generic=(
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
  lean/mxn/attracting_lifts/AttractingState.lean
  lean/mxn/attracting_lifts/AttractingRegularity.lean
  lean/mxn/attracting_lifts/AttractingPersistence.lean
  lean/mxn/attracting_lifts/AttractingLifts.lean
  lean/mxn/attracting_lifts/AttractingSpectral.lean
)
local_modules=(Data IntegerChecks DefectChecks Defect Probabilities Rounding SelectorCheck CenterBounds Root
  Physical Contrast Counterexample Lifts ReturnData ReturnBounds Return Stability Attracting Theorem)
if [[ -n "${BDRS_GENERIC_BUILD:-}" ]]; then
  generic=()
fi
for module in "${local_modules[@]}"; do
  generic+=("$case_dir/ThirtyThreeSix$module.lean")
done
if (( $# )); then
  generic=("$@")
fi
for source in "${generic[@]}"; do
  module="${source##*/}"
  echo "Checking $module"
  /usr/bin/time -f 'Elapsed %e s, peak RSS %M KiB' \
    "$lean" -j 1 -s 32768 -M 9000 -DElab.async=false -R "${source%/*}" -o "$build/${module%.lean}.olean" "$source"
done
