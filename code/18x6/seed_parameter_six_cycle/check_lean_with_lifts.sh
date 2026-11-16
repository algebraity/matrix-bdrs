#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/18x6/seed_parameter_six_cycle/check_lean.sh
# Rebuild the frozen grouping chain used to transfer an original matrix orbit.
bash code/mxn/row_direction_reduction/check_lean.sh
bash code/general/lean/check.sh -R lean/general/positive_row_splitting \
  -o .work/lean/PositiveRowSplit.olean lean/general/positive_row_splitting/PositiveRowSplit.lean
bash code/general/lean/check.sh -R lean/mx6/seed_parameter_six_cycle \
  -o .work/lean/CovariantRowLift.olean lean/mx6/seed_parameter_six_cycle/CovariantRowLift.lean
bash code/general/lean/check.sh -R lean/18x6/seed_parameter_six_cycle \
  -o .work/lean/Lift18.olean lean/18x6/seed_parameter_six_cycle/Lift18.lean
