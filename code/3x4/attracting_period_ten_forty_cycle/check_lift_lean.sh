#!/usr/bin/env bash
# Full Lean check of the 3x4 cycle as a shape-independent attracting counterexample and of its lifts.
#
# Everything is built into one build directory (default .work/lean/a34_lift):
# 1. code/mxn/attracting_lifts/check_lean.sh: the generic BDRS modules, the 4x3 chain, the five
#    shape-independent modules in lean/mxn/attracting_lifts, and the 4x3 Theorem A modules
#    (one Lean process at a time, 60 GB address-space limit, 10 GB for the 4x3 stage).
# 2. code/3x4/attracting_period_ten_forty_cycle/check_lean.sh: regenerates and compares the 3x4 data
#    modules and compiles the 3x4 development (kernel chunk checks at most 4 at a time under a
#    40 GB watchdog).
# 3. Compiles lean/3x4/attracting_period_ten_forty_cycle/A34Lift.lean and prints the axioms of
#    three_by_four_attracting_full, three_by_four_attracting_counterexample, largestCrossRatio_Mw,
#    three_by_four_theorem (Theorem 4.3), three_by_four_attracting_every_shape and
#    three_by_four_theorem_A.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd -- "$here/../../.." && pwd)"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_A34_LIFT_BUILD:-$root/.work/lean/a34_lift}"
mkdir -p "$build"
build="$(cd "$build" && pwd)"

echo "== 1. attracting lifts (generic, 4x3, lean/mxn/attracting_lifts) =="
BDRS_ATTRACT_BUILD="$build" bash "$root/code/mxn/attracting_lifts/check_lean.sh"

echo "== 2. 3x4 development =="
BDRS_A34_BUILD="$build" bash "$here/check_lean.sh"

echo "== 3. A34Lift =="
export LEAN_PATH="$build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
source="$root/lean/3x4/attracting_period_ten_forty_cycle/A34Lift.lean"
out="$( (ulimit -v 20971520; /usr/bin/time -f "A34Lift: %e s, peak RSS %M KiB" "$lean" -j 1 -M 12000 \
  -DElab.async=false -o "$build/A34Lift.olean" "$source") 2>&1)" || { echo "$out"; exit 1; }
if grep -q ": error" <<< "$out"; then echo "$out"; exit 1; fi
if grep -q "declaration uses .sorry" <<< "$out"; then echo "$out"; exit 1; fi
grep -E "s, peak RSS|depends on axioms" <<< "$out"
# Lean wraps long axiom lists over several lines; join them before comparing.
axioms="$(tr '\n' ' ' <<< "$out" | grep -o "depends on axioms: \[[^]]*\]" | tr -s ' ' || true)"
if grep -v "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<< "$axioms" | grep -q .; then
  echo "unexpected axioms"; exit 1
fi
echo "OK"
