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
  lean/10x6/compact_state_six_cycle/CompactTenData.lean
  lean/10x6/compact_state_six_cycle/CompactTenIntegerChecks.lean
  lean/10x6/compact_state_six_cycle/CompactTenProbabilities.lean
  lean/general/periodic_state_multiple_shooting/PosteriorIntervalBounds.lean
  lean/10x6/compact_state_six_cycle/CompactTenRounding.lean
  lean/general/periodic_state_multiple_shooting/ShootingIntegerCenter.lean
  lean/10x6/compact_state_six_cycle/CompactTenSelectorCheck.lean
  lean/general/periodic_state_multiple_shooting/ShootingCenterApprox.lean
  lean/10x6/compact_state_six_cycle/CompactTenCenterBounds.lean
  lean/10x6/compact_state_six_cycle/CompactTenRoot.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/projective_cycle_realization/ProjectiveLift.lean
  lean/general/projective_cycle_realization/PositiveStateOrbit.lean
  lean/10x6/compact_state_six_cycle/CompactTenPhysical.lean
  lean/general/projective_cycle_realization/ProjectivePeriod.lean
  lean/general/projective_cycle_realization/PositiveStateRealization.lean
  lean/10x6/compact_state_six_cycle/CompactTenCounterexample.lean
  lean/10x6/compact_state_six_cycle/CompactTenStructure.lean
  lean/10x6/compact_state_six_cycle/CompactTenStrongCounterexample.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
