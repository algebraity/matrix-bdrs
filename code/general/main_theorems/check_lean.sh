#!/usr/bin/env bash
# Full Lean check of the paper's Theorems A and B (lean/general/main_theorems), from an empty
# build directory.
#
# Everything is compiled into one directory, $BDRS_MAIN_BUILD/build (default
# .work/lean/main_theorems/build):
# 1. code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh: the generic modules, the 4x3
#    chain, the attracting lifts (including AttractingSpectral), 4x3 Theorem A, the 3x4
#    development (chunk checks at most 4 at a time under a 40 GB watchdog) and A34Lift.
# 2. code/general/cross_ratio_43_convergence/check_lean.sh: the cross-ratio-43 theorem, including
#    its 66 certificate modules (at most CR43_WORKERS processes, default 9, under a 20 GB
#    watchdog; about 26 CPU-hours).
# 3. The m x 2 and 2 x n developments: the import closures of MatrixBridge and
#    OriginalTwoRowConvergence, one Lean process at a time, skipping modules that stages 1-2
#    already compiled from the same sources.
# 4. TheoremA.lean and TheoremB.lean. Fails on any error, any `sorry`, and any axiom other than
#    propext, Classical.choice and Quot.sound.
# The stages run one after another, so the peak memory is that of stage 1 (about 33 GB).
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
top="${BDRS_MAIN_BUILD:-$root/.work/lean/main_theorems}"
mkdir -p "$top/build"
top="$(cd "$top" && pwd)"
build="$top/build"
cd "$root"

echo "== 1. 4x3, attracting lifts, 3x4 =="
BDRS_A34_LIFT_BUILD="$build" bash "$root/code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh"

echo "== 2. cross-ratio 43 =="
BDRS_CR43_BUILD="$top" bash "$root/code/general/cross_ratio_43_convergence/check_lean.sh" \
  "${CR43_WORKERS:-9}"

export LEAN_PATH="$build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
compile() {
  local source="$1" module
  module="$(basename "$source" .lean)"
  local out
  out="$( (ulimit -v 20971520; /usr/bin/time -f "$module: %e s, peak RSS %M KiB" "$lean" -j 1 \
    -M 12000 -DElab.async=false -o "$build/$module.olean" "$source") 2>&1)" || { echo "$out"; exit 1; }
  if grep -q ": error" <<< "$out"; then echo "$out"; exit 1; fi
  if grep -q "declaration uses .sorry" <<< "$out"; then echo "$out"; exit 1; fi
  # Lean wraps long axiom lists over several lines; join them before comparing.
  local axioms
  axioms="$(tr '\n' ' ' <<< "$out" | grep -o "'[^']*' depends on axioms: \[[^]]*\]" | tr -s ' ' || true)"
  grep -E "s, peak RSS" <<< "$out" || true
  if [ -n "$axioms" ]; then echo "$axioms"; fi
  if grep -v "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<< "$axioms" | grep -q .; then
    echo "unexpected axioms in $module"; exit 1
  fi
}

echo "== 3. m x 2 and 2 x n =="
closure=(
  lean/2x2/implicit_energy/ImplicitEnergy.lean
  lean/2x2/implicit_energy/ScalarBridge.lean
  lean/mx2/implicit_energy_extension/TwoColumn.lean
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/mx2/implicit_energy_extension/MatrixBridge.lean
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
  lean/2xn/global_arc_reflection/ChordTP2Algebra.lean
  lean/2xn/global_arc_reflection/ChordTP2Moments.lean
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
  lean/2xn/threshold_jump_energy/ForcedOutputEnergy.lean
  lean/2xn/threshold_jump_energy/PullbackOutputPotential.lean
  lean/2x3/arc_minimum_convergence/DampedPullback.lean
  lean/2x3/arc_minimum_convergence/FactorizedConvergence.lean
  lean/2x3/arc_minimum_convergence/ArcMinimumDiagonal.lean
  lean/2xn/global_arc_reflection/CorrelationDiagonal.lean
  lean/2xn/global_arc_reflection/ChordCurve.lean
  lean/2xn/global_arc_reflection/ChordFiniteCalculus.lean
  lean/2xn/global_arc_reflection/ChordKernelWork.lean
  lean/2xn/global_arc_reflection/MonotoneRangeInverse.lean
  lean/2xn/global_arc_reflection/PhysicalImplicitGeometry.lean
  lean/2xn/global_arc_reflection/ChordPotential.lean
  lean/2xn/global_arc_reflection/ChordTurnPayments.lean
  lean/2xn/global_arc_reflection/ImplicitSpeedWork.lean
  lean/2xn/global_arc_reflection/ImplicitWorkOrder.lean
  lean/2xn/global_arc_reflection/ChordSpeedDescent.lean
  lean/2xn/row_ratio_reduction/RowRatio.lean
  lean/2x3/arc_minimum_convergence/PhysicalScalarChart.lean
  lean/2xn/global_arc_reflection/PhysicalCorrelationWork.lean
  lean/2xn/global_arc_reflection/ChordGlobalDescent.lean
  lean/2xn/balanced_logit_force_energy/CompactDescent.lean
  lean/2xn/global_arc_reflection/ChordContinuity.lean
  lean/2xn/one_sided_orbit_convergence/OneSidedOrder.lean
  lean/2xn/row_ratio_reduction/ColumnEquations.lean
  lean/2xn/no_period_four/TwoRowProperties.lean
  lean/2xn/no_period_four/TwoRowDiagonal.lean
  lean/2xn/one_sided_orbit_convergence/PhysicalOneSided.lean
  lean/2xn/row_ratio_reduction/TwoRowOriginal.lean
  lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean
  lean/2xn/scalar_convergence_transfer/TwoRowConvergenceTransfer.lean
  lean/2xn/global_arc_reflection/OriginalCorrelationWork.lean
  lean/2xn/global_arc_reflection/ChordPhysicalAbsorber.lean
  lean/2xn/global_arc_reflection/GeneralCorrelationWork.lean
  lean/2xn/bernoulli_momentum/BernoulliMoments.lean
  lean/2xn/bernoulli_momentum/BernoulliDegenerate.lean
  lean/2xn/global_arc_reflection/ChordScalarConvergence.lean
  lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean
)
for source in "${closure[@]}"; do
  module="$(basename "$source" .lean)"
  if [ -f "$build/$module.olean" ]; then continue; fi
  compile "$source"
done

echo "== 4. Theorems A and B =="
compile lean/general/main_theorems/TheoremA.lean
compile lean/general/main_theorems/TheoremB.lean
echo "OK"
