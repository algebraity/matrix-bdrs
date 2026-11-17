#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/2xn/balanced_logit_force_energy/LogisticBasics.lean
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
  lean/2xn/bernoulli_entropy_control/ElasticityMoments.lean
  lean/2xn/bernoulli_entropy_control/ActualElasticity.lean
  lean/2xn/balanced_logit_force_energy/PhysicalForce.lean
  lean/2xn/balanced_logit_force_energy/SoftplusPotential.lean
  lean/2xn/balanced_logit_force_energy/PhysicalEnvelope.lean
  lean/2xn/balanced_logit_force_energy/LogComparison.lean
  lean/2xn/balanced_logit_force_energy/ComparisonAlgebra.lean
  lean/2xn/balanced_logit_force_energy/FeasibleLogistic.lean
  lean/2xn/balanced_logit_force_energy/BudgetCalculus.lean
  lean/2xn/balanced_logit_force_energy/ComparisonBinding.lean
  lean/2xn/balanced_logit_force_energy/LocalVariations.lean
  lean/2xn/balanced_logit_force_energy/ObjectiveCalculus.lean
  lean/2xn/balanced_logit_force_energy/CompactDomain.lean
  lean/2xn/balanced_logit_force_energy/FeasibleNeighborhoods.lean
  lean/2xn/balanced_logit_force_energy/ExteriorImprovement.lean
  lean/2xn/balanced_logit_force_energy/CompactMinimum.lean
  lean/2xn/balanced_logit_force_energy/ScalarBudget.lean
  lean/2xn/balanced_logit_force_energy/PhysicalMixture.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/balanced_logit_force_energy/PhysicalEnergy.lean
  lean/2xn/balanced_logit_force_energy/CompactDescent.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/balanced_logit_force_energy/PhysicalConvergence.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/scalar_convergence_transfer/TwoRowConvergenceTransfer.lean
  lean/2xn/balanced_logit_force_energy/OriginalBalancedConvergence.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
