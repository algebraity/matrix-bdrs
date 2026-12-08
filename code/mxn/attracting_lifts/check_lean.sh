#!/usr/bin/env bash
# Full Lean check of the attracting lifts, the persistence theorem (Corollary 4.8), the multiplier,
# largest-cross-ratio and positive-measure statements (AttractingSpectral), and Theorem A.
#
# 1. Builds the generic BDRS modules and the 4x3 chain with the 4x3 check script, into the same
#    build directory.
# 2. Compiles the five shape-independent modules in lean/mxn/attracting_lifts and the two 4x3
#    modules ReducedFourThreeAttracting and ReducedFourThreeTheoremA, one Lean process at a time,
#    and prints the axioms of every main theorem. It fails on any error, any `sorry`, and any
#    axiom other than propext, Classical.choice and Quot.sound.
# Every process runs under a 60 GB address-space limit (ulimit -v), one Lean process at a time.
set -euo pipefail
# Hard memory cap: no process of this check may exceed 60 GB of address space
# (the 4x3 stage additionally runs under its own 10 GB limit).
ulimit -v 58593750
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../../.." && pwd)"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_ATTRACT_BUILD:-$root/.work/lean/attracting_lifts}"
mkdir -p "$build"
build="$(cd "$build" && pwd)"
BDRS_CASE_BUILD="$build" bash "$root/code/4x3/reduced_cross_ratio_twenty_two_cycle/check_lean.sh"
export LEAN_PATH="$build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
cd "$root"
sources=(
  lean/mxn/attracting_lifts/AttractingState.lean
  lean/mxn/attracting_lifts/AttractingRegularity.lean
  lean/mxn/attracting_lifts/AttractingPersistence.lean
  lean/mxn/attracting_lifts/AttractingLifts.lean
  lean/mxn/attracting_lifts/AttractingSpectral.lean
  lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeAttracting.lean
  lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeTheoremA.lean
)
for source in "${sources[@]}"; do
  module="${source##*/}"
  echo "Checking $module"
  out="$(/usr/bin/time -f "$module: %e s, peak RSS %M KiB" "$lean" -j 1 -M 12000 -DElab.async=false \
    -o "$build/${module%.lean}.olean" "$source" 2>&1)" || { echo "$out"; exit 1; }
  if grep -q ": error" <<< "$out"; then echo "$out"; exit 1; fi
  if grep -q "declaration uses .sorry" <<< "$out"; then echo "$out"; exit 1; fi
  grep -E "s, peak RSS|depends on axioms" <<< "$out" || true
  # Lean wraps long axiom lists over several lines; join them before comparing.
  axioms="$(tr '\n' ' ' <<< "$out" | grep -o "depends on axioms: \[[^]]*\]" | tr -s ' ' || true)"
  if grep -v "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<< "$axioms" | grep -q .; then
    echo "unexpected axioms in $module:"; grep -v "Quot.sound\]$" <<< "$axioms"; exit 1
  fi
done
