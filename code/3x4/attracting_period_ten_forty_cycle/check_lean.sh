#!/usr/bin/env bash
# Full Lean check of the attracting 3x4 BDRS cycle of least period 10^40.
#
# 1. Regenerates every data module (parameters, stored enclosures, kernel chunk checks, chain,
#    frame data) from data/attracting_three_row_cycle.json and checks that each matches the
#    committed file byte for byte. Use `--write` to (re)write the committed files instead.
# 2. Compiles the generic BDRS modules it imports and the 3x4 development in dependency order.
#    The 24 kernel chunk files run at most 4 at a time with `lean -M 9000`, under a watchdog
#    that stops them if their total resident memory exceeds 40 GB.
# 3. Prints the axioms of `BDRS.A34.three_by_four_attracting_cycle`.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd -- "$here/../../.." && pwd)"
case_dir="$root/lean/3x4/attracting_period_ten_forty_cycle"
mathlib="${BDRS_MATHLIB_PROJECT:-$root/.lean}"
lean="${BDRS_LEAN_BIN:-$mathlib/.tools/lean-4.35.0-linux/bin/lean}"
build="${BDRS_A34_BUILD:-$root/.work/lean/a34_attracting}"
jobs="${BDRS_A34_JOBS:-4}"
mkdir -p "$build/gen" "$build/work" "$build/logs"
export LEAN_PATH="$build"
for dependency in mathlib batteries Qq aesop proofwidgets plausible importGraph LeanSearchClient; do
  export LEAN_PATH="$LEAN_PATH:$mathlib/.lake/packages/$dependency/.lake/build/lib/lean"
done
"$lean" --version

# ---- 1. regenerate data ----
gen="$build/gen"; [ "${1:-}" = "--write" ] && gen="$case_dir"
export A34_OUT="$gen" A34_WORK="$build/work"
python3 "$here/gen_data.py" "$gen/A34Data.lean"
python3 "$here/gen_chain.py" > "$build/logs/gen_chain.txt"
python3 "$here/gen_frame.py" > "$build/logs/gen_frame.txt"
if [ "$gen" != "$case_dir" ]; then
  for f in "$gen"/*.lean; do cmp "$f" "$case_dir/$(basename "$f")"; done
  echo "all $(ls "$gen"/*.lean | wc -l) generated modules match the committed files"
fi

# ---- 2. compile ----
compile() {
  local s="$1" m; m="$(basename "$s" .lean)"
  local out
  out="$(/usr/bin/time -f "$m: %e s, peak RSS %M KiB" "$lean" -j 1 -M 9000 -DElab.async=false \
    -o "$build/$m.olean" "$s" 2>&1)" || { echo "$out"; return 1; }
  if grep -q ": error" <<< "$out"; then echo "$out"; return 1; fi
  if grep -q "declaration uses .sorry" <<< "$out"; then echo "$out"; return 1; fi
  grep -E "s, peak RSS|depends on axioms|^ [A-Za-z]" <<< "$out" || true
}
g="$root/lean/general"
for s in "$g/dynamics/Cycle.lean" "$g/dynamics/Dynamics.lean" \
    "$g/projective_reduction/ProjectiveReduction.lean" \
    "$g/projective_cycle_realization/ProjectiveLift.lean" \
    "$g/projective_cycle_realization/PositiveStateOrbit.lean" \
    "$g/projective_cycle_realization/ProjectivePeriod.lean" \
    "$g/projective_cycle_realization/PositiveStateRealization.lean"; do
  compile "$s"
done
for m in Fixed Data Sound Exp Dual Eval Model Const StepSound Bulk RegionSound Guard BulkSound Sched \
    Chain EncCn EncBx; do
  compile "$case_dir/A34$m.lean"
done
# kernel chunk checks, in parallel under a 40 GB watchdog
( while true; do
    pids=$(pgrep -f -- "-o $build/A34Ck" || true)
    if [ -n "$pids" ]; then
      tot=0; for p in $pids; do r=$(awk '/VmRSS/{print $2}' /proc/$p/status 2>/dev/null || echo 0); tot=$((tot + r)); done
      if [ "$tot" -gt 41943040 ]; then echo "watchdog: ${tot} KiB > 40 GB, stopping" >&2; kill $pids; fi
    fi
    sleep 2
  done ) & watchdog=$!
export -f compile; export lean build LEAN_PATH
if ! ls "$case_dir"/A34Ck*.lean | xargs -P "$jobs" -I{} bash -c 'compile {} > "'"$build"'/logs/$(basename {} .lean).log" 2>&1 || { cat "'"$build"'/logs/$(basename {} .lean).log"; exit 255; }'; then
  kill $watchdog; echo "chunk checks FAILED"; exit 1
fi
kill $watchdog
cat "$build"/logs/A34Ck*.log
for m in RunCn RunBx Contract FrameData FrameCheck Attract Realize Main; do
  compile "$case_dir/A34$m.lean"
done
