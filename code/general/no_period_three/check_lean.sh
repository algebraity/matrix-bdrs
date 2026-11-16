#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/no_period_two/check_lean.sh
bash code/general/lean/check.sh -R lean/general/no_period_three \
  -o .work/lean/NoPeriodThree.olean lean/general/no_period_three/NoPeriodThree.lean
