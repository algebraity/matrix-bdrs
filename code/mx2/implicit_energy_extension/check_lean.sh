#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh
for module in TwoColumn MatrixBridge; do
  bash code/general/lean/check.sh -R lean/mx2/implicit_energy_extension \
    -o ".work/lean/$module.olean" "lean/mx2/implicit_energy_extension/$module.lean"
done
