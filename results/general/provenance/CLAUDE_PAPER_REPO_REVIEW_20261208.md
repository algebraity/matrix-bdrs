# Paper-versus-repository review, 2026-12-08

Claude Opus 5.5 through Claude Code. Read-only review; no files other than this record were changed.

| Time (UTC) | Event |
| --- | --- |
| ~15:45 | Prompt: compare the repository with the near-final paper ("When does BDRS converge?") and list what has to change in the repository and README so that they match the paper and are ready for a preprint. |
| ~15:50 | Read README.md, PROCESS.md, the head of PROBLEM.md and the repository layout. Confirmed that every Lean theorem the paper names exists, that GitHub and `origin` are both at 3ad5c1f, and that the paper's permalink commit 5990254 is an ancestor of HEAD, with no later changes to proofs/2xn or lean/2xn. |
| ~15:55 | Started two read-only subagents: one compared the Lean statements with the paper's theorems and lemmas, and one compared the paper's numbers and methodology claims with the repository data and provenance. |
| ~16:00–16:12 | Checked repository hygiene: the Mathlib pin, the PDFs in resources/ and references/, NOTES.md, the provenance coverage of the follow-up sessions, and the second-agent rebuild status. |
| 16:14 | Both reports received. The reported v^{-1} mismatch was dismissed, because the repository's v = q0/q_{-1} is the paper's v^{-1} = q^0/q^{-1}. |

Main findings:
- The README does not mention the 3×4 counterexample, and its shape map still shows 3×n (n ≥ 4) as open.
- The clean `check_lift_lean.sh` run of 2026-12-07 never finished.
- Lean does not formalize the equal largest multiplier modulus in Lemma 4.7 or the positive measure in Corollary 4.8 / Theorem A.
- Lean does not state the 3×4 cross-ratio, and its multiplier claims are proved only as rate bounds.
- CR43, the Ma36 saddle, 3×4 and the 2026-12-07 lifts have not been rebuilt by a second agent.
- Provenance and the paper disagree on who did the CR43 and Ma36 Lean work.
- The follow-up sessions are not in the committed provenance.
- The README should link the paper and pin the Mathlib version.
- The PDFs of Ma's papers in resources/ may not be redistributable.

## Follow-up: closing the formal-claim gaps (same day)

| Time (UTC) | Event |
| --- | --- |
| 16:20 | Prompt (`/goal`): extend the Lean results to cover the cases that the paper states but the repository's Lean does not fully cover, then run the full 3×4 Lean build and confirm it. Another agent will rebuild later. Later amended: use no more than 60 GB of RAM at a time. |
| 16:23 | Checked the interrupted 2026-12-07 run (`.work/lean/a34_lift`): it stopped during the 3×4 chunk stage with no error logged (chunks Cn1 and Cn3–Cn10 never finished), consistent with the process being killed. |
| 16:31–16:41 | Wrote `lean/mxn/attracting_lifts/AttractingSpectral.lean` (multiplier radius, Lemma 4.7 with equal largest multiplier modulus, restriction to W, Lemma 4.6 as a maximum, positive-measure chart, Corollary 4.8 with measure). Dev compiles one process at a time (≤ 7 GB) against the existing oleans in `.work/lean/dev_spectral`. |
| 16:35–16:41 | `ReducedFourThreeAttracting.lean`: new `four_by_three_attracting_full`, with the old `four_by_three_attracting` as a corollary. `ReducedFourThreeTheoremA.lean`: new `four_by_three_theorem` (Theorem 4.1), and `theorem_A` now also states positive measure. `A34Lift.lean`: new `three_by_four_attracting_full`, `largestCrossRatio_Mw`, `frame_rate_le` and `three_by_four_theorem` (Theorem 4.3), with the old `three_by_four_attracting_counterexample` as a corollary; `three_by_four_theorem_A` now also states positive measure. All dev compiles: standard axioms only. |
| 16:40 | Renumbered the docstrings to the current paper (Def 4.4, Lemmas 4.5–4.7, Cor 4.8). `code/mxn/attracting_lifts/check_lean.sh` now builds `AttractingSpectral` and fails on `sorry` or nonstandard axioms. |
| 16:42:32 | Started a clean `check_lift_lean.sh` run into the new directory `.work/lean/a34_lift_20261208` (detached; log `.work/lean/a34_lift_20261208.log`). Memory: one process at a time, except the 3×4 chunk stage (≤ 4 processes, 40 GB watchdog). |
| 17:00 | The first clean run stopped with `EXIT=1` at `AttractingState.lean`, which compiled cleanly. The cause was my new axiom check: Lean wraps long `depends on axioms` lists over several lines, and the line-based grep read the first line as nonstandard. Fixed both scripts to join wrapped lines before comparing; tested that the check accepts a wrapped standard list and rejects one containing `sorryAx`. The log of this attempt is kept as `.work/lean/a34_lift_20261208_attempt1.log`. |
| 17:00:28 | Restarted the clean run from an empty `.work/lean/a34_lift_20261208`. |
| 16:42–16:44 | Updated `lean/mxn/attracting_lifts/VERIFICATION.md`, `lean/4x3/.../VERIFICATION.md`, and `results/3x4/.../REPORT.md` and `VERIFICATION.md`. |
| 17:33:40 | The clean run finished: `EXIT=0`, final line `OK`. All 30 generated 3×4 data modules match the committed files. 24 chunks: 2,597 s in total, at most 8.0 GB each; the whole run peaked below about 33 GB. 161 axiom lines: every main theorem lists only `propext`, `Classical.choice` and `Quot.sound`. The only exceptions are `phase_gaps` (`propext` only) and the known `native_decide` Taylor basin, which none of these theorems imports. No `sorry`. The run record is in `lean/mxn/attracting_lifts/VERIFICATION.md`. Nothing committed. |

## Theorems A and B as single Lean statements (same day)

| Time (UTC) | Event |
| --- | --- |
| ~17:36 | Prompt: make sure that Lean statements of Theorem A and Theorem B exist, state exactly what the current paper says (the full paper text was pasted again), and verify them. |
| 17:36–17:40 | Found that `BDRS.ReducedFourThree.theorem_A` (m ≥ 4, n ≥ 3) and `BDRS.A34.three_by_four_theorem_A` (m ≥ 3, n ≥ 4) each cover part of Theorem A, and that no single Theorem A or any Theorem B exists. Found that no compiled CR43 build exists anywhere on the host, so Theorem B needs a full CR43 rebuild. |
| 17:40 | Wrote `lean/general/main_theorems/TheoremA.lean` (`BDRS.Main.theorem_A`). It compiles against the clean `.work/lean/a34_lift_20261208` build with standard axioms only. |
| 17:41 | Wrote `lean/general/main_theorems/TheoremB.lean` (`BDRS.Main.theorem_B`). Type-checked a dev copy with the CR43 call replaced by `sorry`: the only `sorryAx` came from that stand-in. |
| 17:42 | Wrote `code/general/main_theorems/check_lean.sh`. It builds everything both theorems import into one empty directory: the 4×3/3×4 lift check, the CR43 check, the m×2 and 2×n import closures (73 modules), then the two theorems. It checks for `sorry` and axioms. |
| 17:43:03 | Started it, detached, into `.work/lean/main_theorems_20261208` (log `.work/lean/main_theorems_20261208.log`). |
| 17:43 | Wrote `lean/general/main_theorems/VERIFICATION.md`, which matches each statement to the paper's wording. |
| ~17:45 | Prompt: make the concise pre-publication README changes (no paper numbering, links or citation; the paper is not public yet), using only ASCII apart from the emoji in the shape table. |
| 17:45–17:51 | Rewrote `README.md`. Changes: the result list; a new "Main results" section for Theorems A and B, with D for the data set; the shape map (row 3, columns 4+ marked as failing; only 3x3 open); the 4x3 section now cites `four_by_three_theorem` and the 0.8901 multiplier bound; a new 3x4 section; the larger-shapes section now covers `AttractingSpectral`, the 3x4 lifts, and the caveat about the meaning of "attracting"; new repository-map rows; new check commands and the pinned Mathlib commit; a new "Verification status" section. Checked that the file is ASCII apart from the three table emoji and that every local link resolves. |
