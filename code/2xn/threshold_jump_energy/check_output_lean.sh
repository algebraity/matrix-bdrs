#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/2xn/transposition_comparison/RowTransposeComparison.lean
  lean/mxn/differential_sinkhorn_comparison/BoundedMoments.lean
  lean/2xn/transposition_comparison/InputGapBounds.lean
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/2xn/transposition_comparison/InputHilbertGap.lean
  lean/2xn/transposition_comparison/InputLogCosh.lean
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2xn/threshold_jump_energy/OutputScalarGap.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/threshold_jump_energy/OriginalOutputGap.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
