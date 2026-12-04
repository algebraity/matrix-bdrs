#!/usr/bin/env bash
# Kernel replay of the interval certificate for the scalar velocity inequality.
# Builds the checker and the plan data, then checks the certificate modules with at most
# WORKERS concurrent Lean processes (default 9), keeping their total resident memory under 20 GB.
# The full theorem, including this replay, is checked by check_lean.sh.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
case_dir="$root/lean/general/cross_ratio_43_convergence"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_CR43_BUILD:-$root/.work/lean/cross_ratio_43_convergence}"
mkdir -p "$build/build" "$build/logs"
export LEAN_PATH="$build/build"
"$lean" -o "$build/build/Checker.olean" "$case_dir/Checker.lean"
"$lean" -o "$build/build/CertData.olean" "$case_dir/certificate/CertData.lean"
BDRS_CR43_BUILD="$build" python3 "$root/code/general/cross_ratio_43_convergence/run_chunks.py" "${1:-9}"
