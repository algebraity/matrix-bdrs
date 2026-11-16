#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
bash code/3x3/hybrid_column_dominant_family/check_lean.sh
bash code/general/lean/check.sh -R lean/3x3/hybrid_column_dominant_family -o .work/lean/ColumnDominantComparison.olean lean/3x3/hybrid_column_dominant_family/ColumnDominantComparison.lean
