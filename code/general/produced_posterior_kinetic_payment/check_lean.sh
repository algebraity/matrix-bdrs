#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/dynamics/Cycle.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/produced_posterior_kinetic_payment/ProducedPosteriorBasic.lean
  lean/general/produced_posterior_kinetic_payment/ProducedPosteriorWindow.lean
  lean/general/produced_posterior_kinetic_payment/ProducedHarmonic.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/no_period_two/NoPeriodTwo.lean
  lean/general/no_period_three/NoPeriodThree.lean
  lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean
  lean/general/output_log_convexity/OutputLogConvexity.lean
  lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean
  lean/general/auxiliary_log_drift/AuxiliaryLogGain.lean
  lean/general/produced_posterior_kinetic_payment/ProducedKineticEntropy.lean
  lean/general/produced_posterior_kinetic_payment/ProducedHistoryPayment.lean
  lean/general/auxiliary_log_drift/OriginalAuxiliaryGain.lean
  lean/general/produced_posterior_kinetic_payment/ProducedOriginalPayment.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/general/produced_posterior_kinetic_payment/ProducedKineticBounds.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
