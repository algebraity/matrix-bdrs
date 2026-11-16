#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
mathlib_project="${BDRS_MATHLIB_PROJECT:-/hdd/math/machine-proofs-omfg}"
lean_bin="${BDRS_LEAN_BIN:-$mathlib_project/.tools/lean-4.35.0-linux/bin/lean}"
lean_search="$project_root/.work/lean"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  lean_search="$lean_search:$mathlib_project/.lake/packages/$dependency/.lake/build/lib/lean"
done
export LEAN_PATH="$lean_search"
mkdir -p "$project_root/.work/lean" "$project_root/results/general/provenance"
cd "$project_root"
verification_log="$project_root/results/general/provenance/AGENT3.md"
run_lean() {
  printf '\n- %s: Started Lean module: %s\n' "$(date -u '+%Y-%m-%d %H:%M:%S UTC')" "$*" >> "$verification_log"
  set +e
  "$lean_bin" -j 1 "$@"
  verification_exit=$?
  set -e
  printf '\n- %s: Lean module stopped, exit %s.\n' "$(date -u '+%Y-%m-%d %H:%M:%S UTC')" "$verification_exit" >> "$verification_log"
  return "$verification_exit"
}
if (( $# )); then
  run_lean "$@"
else
  run_lean -R lean/general/dynamics -o .work/lean/Cycle.olean lean/general/dynamics/Cycle.lean
  run_lean -R lean/general/dynamics -o .work/lean/Dynamics.olean lean/general/dynamics/Dynamics.lean
  run_lean -R lean/general/projective_reduction -o .work/lean/ProjectiveReduction.olean lean/general/projective_reduction/ProjectiveReduction.lean
  run_lean -R lean/2x2/implicit_energy -o .work/lean/ImplicitEnergy.olean lean/2x2/implicit_energy/ImplicitEnergy.lean
  run_lean -R lean/2x2/implicit_energy -o .work/lean/ScalarBridge.olean lean/2x2/implicit_energy/ScalarBridge.lean
fi
