#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
checker="code/general/lean/check.sh"
bash "$checker" -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash "$checker" -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
bash "$checker" -R lean/general/projective_reduction -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
for module in OverlapPrimitives PosteriorOverlap LogPath Oscillation GlobalConvergence; do
  bash "$checker" -R lean/general/marginal_overlap_convergence \
    -o ".work/lean/$module.olean" "lean/general/marginal_overlap_convergence/$module.lean"
done
