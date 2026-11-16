#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/no_period_four/check_lean.sh
bash code/general/lean/check.sh -R lean/2xn/no_period_five \
  -o .work/lean/TwoRowReciprocal.olean lean/2xn/no_period_five/TwoRowReciprocal.lean
for module in ReciprocalResponse CurrentMonotonicity SymmetricCrossing SymmetricOrderedSix \
  SymmetricThreeFamily SymmetricDiagonal SixTemporalOrder SymmetricNoSix SymmetricProjectiveSix; do
  bash code/general/lean/check.sh -R lean/2xn/reciprocal_symmetric_no_six \
    -o ".work/lean/$module.olean" "lean/2xn/reciprocal_symmetric_no_six/$module.lean"
done
