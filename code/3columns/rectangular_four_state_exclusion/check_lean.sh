#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/multiplicative_cycle_constraints/check_lean.sh
bash code/general/lean/check.sh -R lean/3columns/rectangular_four_state_exclusion \
  -o .work/lean/Rectangle.olean lean/3columns/rectangular_four_state_exclusion/Rectangle.lean
