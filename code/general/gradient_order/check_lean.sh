#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/multiplicative_cycle_constraints/check_lean.sh
bash code/general/lean/check.sh -R lean/general/gradient_order \
  -o .work/lean/GradientOrder.olean lean/general/gradient_order/GradientOrder.lean
