#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/row_ratio_reduction/TwoRowCycles.lean
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/no_period_four/FourCycleOrder.lean
  lean/2xn/no_period_four/TwoRowNoPeriodFour.lean
  lean/2xn/no_period_five/TwoRowReciprocal.lean
  lean/2xn/reciprocal_symmetric_no_six/CurrentMonotonicity.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/no_period_six/DualSixTemporalOrder.lean
  lean/2xn/no_period_six/AffineSixPieces.lean
  lean/2xn/no_period_six/QuarticSixSeparator.lean
  lean/2xn/no_period_six/OrderedSix.lean
  lean/2xn/no_period_six/PhysicalSixData.lean
  lean/2xn/no_period_six/NoSixScalar.lean
  lean/2xn/no_period_six/ProjectiveNoSix.lean
  lean/2xn/no_period_six/OriginalSixCurve.lean
  lean/2xn/no_period_six/OriginalNoSix.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
