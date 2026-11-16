#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
checker="code/general/lean/check.sh"
bash "$checker" -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash "$checker" -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
for module in Witness24Reduced Binding24Reduced Counterexample24Reduced CrossRatio24Reduced; do
  bash "$checker" -R lean/24x6/reduced_crossratio_six_cycle \
    -o ".work/lean/$module.olean" "lean/24x6/reduced_crossratio_six_cycle/$module.lean"
done
