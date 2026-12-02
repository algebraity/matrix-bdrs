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
  lean/3x3/diagonal_trace_convergence/TraceParameters.lean
  lean/3x3/diagonal_trace_convergence/TraceCentered.lean
  lean/2xn/conditional_kappa_sign/HankelAlgebra.lean
  lean/2xn/conditional_kappa_sign/GramMoments.lean
  lean/2xn/global_arc_reflection/ArcModel.lean
  lean/2xn/global_arc_reflection/ArcCovarianceTools.lean
  lean/3x3/diagonal_trace_convergence/TraceCovariance.lean
  lean/3x3/diagonal_trace_convergence/TracePotential.lean
  lean/3x3/diagonal_trace_convergence/TraceCovariancePerturbation.lean
  lean/3x3/diagonal_trace_convergence/TraceGraph.lean
  lean/3x3/diagonal_trace_convergence/TraceTruncation.lean
  lean/3x3/diagonal_trace_convergence/TraceSupportVariance.lean
  lean/3x3/diagonal_trace_convergence/TraceCurvature.lean
  lean/3x3/diagonal_trace_convergence/TraceHessianNorm.lean
  lean/3x3/diagonal_trace_convergence/TraceCovarianceOperator.lean
  lean/3x3/diagonal_trace_convergence/TraceSoftmax.lean
  lean/3x3/diagonal_trace_convergence/TraceProjectiveMap.lean
  lean/3x3/diagonal_trace_convergence/TraceEntropyFloor.lean
  lean/3x3/diagonal_trace_convergence/TraceAbsorber.lean
  lean/3x3/diagonal_trace_convergence/TraceOffAlgebra.lean
  lean/3x3/diagonal_trace_convergence/TracePhysicalPrior.lean
  lean/3x3/diagonal_trace_convergence/TraceGamma.lean
  lean/3x3/diagonal_trace_convergence/TraceHistory.lean
  lean/3x3/diagonal_trace_convergence/TraceFiniteKinematics.lean
  lean/3x3/diagonal_trace_convergence/TraceSoftmaxTaylor.lean
  lean/3x3/diagonal_trace_convergence/TraceInverseStorage.lean
  lean/3x3/diagonal_trace_convergence/TraceSmoothBounds.lean
  lean/3x3/diagonal_trace_convergence/TraceActualEnergy.lean
  lean/3x3/diagonal_trace_convergence/TraceRowRatios.lean
  lean/3x3/diagonal_trace_convergence/TraceFlow.lean
  lean/3x3/diagonal_trace_convergence/TraceForcePotential.lean
  lean/3x3/diagonal_trace_convergence/TraceDetection.lean
  lean/3x3/diagonal_trace_convergence/TraceFiniteEntry.lean
  lean/3x3/diagonal_trace_convergence/TraceTerminal.lean
  lean/3x3/diagonal_trace_convergence/TraceStationaryUnique.lean
  lean/2xn/balanced_logit_force_energy/CompactDescent.lean
  lean/3x3/diagonal_trace_convergence/TraceCompactTwoStep.lean
  lean/3x3/diagonal_trace_convergence/TraceTerminalConvergence.lean
  lean/3x3/diagonal_trace_convergence/TraceHistoryConvergence.lean
  lean/3x3/diagonal_trace_convergence/TraceOriginalConvergence.lean
  lean/3x3/diagonal_trace_convergence/TraceOriginalGamma.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
