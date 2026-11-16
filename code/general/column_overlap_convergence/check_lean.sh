#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/marginal_overlap_convergence/check_lean.sh
for module in LocalizedOscillation DoubleOverlap InputBoxes ColumnWeights CombinedLogPath CombinedConvergence; do
  bash code/general/lean/check.sh -R lean/general/column_overlap_convergence \
    -o ".work/lean/$module.olean" "lean/general/column_overlap_convergence/$module.lean"
done
