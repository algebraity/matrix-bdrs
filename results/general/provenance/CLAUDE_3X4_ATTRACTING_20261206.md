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
