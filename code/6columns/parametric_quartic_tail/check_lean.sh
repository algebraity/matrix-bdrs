#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/5columns/partial_rotation_polynomial_separator/PartialRotation5.lean
  lean/5columns/cyclic_quartic_center_reduction/OrbitResponse5.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/no_period_two/NoPeriodTwo.lean
  lean/general/no_period_three/NoPeriodThree.lean
  lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean
  lean/general/gradient_order/GradientOrder.lean
  lean/5columns/cyclic_quartic_center_reduction/C4RowMixture.lean
  lean/5columns/parametric_quartic_tail/ParametricGeometry5.lean
  lean/5columns/cyclic_quartic_center_reduction/FourTermAMGM.lean
  lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean
  lean/5columns/cyclic_quartic_center_reduction/QuarticCoefficientFormula.lean
  lean/5columns/parametric_quartic_tail/CompactData5.lean
  lean/5columns/parametric_quartic_tail/CompactRaw5.lean
  lean/5columns/parametric_quartic_tail/CompactPolynomialCases5.lean
  lean/5columns/parametric_quartic_tail/CompactTranslationCases5.lean
  lean/5columns/parametric_quartic_tail/CompactCollect5.lean
  lean/5columns/parametric_quartic_tail/CompactSigns5.lean
  lean/5columns/cyclic_quartic_center_reduction/CyclicSeparator.lean
  lean/5columns/parametric_quartic_tail/MarginalStrip5.lean
  lean/5columns/parametric_quartic_tail/CompactExclusion5.lean
  lean/general/orbit_coordinate_merging/FixedPairMerge.lean
  lean/6columns/parametric_quartic_tail/FixedTail6.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
