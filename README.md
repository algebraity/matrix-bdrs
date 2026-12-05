# matrix-bdrs

The Bregman Douglas-Rachford splitting method (BDRS) was introduced by [Ma, Xiao, and Zhao](https://arxiv.org/abs/2509.08739) as an operator splitting method for solving maximal monotone inclusion problems, with applications including discrete optimal transport. When applied to optimal transport with zero transport cost and entropy-based Bregman geometry, it becomes a matrix scaling algorithm that differs from Sinkhorn's algorithm only in rescaling the current iterate instead of the original matrix. As a matrix scaling algorithm, [Ma proved](https://optimization-online.org/2026/05/convergence-of-bdrs-as-a-matrix-scaling-algorithm/) that BDRS converges for every positive matrix whose cross-ratios are all below 7 + 4 sqrt(3), or about 13.93, and [later showed](https://optimization-online.org/2026/09/bdrs-can-fail-for-matrix-scaling-and-optimal-transport/) that it cycles forever on a positive 36x6 matrix for specific marginals and a starting vector. This repository works in the gap between those two results and contains complete Lean proofs of four new ones: BDRS converges for every positive matrix with 2 rows, for every positive matrix with 2 columns, and for every positive matrix whose cross-ratios are all at most 43, and it fails on a positive 4x3 matrix whose failure is stable under perturbation. Lean also proves that the 36x6 cycle has both an expanding and a contracting direction, so unlike the 4x3 failure it is unstable.

The main results of this project were produced by a team of AI agents with distinct roles, working under the direction of the author, and were refined in a few follow-up sessions led by the author while the paper was being written. The motivation behind this model came from the author's past research endeavors, in which he led a team of four AI agents with the same roles to produce novel tensor rank results, [WAN-CHAN](https://git.tanuki-cd.com/algebraity/wan-chan). This original AI-based method was adapted to the BDRS convergence problem and is explained in detail here. [PROCESS.md](https://github.com/algebraity/matrix-bdrs/blob/main/PROCESS.md) describes the structure of the AI agent team and the methodology behind it and the standard of evidence that every result had to meet.

All formal proofs in Lean have corresponding documents explaining why the formal statements match the mathematical claims stated in human-readable language. Most of the corresponding mathematical proofs are presented in the accompanying paper (currently unreleased), but **the convergence proof for 2xn matrices and the corresponding Lean formalizations have not been checked by a human**. These have instead been independently audited by multiple AI agents and mechanically verified by Lean. The other results have been reviewed and independently verified by the human author, and their proofs or computational justifications will be presented in the paper when it is released.

## The shape map

✅ means BDRS converges for every positive matrix of that shape, for all positive marginals with equal sums and all positive starts; ❌ means a counterexample of that shape has a complete Lean proof; ❔ means open.

| Rows \ Columns | 1 | 2 | 3 | 4 | 5 | 6 | 7+ |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 3 | ✅ | ✅ | ❔ | ❔ | ❔ | ❔ | ❔ |
| 4 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 5 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 6 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 7 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 8+ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |

The first 2 rows and the first 2 columns follow from the convergence theorems below, and the red region from the 4x3 counterexample, carried to every shape with at least 4 rows and 3 columns. Every open shape has exactly 3 rows and at least 3 columns.

## Convergence

With 2 columns, the projective column scaling of BDRS reduces to one number, and its dynamical state consists of two successive values of this number. One Sinkhorn step becomes an increasing scalar map with slope less than 1. The recurrence then reads as a ball rolling in a convex potential, and its energy decreases by a fixed fraction at every step. The theorem is `BDRS.TwoColumn.two_column_bdrs_converges` in [MatrixBridge.lean](lean/mx2/implicit_energy_extension/MatrixBridge.lean), with the [written proof](proofs/mx2/implicit_energy_extension/PROOF.md) and a [verification note](lean/mx2/implicit_energy_extension/VERIFICATION.md) explaining how the formal statement matches the claim.

With 2 rows, the projective row scaling similarly reduces to one number, and the reduced dynamical state consists of two successive values, but the energy of the 2-column proof is no longer decreasing. The proof instead places the columns on a curve of unit speed and builds an energy from chords of that curve, which strictly decreases at every state that is not fixed, and compactness then gives convergence from every start, including aperiodic ones. The theorem is `BDRS.GlobalArc.original_two_row_converges` in [OriginalTwoRowConvergence.lean](lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean), with the [written proof](proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md) and a [verification note](proofs/2xn/global_arc_reflection/CHORD_VERIFICATION.md).

The third theorem holds for matrices of every shape whose cross-ratios are small. If every cross-ratio of the matrix is at most 43, BDRS converges for all positive marginals with equal sums and all positive starts, which raises the previous bound of about 13.93 by a factor of about three. The proof combines Birkhoff's contraction bound for positive matrices, a comparison of Hessians that makes a Legendre-dual potential smooth relative to the entropy, and an energy that decreases along the iterates. One scalar inequality in three variables is certified by interval arithmetic over 115,115 cells. In Lean, a port of the interval checker is proved sound, and its certificate is checked by the kernel with `decide +kernel` in 8,449 theorems, without `native_decide`. The theorem is `BDRS.CR43.cross_ratio_43_bdrs_converges` in [CR43Certificate.lean](lean/general/cross_ratio_43_convergence/CR43Certificate.lean), with the [written proof](proofs/general/cross_ratio_43_convergence/PROOF.tex), a [verification note](lean/general/cross_ratio_43_convergence/VERIFICATION.md), and a [report](results/general/cross_ratio_43_convergence/REPORT.md).

All three theorems concern the actual BDRS updates for an arbitrary positive matrix satisfying the respective theorem's hypotheses, positive marginals with equal sums, and a positive start, and all three conclude that the iterates converge to a diagonal scaling of the matrix with the prescribed row and column sums.

## The 4x3 counterexample

The positive 4x3 matrix below, with the marginals and start given after it, makes the BDRS iterates enter a cycle of least period 22 after the first update, with 22 distinct matrix phases, so the algorithm never converges. The cycle is attracting: the derivative of the 22-step return map has spectral radius below 0.891, and the return map is a contraction on a neighbourhood of the cycle, so every nearby start is drawn into the cycle. Since the cycle is attracting, it also persists under small changes to the matrix, the marginals and the start, so BDRS fails on an open set of data; Lean proves both the attraction and this persistence. The largest cross-ratio of the matrix lies strictly between 2^157 and 2^158, far above the bound of 43 under which convergence is proved in this repository.

The table shows the matrix with each row scaled to have largest entry 1, together with the row marginals r and the column marginals c:

| Row | Column 1 | Column 2 | Column 3 | r |
| :-: | --: | --: | --: | --: |
| 1 | 1.10e-34 | 1.59e-27 | 1 | 0.0232 |
| 2 | 2.25e-42 | 8.23e-10 | 1 | 0.193 |
| 3 | 1.01e-42 | 1 | 1.11e-8 | 0.784 |
| 4 | 1 | 3.08e-6 | 1.38e-6 | 3.06e-5 |
| c | 2.41e-4 | 0.815 | 0.185 | |

The start is v = (2.46, 0.0189, 1), all to three significant figures. The exact data are a matrix with rational entries, exact rational marginals, and an enclosure of the periodic point, stored in the [certificate](results/4x3/reduced_cross_ratio_twenty_two_cycle/stronger_attraction/certificate.json). Lean also proves an explicit piece of the basin: on a closed ball of radius 10^-10 around the periodic point, in rational chart coordinates, the 22-step return maps the ball into itself and is 999/1000-Lipschitz. The rational centre of the certificate's enclosure lies in that ball, so BDRS started from the matrix and start built from it, which have exact rational entries, also fails to converge, and its iterates approach the 22 phases of the cycle.

The proof is computer-assisted. Interval arithmetic with directed rounding proves that a period-22 point exists in a small box and that its phases are distinct, and Lean turns that point into an actual BDRS input. The theorem `BDRS.ReducedFourThree.four_by_three_period_twenty_two_counterexample` in [ReducedFourThreeCounterexample.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeCounterexample.lean) proves the period, the distinct phases, the cross-ratio bounds, and nonconvergence, and `BDRS.ReducedFourThree.attracting_twenty_two_cycle` in [ReducedFourThreeStability.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeStability.lean) proves the attraction. The ball and the rational start are `BDRS.ReducedFourThree.reduced_four_three_basin` in [ReducedFourThreeBasin.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeBasin.lean) and `BDRS.ReducedFourThree.rational_start_counterexample` in [ReducedFourThreeRationalStart.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeRationalStart.lean). The [report](results/4x3/reduced_cross_ratio_twenty_two_cycle/REPORT.md) and the [verification note](lean/4x3/reduced_cross_ratio_twenty_two_cycle/VERIFICATION.md) give the details.

Ma's 36x6 cycle behaves differently: Lean proves that it has both an expanding and a contracting direction. In mean-normalized log coordinates of the BDRS state, the six-step return map fixes the state of Ma's actual run on the cycle, and its derivative there has a real eigenvalue above 2 and a positive one below 10^-8, with eigenvectors in the space of normalized states. The expanding direction establishes instability by the standard linearization argument; this is consistent with floating-point runs on Ma's matrix leaving the cycle and converging. Numerical computations indicate that the cycle is a hyperbolic saddle, although the absence of eigenvalues of modulus 1 is not formally verified. The theorem is `BDRS.Ma36.ma36_cycle_is_saddle` in [Ma36Saddle.lean](lean/36x6/saddle_six_cycle/Ma36Saddle.lean), with a [verification note](lean/36x6/saddle_six_cycle/VERIFICATION.md).

## Larger shapes

A counterexample of one shape gives a counterexample of every componentwise larger shape. A row of the matrix can be replaced by several proportional copies whose row marginals add up to the original one, and a column can be replaced in the same way, with its entry of the start repeated; BDRS on the enlarged data then performs the original updates on each copy, so the period, the distinct phases, and the nonconvergence all carry over. In Lean, `BDRS.CounterexampleLifts.periodic_counterexample_lift` in [CounterexampleLifts.lean](lean/mxn/counterexample_lifts/CounterexampleLifts.lean) proves this for every period and every pair of componentwise larger shapes, and `BDRS.ReducedFourThree.four_by_three_counterexample_for_every_m_ge_four_n_ge_three` in [ReducedFourThreeLifts.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeLifts.lean) applies it to the 4x3 example, giving a counterexample of period 22 at every shape with at least 4 rows and 3 columns. The splits also preserve the largest cross-ratio, the attraction of the cycle, the spectral radius of the derivative of its return map, and the certified exponential rate bound on powers of this derivative, and an attracting counterexample persists on an open set of data. `BDRS.ReducedFourThree.theorem_A` in [ReducedFourThreeTheoremA.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeTheoremA.lean) combines these: at every shape with at least 4 rows and 3 columns there is an open set of data, perturbing the matrix, both marginals and the start, on which every cross-ratio is below 2^158 and the BDRS matrices approach 22 distinct limits and never converge. The general lifting and persistence theorems are in [lean/mxn/attracting_lifts](lean/mxn/attracting_lifts), with a [verification note](lean/mxn/attracting_lifts/VERIFICATION.md).

## Repository map

The repository is organized by role and then by shape: `code`, `proofs`, `lean`, and `results` each have one subdirectory per matrix shape (such as `2xn`, `mx2`, `4x3`, or `mxn` for statements about every shape), and within a shape one subdirectory per line of work, with the same name in every role, so that a result can be traced from its report to its written proof and its formalization.

| Path | Contents |
| :-- | :-- |
| [PROBLEM.md](PROBLEM.md) | The problem statement and status file that the agents worked from; its last status update is from 2026-11-17 UTC, so it is out of date |
| [PROCESS.md](PROCESS.md) | The roles and rules of evidence of the original four-agent process |
| `code/` | Search, certification, and replay scripts, and the scripts that build the Lean proofs |
| `proofs/` | Written analytic proofs |
| `lean/` | Lean formalizations, each with a verification note on how the statement matches the claim |
| `results/` | Reports, certificates, and audits for each result |
| `results/general/provenance/` | Timestamped logs of the work of every agent and every prompt from the author |
| `references/`, `resources/` | Literature notes and the two papers this work starts from |

The results above live in these places:

| Result | Lean | Written proof or report |
| :-- | :-- | :-- |
| 2 columns | [lean/mx2/implicit_energy_extension](lean/mx2/implicit_energy_extension) | [proofs/mx2/implicit_energy_extension](proofs/mx2/implicit_energy_extension) |
| 2 rows | [lean/2xn/global_arc_reflection](lean/2xn/global_arc_reflection) | [proofs/2xn/global_arc_reflection](proofs/2xn/global_arc_reflection) |
| Cross-ratio at most 43 | [lean/general/cross_ratio_43_convergence](lean/general/cross_ratio_43_convergence) | [proofs/general/cross_ratio_43_convergence](proofs/general/cross_ratio_43_convergence) |
| 4x3 counterexample | [lean/4x3/reduced_cross_ratio_twenty_two_cycle](lean/4x3/reduced_cross_ratio_twenty_two_cycle) | [results/4x3/reduced_cross_ratio_twenty_two_cycle](results/4x3/reduced_cross_ratio_twenty_two_cycle) |
| Larger shapes | [lean/mxn/counterexample_lifts](lean/mxn/counterexample_lifts), [lean/mxn/attracting_lifts](lean/mxn/attracting_lifts) | This README |
| 36x6 expanding and contracting directions | [lean/36x6/saddle_six_cycle](lean/36x6/saddle_six_cycle) | [lean/36x6/saddle_six_cycle/VERIFICATION.md](lean/36x6/saddle_six_cycle/VERIFICATION.md) |

The other directories hold the rest of the research record, including other certified counterexamples, results that rule out particular cycles, and the audits of each result.

## Checking the proofs

The Lean proofs are checked one module at a time with Lean 4.35.0 against a built Mathlib project. Set `BDRS_MATHLIB_PROJECT` to that project and, if Lean is not in its `.tools` directory, `BDRS_LEAN_BIN` to the Lean binary; the compiled modules are written under `.work/lean`. From the repository root, the convergence theorems, the counterexample, and the expanding and contracting directions of Ma's cycle are checked by

```sh
bash code/mx2/implicit_energy_extension/check_lean.sh
bash code/2xn/global_arc_reflection/check_chord_lean.sh
bash code/general/cross_ratio_43_convergence/check_lean.sh
bash code/4x3/reduced_cross_ratio_twenty_two_cycle/check_lean.sh
bash code/mxn/attracting_lifts/check_lean.sh
bash code/36x6/saddle_six_cycle/check_lean.sh
```

The cross-ratio check runs at most nine Lean processes at once (pass another number as its argument to change this), each using at most about 2.3 GB, and takes about 26 CPU-hours; the others run one process at a time.

and `bash code/4x3/reduced_cross_ratio_twenty_two_cycle/check.sh` replays the interval certificate of the counterexample independently of Lean, in Python with mpmath.
