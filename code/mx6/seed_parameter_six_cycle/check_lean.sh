#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sizes=("$@")
if [ ${#sizes[@]} -eq 0 ]; then sizes=(18); fi
for module in Cycle Dynamics; do
  bash code/general/lean/check.sh -R lean/general/dynamics -o ".work/lean/$module.olean" "lean/general/dynamics/$module.lean"
done
bash code/general/lean/check.sh -R lean/general/projective_reduction \
  -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
for module in RotatingData RealCovariantSix OrbitBlocks OrbitCounterexample; do
  bash code/general/lean/check.sh -R lean/mx6/seed_parameter_six_cycle \
    -o ".work/lean/$module.olean" "lean/mx6/seed_parameter_six_cycle/$module.lean"
done
for size in "${sizes[@]}"; do
  bash code/general/lean/check.sh -R "lean/${size}x6/seed_parameter_six_cycle" \
    -o ".work/lean/Certificate${size}.olean" "lean/${size}x6/seed_parameter_six_cycle/Certificate${size}.lean"
  if [ -f "lean/${size}x6/seed_parameter_six_cycle/RationalNewton${size}.lean" ]; then
    bash code/general/lean/check.sh -R "lean/${size}x6/seed_parameter_six_cycle" \
      -o ".work/lean/RationalNewton${size}.olean" "lean/${size}x6/seed_parameter_six_cycle/RationalNewton${size}.lean"
  fi
done
