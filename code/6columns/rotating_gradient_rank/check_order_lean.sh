#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/no_period_two/NoPeriodTwo.lean
  lean/6columns/rotating_gradient_rank/PrimitiveAlgebra6.lean
  lean/6columns/rotating_gradient_rank/OppositeOrderAlgebra6.lean
  lean/6columns/rotating_gradient_rank/PrimitiveComponent6.lean
  lean/general/gradient_order/GradientEquality.lean
  lean/6columns/rotating_gradient_rank/OppositeOrder6.lean
  lean/6columns/rotating_gradient_rank/OppositeOrderConsequences6.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
