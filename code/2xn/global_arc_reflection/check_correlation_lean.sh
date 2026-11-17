#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/2xn/conditional_kappa_sign/HankelAlgebra.lean
  lean/2xn/conditional_kappa_sign/GramMoments.lean
  lean/2xn/global_arc_reflection/ArcModel.lean
  lean/2xn/conditional_kappa_sign/PowerMoments.lean
  lean/2xn/global_arc_reflection/ArcDifferentiation.lean
  lean/2xn/global_arc_reflection/ArcRealLine.lean
  lean/2xn/global_arc_reflection/ArcHilbertArc.lean
  lean/2xn/global_arc_reflection/ArcMeanInverse.lean
  lean/2xn/global_arc_reflection/ArcCovarianceTools.lean
  lean/2xn/global_arc_reflection/EndpointProbability.lean
  lean/2xn/global_arc_reflection/CorrelationAlgebra.lean
  lean/2xn/global_arc_reflection/CorrelationMoments.lean
  lean/2xn/global_arc_reflection/ActualCorrelation.lean
  lean/2xn/global_arc_reflection/EndpointCovarianceCalculus.lean
  lean/2xn/global_arc_reflection/CorrelationMonotonicity.lean
  lean/2xn/global_arc_reflection/ArcMatch.lean
  lean/2xn/global_arc_reflection/ArcEffectiveInput.lean
  lean/2xn/global_arc_reflection/ArcCoordinates.lean
  lean/2xn/global_arc_reflection/ArcSOSAlgebra.lean
  lean/2xn/global_arc_reflection/ArcSOSGap.lean
  lean/2xn/global_arc_reflection/ArcPhysicalCovariance.lean
  lean/2xn/global_arc_reflection/ArcReflection.lean
  lean/2xn/global_arc_reflection/CorrelationReflection.lean
  lean/2xn/global_arc_reflection/ArcRowResponse.lean
  lean/2x3/arc_minimum_convergence/HilbertDiagonal.lean
  lean/2x3/arc_minimum_convergence/ThreeMasses.lean
  lean/2x3/arc_minimum_convergence/ThreeSpeed.lean
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/general/dynamics/Cycle.lean
  lean/2xn/threshold_jump_energy/ForcedOutputEnergy.lean
  lean/2xn/threshold_jump_energy/PullbackOutputPotential.lean
  lean/2x3/arc_minimum_convergence/DampedPullback.lean
  lean/2x3/arc_minimum_convergence/FactorizedConvergence.lean
  lean/2x3/arc_minimum_convergence/ArcMinimumDiagonal.lean
  lean/2xn/global_arc_reflection/CorrelationDiagonal.lean
  lean/2xn/global_arc_reflection/MonotoneRangeInverse.lean
  lean/2xn/global_arc_reflection/PhysicalImplicitGeometry.lean
  lean/2xn/global_arc_reflection/ImplicitSpeedWork.lean
  lean/2xn/global_arc_reflection/ImplicitWorkOrder.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2x3/arc_minimum_convergence/PhysicalScalarChart.lean
  lean/2xn/global_arc_reflection/PhysicalCorrelationWork.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/scalar_convergence_transfer/TwoRowConvergenceTransfer.lean
  lean/2xn/global_arc_reflection/OriginalCorrelationWork.lean
  lean/2xn/global_arc_reflection/GeneralCorrelationWork.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
