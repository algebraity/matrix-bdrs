#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$project_root"
sources=(
  lean/general/biased_tropical_limit/AffineReturnPrefix.lean
  lean/general/biased_tropical_limit/AffineReturnDerivative.lean
  lean/general/biased_tropical_limit/ReturnBallContinuation.lean
  lean/general/biased_tropical_limit/EffectiveReturnBudgets.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  module="${module%.lean}"
  bash code/general/lean/check.sh -R "${source%/*}" \
    -o ".work/lean/$module.olean" "$source"
done
