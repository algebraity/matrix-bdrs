#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/2xn/no_period_four/check_lean.sh
for module in FiveCycleOrder TwoRowReciprocal TwoRowFiveOrder TwoRowNoPeriodFive; do
  bash code/general/lean/check.sh -R lean/2xn/no_period_five \
    -o ".work/lean/$module.olean" "lean/2xn/no_period_five/$module.lean"
done
