#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh
bash code/general/lean/check.sh -R lean/general/no_period_two \
  -o .work/lean/NoPeriodTwo.olean lean/general/no_period_two/NoPeriodTwo.lean
