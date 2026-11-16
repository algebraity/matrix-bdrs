#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/mx2/implicit_energy_extension/check_lean.sh
for module in RankOne GroupedAlgebra GroupedConvergence TwoColumnDirections; do
  bash code/general/lean/check.sh -R lean/mxn/two_column_directions \
    -o ".work/lean/$module.olean" "lean/mxn/two_column_directions/$module.lean"
done
