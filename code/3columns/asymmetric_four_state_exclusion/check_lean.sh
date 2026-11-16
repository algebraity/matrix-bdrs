#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/gradient_order/check_lean.sh
bash code/general/lean/check.sh -R lean/3columns/asymmetric_four_state_exclusion \
  -o .work/lean/Asymmetric.olean lean/3columns/asymmetric_four_state_exclusion/Asymmetric.lean
