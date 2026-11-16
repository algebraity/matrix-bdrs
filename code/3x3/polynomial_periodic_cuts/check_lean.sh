#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/hybrid_overlap_convergence/SharpStochastic.lean
  lean/general/dynamics/Cycle.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/column_overlap_convergence/DoubleOverlap.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/general/hybrid_overlap_convergence/SharpFactors.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/marginal_overlap_convergence/GlobalConvergence.lean
  lean/general/column_overlap_convergence/InputBoxes.lean
  lean/general/column_overlap_convergence/ColumnWeights.lean
  lean/general/column_overlap_convergence/CombinedLogPath.lean
  lean/general/hybrid_overlap_convergence/HybridJacobian.lean
  lean/general/hybrid_overlap_convergence/HybridLogPath.lean
  lean/general/column_overlap_convergence/LocalizedOscillation.lean
  lean/general/hybrid_overlap_convergence/HybridConvergence.lean
  lean/general/projective_cycle_realization/ProjectiveLift.lean
  lean/general/projective_cycle_realization/ProjectivePeriod.lean
  lean/3x3/polynomial_periodic_cuts/HybridProfiles.lean
  lean/3x3/polynomial_periodic_cuts/HybridPolynomialCuts.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
