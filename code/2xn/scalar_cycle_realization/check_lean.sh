#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/row_ratio_reduction/check_lean.sh
for module in TwoRowProfileInjectivity TwoRowRealization TwoRowProblemRealization; do
  bash code/general/lean/check.sh -R lean/2xn/scalar_cycle_realization \
    -o ".work/lean/$module.olean" "lean/2xn/scalar_cycle_realization/$module.lean"
done
