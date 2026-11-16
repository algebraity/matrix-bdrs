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
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/bernoulli_momentum/BernoulliMoments.lean
  lean/2xn/bernoulli_momentum/BernoulliMixture.lean
  lean/2xn/bernoulli_momentum/BernoulliDegenerate.lean
  lean/2xn/bernoulli_momentum/BernoulliLogMomentum.lean
  lean/2xn/bernoulli_momentum/BernoulliResponse.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/scalar_convergence_transfer/TwoRowConvergenceTransfer.lean
  lean/2xn/bernoulli_momentum/OriginalBernoulli.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
