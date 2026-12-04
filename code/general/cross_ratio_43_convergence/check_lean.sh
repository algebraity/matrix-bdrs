#!/usr/bin/env bash
# Full Lean check of the cross-ratio-43 convergence theorem.
#
# 1. Compiles the generic BDRS modules, the interval checker, and the analytic and soundness
#    modules one at a time (Lean -M 12000, one worker each).
# 2. Checks the 66 certificate modules (8,449 `decide +kernel` theorems) with at most WORKERS
#    concurrent Lean processes (default 9) under a resident-memory watchdog (run_chunks.py).
# 3. Compiles the assembly module, which states `BDRS.CR43.cross_ratio_43_bdrs_converges` and
#    prints its axioms.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
case_dir="$root/lean/general/cross_ratio_43_convergence"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_CR43_BUILD:-$root/.work/lean/cross_ratio_43_convergence}"
mkdir -p "$build/build" "$build/logs"
export LEAN_PATH="$build/build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
"$lean" --version
cd "$root"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/general/marginal_overlap_convergence/GlobalConvergence.lean
  "$case_dir/Checker.lean"
)
for module in Birkhoff Potential Dual Inverse Smooth Relative Energy Scalar Tail Main \
    Interval Series Secant Cell Lower Cover; do
  sources+=("$case_dir/CR43$module.lean")
done
sources+=("$case_dir/certificate/CertData.lean")
for source in "${sources[@]}"; do
  module="${source##*/}"
  echo "Checking $module"
  /usr/bin/time -f 'Elapsed %e s, peak RSS %M KiB' \
    "$lean" -j 1 -M 12000 -DElab.async=false -o "$build/build/${module%.lean}.olean" "$source"
done
BDRS_CR43_BUILD="$build" python3 "$root/code/general/cross_ratio_43_convergence/run_chunks.py" "${1:-9}"
if grep -q "FAIL" "$build/run_chunks.log"; then
  echo "A certificate module failed; see $build/run_chunks.log" >&2
  exit 1
fi
echo "Checking CR43Certificate.lean"
/usr/bin/time -f 'Elapsed %e s, peak RSS %M KiB' \
  "$lean" -j 1 -M 12000 -DElab.async=false -o "$build/build/CR43Certificate.olean" \
  "$case_dir/CR43Certificate.lean"
