# Claude session record: 3×4 counterexamples (review, then a Lean proof of the attracting cycle)

All times are UTC on 2026-12-06. Scratch work is in `.work-claude/`, which is untracked.

## Prompts

1. ~01:20. "Look at the .work-... directories and find the 3x4 counterexample. I want you to
   replay it and confirm that the math behind it is sound. Look at it from a critical
   perspective and also try to find any erroneous assumptions that might be present there. Use
   .work-claude and do not write to the main repository."
2. ~01:40. "Are you able to write a Lean proof that accurately represents the model and move it
   and the counterexample itself to the repo if it passes? Keep the memory capped to 40GB if
   write it and you run the Lean check to prevent memory pressure."
3. ~02:09. "Actually, wait: there is a new counterexample with an attracting cycle, and I would
   like for you to verify that one instead with the same tools you've built *and* verify that it
   has an attracting cycle."

## Work

* 01:20–01:35. I reviewed Codex's `.work-proof/concrete-three-row-periodic.tex`, the four-column
  example with period 10^40 and λ given implicitly by a root.
  * The replay was byte-identical.
  * I derived the BDRS row recurrence by hand. It matches the checked model exactly.
  * Literal BDRS steps on the actual matrix agree with the recurrence to 1e-380.
  * An independent integrator found the same root, and the error margins are wide.
  * Report: `.work-claude/REPORT.md`. No error found.
* 01:40–02:09. Lean design. A kernel benchmark showed `decide +kernel` costs about 0.2 ms per
  1000-bit multiply–divide, so the certificate needs many small chunks. A Python prototype
  covered fixed-point interval/dual arithmetic and checks for plateau skips and Krawczyk.
* 02:09. The target switched to Codex's `.work-counterexample/attracting_three_row_cycle.{json,py}`
  (same `[I | 1]` family, explicit rational λ).
  * Its replay passes in 26 s.
  * An independent integrator places the fixed point within 4e-114 of Codex's center. All four
    multipliers have modulus 1 − 1.3866863e-35.
  * Literal BDRS agrees with the recurrence to 1e-359.
* 02:20–03:35. The Lean development `lean/3x4/attracting_period_ten_forty_cycle` (49 modules).
  It covers interval/dual soundness, the BDRS row identity with leakage, step and plateau-skip
  soundness, kernel chunk checks, frame contraction (Banach plus mean value), the conjugacy to
  `positiveStateStep`, and least period via checkpoints at p/5 and p/2.
* 03:38–03:53. Clean staging run of `check_lean.sh`. All 30 generated modules match;
  `three_by_four_attracting_cycle` depends on `[propext, Classical.choice, Quot.sound]`. The
  chunk checks ran 4 at a time at 7.9 GB each, under a 40 GB watchdog.
* ~03:54. Copied into `lean/3x4/`, `code/3x4/`, `results/3x4/` under
  `attracting_period_ten_forty_cycle`.
* 03:54–04:09. The in-place run of `check_lean.sh` from the repo passed with the same result
  (exit 0). Nothing has been committed.

## Not proved

* The pairwise-distinct-phases field of `BDRS.Attracting.IsAttractingCycle`.
* Attraction stated as "perturb v with M fixed". It is stated for the reduced BDRS state.
  See `results/3x4/attracting_period_ten_forty_cycle/REPORT.md`.

## 2026-12-07 review: does the 3x4 example lift as an attracting cycle in Lean?

* ~20:50–21:00 UTC. The user asked whether the Lean proofs fully verify that the 3x4 attracting
  cycle lifts, given the distinct-phases requirement. Read-only review; no files changed except
  this record.
  * `IsAttractingCycle.phases_distinct` (lean/mxn/attracting_lifts/AttractingState.lean:335)
    requires all p phases to be pairwise distinct. `three_by_four_attracting_cycle` does not
    prove this, so the 3x4 result is not an instance of `IsAttractingCounterexample`. The
    lifting theorems (`row_split_attracting`, `column_split_attracting`) and
    `attracting_persistence` therefore do not apply to it in Lean.
  * Downstream uses need only one pair of different phases. The lifts carry inequality through
    the injective lift maps. Persistence keeps one inequality on an open set. Nonconvergence
    (AttractingPersistence.lean, end of `attracting_persistence`) uses only Y 0 ≠ Y 1.
  * Second gap: the 3x4 attraction is for `Ret` on the reduced V4 chart (`stepR`/`sOf`). The
    `rate`/`run_tendsto` fields are stated for `stateMap` on `LogState`. No Lean bridge exists.
  * Plain nonconvergence lifts already: `IsCounterexample` holds via `counterexample_lift`.
    `IsPeriodicCounterexample` also needs injective phases, so the period-1e40 lift does not.
* ~21:00–21:10 UTC. The user asked whether an analytic argument (energy, acceleration) could prove
  that all 1e40 phases are distinct. Numerical exploration only (scratchpad scripts `geom.py` and
  `cross.py`, using `attr_map.py` and plateau parabolas at 120–150 digits).
  * The BDRS matrix at step n+1 is determined by the reduced row position
    y_{n+1} = (x0 − x2, x1 − x2), and determines it, via `sinkhorn_q` and the positivity of
    `Kmat`. So distinct phases is the same as distinct positions y_n in the plane.
  * Per period: 5 plateaus with top rows 0, 1, 0, 2, 1 and 5 crossings. Region 0 is visited
    twice (arc A from (7.09e38, 7.09e38) to (9.54e39, 9.54e39), and arc C from (8.89e39, 8.89e39)
    to (0, −7.44e39)). The two arcs cross once, at about (6.41e39, 2.18e38): at A-step
    ≈ 8.699e38 (global n ≈ 9.807e39) and C-step ≈ 8.699e38 (global n ≈ 3.328e39). The velocities
    there are (5.13, 0.69) and (−4.28, −8.72).
  * So the position curve is not simple. No function of position that is monotone along the orbit
    can exist, and an energy or winding argument cannot give distinctness. Near the crossing, the
    closest pair of lattice points of the two arcs is 2.21 apart (non-rigorous), which is far larger
    than the Lean enclosure radii.
  * A certificate route seems feasible: a per-plateau monotone functional, separation of the
    regions, and a local check at the single A/C crossing. Not started.
* ~21:10–21:20 UTC. The user asked whether the 3x4 cycle lifts at all. Answered from the math, no
  files changed. Yes: with 3 rows the state map factors through the 4-dimensional reduced state,
  so the reduced attraction is full attraction. Row and column splits preserve it with the same
  rate, and the cycle persists on an open set of data.

## 2026-12-07: weakened `phases_distinct`, 3x4 bridge and lifts (Lean)

* ~21:20 UTC. The user asked me to weaken `phases_distinct` and write a Lean proof that the 3x4
  cycle lifts like the other shapes.
* Framework (`lean/mxn/attracting_lifts`):
  * `IsAttractingCycle.phases_distinct` became `phases_ne`: two of the p phases differ.
  * New `PhasesInjective` and `IsDistinctAttractingCounterexample`; the latter is the paper's
    Definition 4.3.
  * The lifts are now stated at the cycle level (`row_split_cycle`, `column_split_cycle`, plus
    the `*_phasesInjective` lemmas).
  * New `distinct_attracting_counterexample_lift` and `attracting_counterexample_lift'`.
  * Persistence core `attracting_persistence_cycle`, with an index bijection τ and persistence
    of every inequality. Corollaries: `attracting_persistence[_prob]`, whose limits are not all
    equal, and `attracting_persistence_distinct[_prob]`, whose limits are injective.
* 4x3: `four_by_three_attracting` now proves `IsDistinctAttractingCounterexample`.
  `four_by_three_attracting_every_shape` and `theorem_A` use the distinct versions, and the
  statement of `theorem_A` is unchanged.
* New `lean/3x4/attracting_period_ten_forty_cycle/A34Lift.lean`:
  * `three_by_four_attracting_counterexample` (rate fmb+feb).
  * `three_by_four_attracting_every_shape` (m ≥ 3, n ≥ 4).
  * `three_by_four_theorem_A`.
  * Method: ψ = normalized log state of a reduced state. Φ∘ψ = ψ∘stepR; ψ is injective; Φ² = ψ∘H
    for a smooth H. So Φ^p = ψ∘(Hψ)^[p/2-1]∘H, D^(k+1) = Dψ·A^k·Y, and A is the chart conjugate
    of J, bounded by the frame estimate.
  * Lean pitfall: wherever the unifier had to unfold `Nat.iterate` at 10^40 (via `set` aliases,
    `∘`, or `Ret`), it hit max recursion depth. Fixed by explicit forms and an opaque G.
* ~21:25–21:40. Dev compiles under ≤20 GB per process, one at a time, beside the background 4x3
  base build:
  * The four framework modules, `ReducedFourThreeAttracting` and `ReducedFourThreeTheoremA`
    compile with only [propext, Classical.choice, Quot.sound].
  * `A34Lift` (against the 2026-12-06 3x4 build): 21 s, 6.9 GB, same three axioms, no sorry.
* New `code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh`: one fresh build directory
  holding the attracting-lifts check, then the 3x4 check, then A34Lift.
* Updated `lean/mxn/attracting_lifts/VERIFICATION.md` and
  `results/3x4/attracting_period_ten_forty_cycle/REPORT.md`. README and PROBLEM.md were not
  edited (ask first). Nothing committed.
* 21:41 UTC. Started a clean `check_lift_lean.sh` run into `.work/lean/a34_lift`; log in
  `.work/lean/a34_lift.log`.
