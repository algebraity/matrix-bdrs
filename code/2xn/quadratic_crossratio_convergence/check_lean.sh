#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/hybrid_overlap_convergence/SharpStochastic.lean
  lean/2xn/quadratic_crossratio_convergence/LogisticTilt.lean
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/reciprocal_symmetric_no_six/CurrentMonotonicity.lean
  lean/2xn/quadratic_crossratio_convergence/PhysicalWeights.lean
  lean/2xn/quadratic_crossratio_convergence/PhysicalRectangle.lean
  lean/2xn/quadratic_crossratio_convergence/QuadraticRectangle.lean
  lean/2xn/quadratic_crossratio_convergence/PairContraction.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/quadratic_crossratio_convergence/ScalarQuadraticConvergence.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/quadratic_crossratio_convergence/OriginalQuadraticConvergence.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
