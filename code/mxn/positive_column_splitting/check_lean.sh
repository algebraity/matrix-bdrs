#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
bash code/general/lean/check.sh -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
bash code/general/lean/check.sh -R lean/mxn/positive_column_splitting -o .work/lean/PositiveColumnSplit.olean lean/mxn/positive_column_splitting/PositiveColumnSplit.lean
