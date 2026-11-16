#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/multiplicative_cycle_constraints/check_lean.sh
for module in OverlapPrimitives PosteriorOverlap LogPath; do
  bash code/general/lean/check.sh -R lean/general/marginal_overlap_convergence \
    -o ".work/lean/$module.olean" "lean/general/marginal_overlap_convergence/$module.lean"
done
bash code/general/lean/check.sh -R lean/general/output_log_convexity \
  -o .work/lean/OutputLogConvexity.olean lean/general/output_log_convexity/OutputLogConvexity.lean
