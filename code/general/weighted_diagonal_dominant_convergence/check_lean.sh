#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedParameters.lean
  lean/2xn/conditional_kappa_sign/HankelAlgebra.lean
  lean/2xn/conditional_kappa_sign/GramMoments.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedFiniteSums.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedResponse.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedFiniteTrace.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedHistory.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedSqrtResponse.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedFiniteLoss.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedContinuity.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedCompact.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedStorageLower.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedTrace.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedConvergence.lean
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/general/marginal_overlap_convergence/GlobalConvergence.lean
  lean/general/rank_two_neighborhood_convergence/AnchoredLogDynamics.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedAllPairs.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedOriginal.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedGauge.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedRank.lean
  lean/general/weighted_diagonal_dominant_convergence/WeightedSymmetricClients.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
