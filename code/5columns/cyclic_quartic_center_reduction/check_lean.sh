#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
driver=code/general/lean/check.sh
compile_module() {
  local source="$1" module
  module="$(basename -- "$source" .lean)"
  bash "$driver" -R "$(dirname -- "$source")" -o ".work/lean/$module.olean" "$source"
}
for source in \
  lean/general/dynamics/Cycle.lean \
  lean/general/dynamics/Dynamics.lean \
  lean/general/projective_reduction/ProjectiveReduction.lean \
  lean/general/no_period_two/NoPeriodTwo.lean \
  lean/general/no_period_three/NoPeriodThree.lean \
  lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean \
  lean/general/gradient_order/GradientOrder.lean \
  lean/5columns/partial_rotation_polynomial_separator/PartialRotation5.lean \
  lean/5columns/cyclic_quartic_center_reduction/FourTermAMGM.lean \
  lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean \
  lean/5columns/cyclic_quartic_center_reduction/OrbitResponse5.lean \
  lean/5columns/cyclic_quartic_center_reduction/C4RowMixture.lean \
  lean/5columns/cyclic_quartic_center_reduction/QuarticCoefficientFormula.lean \
  lean/5columns/cyclic_quartic_center_reduction/CyclicSeparator.lean; do
  compile_module "$source"
done
