# Verification record

## Command

```
code/3x4/attracting_period_ten_forty_cycle/check_lean.sh
```

The script does the following, in order:

1. Regenerates all 30 data modules from `data/attracting_three_row_cycle.json` and requires a
   byte-for-byte match with the committed files.
2. Compiles the seven generic BDRS modules the proof imports, from `lean/general/dynamics`,
   `projective_reduction` and `projective_cycle_realization`.
3. Compiles the 49 modules of `lean/3x4/attracting_period_ten_forty_cycle` in dependency order.
   The 24 kernel chunk-check files run at most 4 at a time with `lean -M 9000`, under a
   watchdog that stops them if their total RSS exceeds 40 GB.
4. Prints the axioms of `BDRS.A34.three_by_four_attracting_cycle`.

Requirements: Python 3 with `mpmath` and `sympy` for the generators, and the Lean 4.35.0 /
Mathlib project at `.lean`. The build goes to `.work/lean/a34_attracting`, which is
git-ignored.

## Lifts, Theorem 4.3 and Theorem A

`code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh` runs, into one build directory,
`code/mxn/attracting_lifts/check_lean.sh` (generic modules, the 4×3 chain, the attracting-lift
modules including `AttractingSpectral`, 4×3 Theorem A), then the script above, then compiles
`A34Lift.lean` and requires every printed axiom list to be `[propext, Classical.choice,
Quot.sound]`. Its run record is in `lean/mxn/attracting_lifts/VERIFICATION.md`.

## Clean run, 2026-12-06

The run used an empty build directory and a staging copy of the final tree, and ran from
03:38:27 to 03:53:38 UTC (15 min wall).

* `all 30 generated modules match the committed files`
* The 24 chunk files took 2,638 s of CPU in total. The slowest took 137 s. Peak RSS per
  process was 7.93 GB, about 32 GB for four at a time. The watchdog did not fire.
* Every other module compiles in under 16 s with at most 6.9 GB.
* Final line:
  `'BDRS.A34.three_by_four_attracting_cycle' depends on axioms: [propext, Classical.choice, Quot.sound]`

No module contains `sorry`, and none uses `native_decide`. Every numerical fact is checked by
`decide +kernel`.

## What the kernel checks

* `A34CkCn*`, `A34CkBx*`: 270 equalities of the form `runSched E_i I_i = E_{i+1}`. Each runs the
  verified evaluator over 8 exact steps or one plateau skip, for a center run (radius 0) and a
  box run (radius `⌊2^768/10^69⌋ / 2^768 ≈ 10⁻⁶⁹`).
* `A34FrameData`: the unchart of the final enclosures equals the stored return enclosures.
* `A34FrameCheck`: the Frobenius bound `Σ (A⁻¹ J A − R)_ij² ≤ 10⁻⁸⁸` for every `J` in the
  certified Jacobian box, and the drift bound.
* `A34Attract`: `A·A⁻¹ = I` exactly over ℚ; the block moduli are at most `fmb`;
  `fmb + feb < 1`; and the ellipsoid lies inside the box.
* `A34Main`: the enclosures at steps `2·10³⁹` and `5·10³⁹` are disjoint from the start.
