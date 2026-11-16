#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash code/general/lean/check.sh -R lean/4columns/positive_seed_separator \
  -o .work/lean/Separator4.olean lean/4columns/positive_seed_separator/Separator4.lean
