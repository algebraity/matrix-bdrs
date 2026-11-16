#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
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
  lean/7x6/compact_state_six_cycle/CompactSevenData.lean
  lean/7x6/compact_state_six_cycle/CompactSevenIntegerChecks.lean
  lean/7x6/compact_state_six_cycle/CompactSevenProbabilities.lean
  lean/7x6/compact_state_six_cycle/CompactSevenRounding.lean
  lean/7x6/compact_state_six_cycle/CompactSevenSelectorCheck.lean
  lean/7x6/compact_state_six_cycle/CompactSevenCenterBounds.lean
  lean/7x6/compact_state_six_cycle/CompactSevenRoot.lean
  lean/7x6/compact_state_six_cycle/CompactSevenPhysical.lean
  lean/7x6/compact_state_six_cycle/CompactSevenCounterexample.lean
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/no_period_two/NoPeriodTwo.lean
  lean/general/no_period_three/NoPeriodThree.lean
  lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean
  lean/general/output_log_convexity/OutputLogConvexity.lean
  lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean
  lean/general/auxiliary_log_drift/AuxiliaryLogGain.lean
  lean/general/auxiliary_log_drift/OriginalAuxiliaryGain.lean
  lean/general/auxiliary_log_drift/CycleProduct.lean
  lean/general/auxiliary_log_drift/PeriodicCycleProduct.lean
  lean/general/auxiliary_log_drift/OriginalCycleScalars.lean
  lean/general/auxiliary_log_drift/EntropyCoordinate.lean
  lean/7x6/phase_advance_structure/PosteriorBounds7.lean
  lean/7x6/phase_advance_structure/AuxiliaryGain7.lean
  lean/7x6/phase_advance_structure/OriginalGain7.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
