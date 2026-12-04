# README: replacing the 5x4 counterexample with the 4x3 twenty-two-cycle, 2026-12-04

Claude Code (Opus 5.5) session record. Times are UTC.

| Time | Event |
| :-- | :-- |
| before 03:40 | Prompt: find the new 4x3 result in `.work-codex-2-12-26` with a Lean proof that its cycle is an attractor and a ball of radius 0.01 in some coordinates; if its proof and standard of evidence match the 5x4 result, replace the 5x4 result in the README with it and correct every statement that depends on it. |
| before 03:40 | Found `lean/4x3/reduced_cross_ratio_twenty_two_cycle` in the Codex workspace. `four_by_three_period_twenty_two_counterexample`, `attracting_twenty_two_cycle`, `reduced_four_three_basin` (radius 1e-10), `rational_start_counterexample` and the lifts use only `propext`, `Classical.choice`, `Quot.sound`, as the 5x4 theorems do. The radius-1/100 theorem `reduced_four_three_taylor_basin` also depends on `native_decide` axioms. |
| before 03:40 | Started a full rebuild of the 4x3 chain into a fresh build directory. A test of `decide +kernel` on the first Taylor phase check got stuck after 3 s: the Taylor code uses `List.mergeSort`, `Vector.ofFn` caches and string-encoded polynomials, which the kernel does not reduce. |
| before 03:40 | Asked the author how to treat the 1/100 ball and where the files should live. Answers: a question (why the radius cannot be proved with the standard axioms), and copy the work into the repository tree. |
| 03:40-03:45 | Copied the Lean modules, the generation and check scripts, and the `stronger_attraction`, `lowest_found` and earlier `attracting_twenty_two_cycle` records into `lean/4x3`, `code/4x3` and `results/4x3`; the originals are unchanged. Fixed the repository-root paths in `check_lean.sh`, `check_basin.py`, `verify.py` and `check_rational_start.py`, and replaced an absolute path in `attracting_twenty_two_cycle/preparation.json` with a relative one. |
| 03:44 | `verify.py`, `check.py` and `check_posterior.py` pass at 200 digits on the copied certificate: least period 22, 231 phase pairs separated, return contraction at most 111250000001/125000000000, largest cross-ratio about 2^157.8189. The outputs match the stored records apart from timestamps. Wrote `code/4x3/reduced_cross_ratio_twenty_two_cycle/check.sh` on the model of the 5x4 replay script. |
| 03:45 | Rewrote the README counterexample section, shape map, lifts paragraph, repository map and check commands for the 4x3 result; the matrix table, marginals and start were recomputed from the certificate to three figures. The 1/100 ball is not stated in the README. Wrote `REPORT.md` and `VERIFICATION.md` for the 4x3 result. |
| 03:57 | The full rebuild finished: all 103 modules compiled without errors (about 1094 s of module time). The seven public theorems the README relies on list only `propext`, `Classical.choice`, `Quot.sound`; only `reduced_four_three_taylor_basin` lists `native_decide` axioms. Recorded this in `VERIFICATION.md`. |

## Cross-ratio-43 convergence proof

| Time | Event |
| :-- | :-- |
| about 04:00 | Prompt: check whether the Codex team's proof that every matrix with cross-ratio at most 43 converges is Lean-certified; if not, write and run the Lean proof under a 20 GB RAM cap. |
| 04:00-04:30 | Found `cross_ratio_43_proof.tex` and `verify_cross_ratio_43.py` in `.work-codex-2-12-26`; no Lean formalization exists. Read the proof line by line (no gap found). The verifier passes: 115,115 cells, margin 1/1000, 38 s. |
| 04:30-05:20 | Ported the verifier to kernel-evaluable Lean (`Checker.lean`) with guards for every soundness precondition. Compiled evaluation matches the Python counts in all four charts. A 483-evaluation kernel theorem exhausted memory at 12 GB, so the certificate was split into 8,449 theorems of at most 40 evaluations (about 1.7 GB each), in 66 modules, with a plan tree for the top levels. |
| 05:25 | Kernel replay started: at most 7 Lean processes, `-M 2400` each, total-RSS watchdog at 14.5 GB, leaving room for analytic builds under the 20 GB cap. |
| 05:26-05:28 | At the author's request, copied the proof (`proofs/general/cross_ratio_43_convergence/PROOF.tex`), the verifier, generator and scheduler (`code/general/cross_ratio_43_convergence`), the checker and certificate modules (`lean/general/cross_ratio_43_convergence`), and a status report (`results/general/cross_ratio_43_convergence/REPORT.md`) into the repository. The repository generator reproduces the modules byte for byte. Added a paragraph and a map row to the README convergence section that state the result is not yet Lean-certified. |
