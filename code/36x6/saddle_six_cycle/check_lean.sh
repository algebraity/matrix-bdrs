#!/usr/bin/env bash
# Full Lean check of the saddle theorem for Ma's 36x6 six-cycle.
#
# Regenerates the exact data module and checks that it matches the committed one, then compiles
# the generic BDRS modules, the cross-ratio-43 analytic modules whose potential calculus the proof
# reuses, and the six Ma36 modules, one Lean process at a time (Lean -M 12000). The last module
# prints the axioms of `BDRS.Ma36.ma36_cycle_is_saddle`.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
case_dir="$root/lean/36x6/saddle_six_cycle"
cr43="$root/lean/general/cross_ratio_43_convergence"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_MA36_BUILD:-$root/.work/lean/ma36_saddle}"
mkdir -p "$build"
export LEAN_PATH="$build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
"$lean" --version
cd "$root"
python3 code/36x6/saddle_six_cycle/gen_data.py "$build/Ma36Tables.lean" > /dev/null
cmp "$build/Ma36Tables.lean" "$case_dir/Ma36Tables.lean"
echo "Ma36Tables.lean matches the generator"
sources=(
  lean/general/dynamics/Cycle.lean
  lean/general/dynamics/Dynamics.lean
  lean/general/projective_reduction/ProjectiveReduction.lean
  lean/general/marginal_overlap_convergence/OverlapPrimitives.lean
  lean/general/marginal_overlap_convergence/PosteriorOverlap.lean
  lean/general/marginal_overlap_convergence/LogPath.lean
  lean/general/marginal_overlap_convergence/Oscillation.lean
  lean/general/marginal_overlap_convergence/GlobalConvergence.lean
)
for m in Birkhoff Potential Dual Inverse Smooth Relative Energy Scalar Tail Main; do
  sources+=("$cr43/CR43$m.lean")
done
for m in Tables Data Dynamics Fixed Deriv Saddle; do
  sources+=("$case_dir/Ma36$m.lean")
done
for s in "${sources[@]}"; do
  m="${s##*/}"
  echo "Checking $m"
  out="$(/usr/bin/time -f "$m: %e s, peak RSS %M KiB" "$lean" -j 1 -M 12000 -DElab.async=false \
    -o "$build/${m%.lean}.olean" "$s" 2>&1)" || { echo "$out"; exit 1; }
  if grep -q ": error" <<< "$out"; then echo "$out"; exit 1; fi
  grep -E "s, peak RSS|depends on axioms" <<< "$out" || true
done
