#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/column_overlap_convergence/check_lean.sh
bash code/general/lean/check.sh -R lean/3x3/dominant_row_family \
  -o .work/lean/DominantRowFamily.olean lean/3x3/dominant_row_family/DominantRowFamily.lean
for module in CombinedExample ColumnDominantFamily; do
  bash code/general/lean/check.sh -R lean/3x3/column_dominant_family \
    -o ".work/lean/$module.olean" "lean/3x3/column_dominant_family/$module.lean"
done
