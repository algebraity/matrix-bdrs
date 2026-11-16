#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
for module in Cycle Dynamics; do
  bash code/general/lean/check.sh -R lean/general/dynamics -o ".work/lean/$module.olean" "lean/general/dynamics/$module.lean"
done
bash code/general/lean/check.sh -R lean/general/projective_reduction \
  -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
for module in RowRatio TwoRowOriginal ColumnEquations TwoRowCycles; do
  bash code/general/lean/check.sh -R lean/2xn/row_ratio_reduction \
    -o ".work/lean/$module.olean" "lean/2xn/row_ratio_reduction/$module.lean"
done
