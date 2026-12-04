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

## Cross-ratio-43 formalization

| Time | Event |
| :-- | :-- |
| about 05:50 | Prompt: finish formalizing the analytic argument in Lean and run it, with at most 10 processes and a RAM cap up to 60 GB. |
| 05:55-06:10 | `CR43Birkhoff.lean` (finite Birkhoff bound for `logMap`, total-variation bound) and `CR43Potential.lean` (potential, gradient, Hessian sandwich via iterated Cauchy–Schwarz) compile. |
| 06:10-06:20 | `CR43Dual.lean`, `CR43Inverse.lean`, `CR43Smooth.lean`, `CR43Relative.lean`: joint convexity of KL, injectivity and surjectivity of the gradient, differentiable global inverse by the inverse function theorem, and relative smoothness `D_F(y,z) ≤ λ KL(p(z)‖p(y))` by concavity along the dual segment. |
| 06:20-06:35 | `CR43Energy.lean` (constants, three-point identity, inequalities (3) and (4)), `CR43Scalar.lean` (`ScalarIneq` and inequality (5)), `CR43Tail.lean` (eventual oscillation bound), `CR43Main.lean` (`cross_ratio_43_converges_of_scalar`). Axioms: `propext`, `Classical.choice`, `Quot.sound`. |
| 06:35-06:57 | Checker soundness: `CR43Interval.lean`, `CR43Series.lean`, `CR43Secant.lean`, `CR43Cell.lean`, `CR43Lower.lean`, `CR43Cover.lean` (`scalar_of_cert`). The curvature fallback (used by 102,427 of the 115,115 accepted cells) is proved through secant defects and the integral form of `E1`. Same three axioms. |
| 06:45 | Replay scheduler replaced by a stateless one with 9 workers; the 7 running workers were adopted, not restarted. |
| 06:58 | Assembly tested on chart Bn (`certBn` depends only on `propext`). Clean rebuild of the non-certificate chain started. |
| 06:58-07:02 | Clean rebuild of the generic and analytic chain, `Checker` and `CertData` into an empty directory: 26 modules, 215 s, peak 3.8 GB, no errors. |
| 08:40:50 | Kernel replay finished: all 66 certificate modules passed (92,094 s of Lean time, at most 2.25 GB per process, at most nine processes). The chunk sources and `CertData.lean` used are byte-identical to the repository copies. |
| 08:43 | `CR43Certificate.lean` compiled (25 s, peak 5.1 GB): `BDRS.CR43.cross_ratio_43_bdrs_converges` depends only on `propext`, `Classical.choice`, `Quot.sound`. Filled the run record in `VERIFICATION.md`; rewrote `REPORT.md` as complete; updated the README intro, convergence section, map and check commands, and added a row to the PROBLEM.md results table ("not yet independently rebuilt"). Aligned the repository scheduler `run_chunks.py` with the run (9 workers, 16/20 GB start and kill limits, no address-space limit). |

## Saddle of Ma's 36×6 cycle

| Time | Event |
| :-- | :-- |
| 08:23 | Prompt: is there a Lean proof that Ma's original 36x6 counterexample is a saddle point; if not, generate one and put it in the repository. There was none: PROBLEM.md listed "The 36×6 cycle repels" as a numerical observation. |
| 08:25-08:42 | Wrote `lean/36x6/saddle_six_cycle` (`Ma36Tables`, generated by `code/36x6/saddle_six_cycle/gen_data.py`; `Ma36Data`, `Ma36Dynamics`, `Ma36Fixed`, `Ma36Deriv`, `Ma36Saddle`). Method: rotation equivariance gives `Φ^[6] = G^[6]` with `G = P⁻¹∘Φ`; the cycle point is a fixed point of `G`; its derivative is explicit through the exact rational Jacobian `Γ`; eigenvalues of `DG` are roots of `det(Γ(2tS - I) - t²S²)`, located by exact LU sign certificates and the intermediate value theorem. |
| 08:42 | `BDRS.Ma36.ma36_cycle_is_saddle` compiles with only `propext`, `Classical.choice`, `Quot.sound`: the six-step return map of the normalized log state of Ma's actual run fixes the cycle state, with an eigenvalue above 2 (it is t⁶ for some t in [1.1384, 1.1385]) and one in (0, 10⁻⁸). Added the fact that both eigenvectors have mean-zero components (not gauge directions). |
| 08:45-08:48 | `code/36x6/saddle_six_cycle/check_lean.sh` from an empty build directory: tables match the generator, 24 modules, 153 s, peak 3.7 GB, same three axioms. Floating-point spectrum (`spectrum.py`): moduli 3.315, 3.315, 3.216, 3.216, 2.177 outside the unit circle and five inside, plus two gauge zeros. Wrote `VERIFICATION.md`, added a paragraph, map row and check command to the README, and replaced the PROBLEM.md row with "The 36×6 cycle is a saddle". |

## Attracting lifts, persistence and Theorem A

| Time | Event |
| :-- | :-- |
| 17:18 | Prompt (with the current paper draft): extend the 4x3 lifting theorem so that cross-ratio bounds (Lemma 4.5), the attracting cycle (Lemma 4.6) and an open set of failing data (Corollary 4.7, Theorem A) are proved for every m ≥ 4, n ≥ 3; general statements for arbitrary row/column splits in `lean/mxn`, specialized to the 4x3 example; standard axioms only; a VERIFICATION.md; a rebuild by another agent. |
| 17:20-17:31 | `lean/mxn/attracting_lifts/AttractingState.lean` (normalized log state map, run state read from `bdrsStep`, `runState_succ`, `matrix_eq_phase`, predicate `IsAttractingCounterexample` with rate bound `‖D^k‖ ≤ C q^k`) and `AttractingRegularity.lean` (joint C¹ regularity in data and state). |
| 17:31-17:45 | `AttractingPersistence.lean`: `attracting_persistence` and `attracting_persistence_prob` (Corollary 4.7) via a power of the return map, a uniform contraction, continuity of the fixed point, and residue classes. |
| 17:45-17:52 | `AttractingLifts.lean`: cross-ratio lemmas (Lemma 4.5, both directions), `semiconj_rate`, `row_split_attracting`, `column_split_attracting` (Lemma 4.6, same period and rate; equality of the largest multiplier modulus is not formalized), `attracting_counterexample_lift`. |
| 17:52-17:59 | `ReducedFourThreeAttracting.lean` (`four_by_three_attracting`: rate 8901/10000 transferred from `return_chart_bound` through the log conjugacy) and `ReducedFourThreeTheoremA.lean` (`four_by_three_attracting_every_shape`, `theorem_A`). All main theorems: `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `axiom` or `native_decide`. |
| 18:01 | Wrote `code/mxn/attracting_lifts/check_lean.sh` and `lean/mxn/attracting_lifts/VERIFICATION.md`; started an independent from-scratch rebuild and statement audit by a separate agent. Updated the README (4x3 persistence sentence, larger-shapes paragraph, map, check command) and the 4x3 verification note. |
| about 18:10 | Prompt: when running the Lean proof, set a 60 GB cap so it cannot run out of memory. Set a 60 GB address-space limit (`prlimit`) on the running check and `ulimit -v` in `check_lean.sh` and the work build script. Editing `check_lean.sh` while bash was executing it made the first independent run stop after its 4x3 stage (all 103 modules had passed). |
| 18:19-18:37 | Independent clean rebuild by the separate agent (fresh directory, script snapshotted): exit 0, 109 modules, no errors; 4x3 stage 1070 s (peak 5.9 GB), new modules 37.5 s (peak 3.8 GB); all fifteen axiom lines standard. Its audit found no vacuous or mismatched statements beyond: Lemma 4.6's equality of the largest multiplier modulus is not formalized (only the same rate); the Lean shape lift splits rows/columns into equal copies in one step rather than repeated halving; the derivative is on the full space (adds zero eigenvalues only); the 4x3 base run starts exactly on the cycle. Recorded in VERIFICATION.md. Report: `.work/claude-attract-20261204/INDEPENDENT_CHECK.md`. |
