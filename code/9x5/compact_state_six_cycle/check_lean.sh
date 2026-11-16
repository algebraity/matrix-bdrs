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
  lean/9x5/compact_state_six_cycle/CompactNineFiveData.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveIntegerChecks.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveProbabilities.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveRounding.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveSelectorCheck.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveCenterBounds.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveRoot.lean
  lean/9x5/compact_state_six_cycle/CompactNineFivePhysical.lean
  lean/9x5/compact_state_six_cycle/CompactNineFiveCounterexample.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
