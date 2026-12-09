# matrix-bdrs

The Bregman Douglas-Rachford splitting method (BDRS) was introduced by [Ma, Xiao, and Zhao](https://arxiv.org/abs/2509.08739) as an operator splitting method for solving maximal monotone inclusion problems, with applications including discrete optimal transport. When applied to optimal transport with zero transport cost and entropy-based Bregman geometry, it becomes a matrix scaling algorithm that differs from Sinkhorn's algorithm only in rescaling the current iterate instead of the original matrix. As a matrix scaling algorithm, [Ma proved](https://optimization-online.org/2026/05/convergence-of-bdrs-as-a-matrix-scaling-algorithm/) that BDRS converges for every positive matrix whose cross-ratios are all below 7 + 4 sqrt(3), or about 13.93, and [later showed](https://optimization-online.org/2026/09/bdrs-can-fail-for-matrix-scaling-and-optimal-transport/) that it cycles forever on a positive 36x6 matrix for specific marginals and a starting vector.

This repository works in the gap between those two results, and all of the following results are presented with complete Lean proofs:

- BDRS converges for every positive matrix with 2 rows, for every positive matrix with 2 columns, and for every positive matrix whose largest cross-ratio is at most 43.
- BDRS fails on a positive 4x3 matrix and on a positive 3x4 matrix, each with an attracting cycle, so the failure is stable under perturbation.
- These counterexamples lift to every larger shape. For every shape m x n with m, n >= 3 other than 3x3, BDRS fails to converge on a nonempty open set of data, i.e. on a set of positive measure.
- BDRS also fails on a positive 33x6 matrix whose cross-ratios are all below 2^48, with an attracting cycle of period 6, so failure does not require the enormous cross-ratios of the 4x3 and 3x4 examples.
- The 36x6 cycle of Ma has both an expanding and a contracting direction, so unlike the 4x3 and 3x4 failures it is unstable.
- Two combined theorems summarize the picture: Theorem A (failure) and Theorem B (convergence), stated below. The only shape for which neither convergence nor failure is known is 3x3.

The main results of this project were produced by a team of AI agents with distinct roles, working under the direction of the author, and were refined in a few follow-up sessions led by the author while the paper was being written. The motivation behind this model came from the author's past research endeavors, in which he led a team of four AI agents with the same roles to produce novel tensor rank results, [WAN-CHAN](https://git.tanuki-cd.com/algebraity/wan-chan). This original AI-based method was adapted to the BDRS convergence problem and is explained in detail here. [PROCESS.md](https://github.com/algebraity/matrix-bdrs/blob/main/PROCESS.md) describes the structure of the AI agent team and the methodology behind it and the standard of evidence that every result had to meet.

All formal proofs in Lean have corresponding documents explaining why the formal statements match the mathematical claims stated in human-readable language. Most of the corresponding mathematical proofs are presented in the accompanying paper (currently unreleased), but **the convergence proof for 2xn matrices and the corresponding Lean formalizations have not been checked by a human**. These have instead been independently audited by multiple AI agents and mechanically verified by Lean. The other results have been reviewed and independently verified by the human author, and their proofs or computational justifications will be presented in the paper when it is released.

## Main results

Write D for the set of data (M, r, c, v) of shape m x n in which the matrix M, the marginals r and c, and the starting vector v have positive entries, and the entries of r and of c each sum to 1. The BDRS iterates are X^0 = M and X^(k+1) = diag(u^k) X^k diag(v^k), with u^k = r / (X^k v^(k-1)), v^k = c / ((X^k)^T u^k), and v^(-1) = v.

**Theorem A** (`BDRS.Main.theorem_A` in [TheoremA.lean](lean/general/main_theorems/TheoremA.lean)). Let m, n >= 3 with (m, n) not equal to (3, 3). There is a nonempty open subset U of D such that the BDRS iterates do not converge for any element of U. The set U, and therefore the set of all data in D on which BDRS fails to converge, has positive Lebesgue measure. Measure is taken in coordinates on D that leave out one entry of r and one entry of c, which are determined by the others; Lean proves positivity for every choice of the two entries left out.

**Theorem B** (`BDRS.Main.theorem_B` in [TheoremB.lean](lean/general/main_theorems/TheoremB.lean)). Let (M, r, c, v) be in D. If m <= 2, if n <= 2, or if the largest cross-ratio of M is at most 43, then the BDRS iterates converge to diag(a) M diag(b) for some vectors a and b with positive entries, and this limit has row sums r and column sums c.

The [verification note](lean/general/main_theorems/VERIFICATION.md) explains how the two formal statements match these sentences. Theorem A is assembled from the 4x3 and 3x4 counterexamples and the lifting and persistence results described below, and Theorem B from the three convergence theorems.

## The shape map

✅ means BDRS converges for every positive matrix of that shape, for all positive marginals with equal sums and all positive starts (Theorem B); ❌ means BDRS fails to converge on a nonempty open set of data of that shape, of positive measure (Theorem A); ❔ means it is unknown if a counterexample exists or not for this shape.

| Rows \ Columns | 1 | 2 | 3 | 4 | 5 | 6 | 7+ |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 3 | ✅ | ✅ | ❔ | ❌ | ❌ | ❌ | ❌ |
| 4 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 5 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 6 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 7 | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |
| 8+ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |

The rows and columns with 2 entries follow from the 2-row and 2-column convergence theorems below. A matrix with 1 row or 1 column has every cross-ratio equal to 1, so the first row and the first column follow from the cross-ratio theorem. The shapes with at least 4 rows and 3 columns fail by the 4x3 counterexample, and the shapes with 3 rows and at least 4 columns by the 3x4 counterexample, each carried to every larger shape. The only open shape is 3x3.

## Convergence

With 2 columns, the projective column scaling of BDRS reduces to one number, and its dynamical state consists of two successive values of this number. One Sinkhorn step becomes an increasing scalar map with slope less than 1. The recurrence then reads as a ball rolling in a convex potential, and its energy decreases by a fixed fraction at every step. The theorem is `BDRS.TwoColumn.two_column_bdrs_converges` in [MatrixBridge.lean](lean/mx2/implicit_energy_extension/MatrixBridge.lean), with the [written proof](proofs/mx2/implicit_energy_extension/PROOF.md) and a [verification note](lean/mx2/implicit_energy_extension/VERIFICATION.md) explaining how the formal statement matches the claim.

With 2 rows, the projective row scaling similarly reduces to one number, and the reduced dynamical state consists of two successive values, but the energy of the 2-column proof is no longer decreasing. The proof instead places the columns on a curve of unit speed and builds an energy from chords of that curve, which strictly decreases at every state that is not fixed, and compactness then gives convergence from every start, including aperiodic ones. The theorem is `BDRS.GlobalArc.original_two_row_converges` in [OriginalTwoRowConvergence.lean](lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean), with the [written proof](proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md) and a [verification note](proofs/2xn/global_arc_reflection/CHORD_VERIFICATION.md).

The third theorem holds for matrices of every shape whose cross-ratios are small. If every cross-ratio of the matrix is at most 43, BDRS converges for all positive marginals with equal sums and all positive starts, which raises the previous bound of about 13.93 by a factor of about three. The proof combines Birkhoff's contraction bound for positive matrices, a comparison of Hessians that makes a Legendre-dual potential smooth relative to the entropy, and an energy that decreases along the iterates. One scalar inequality in three variables is certified by interval arithmetic over 115,115 cells. In Lean, a port of the interval checker is proved sound, and its certificate is checked by the kernel with `decide +kernel` in 8,449 theorems, without `native_decide`. The theorem is `BDRS.CR43.cross_ratio_43_bdrs_converges` in [CR43Certificate.lean](lean/general/cross_ratio_43_convergence/CR43Certificate.lean), with the [written proof](proofs/general/cross_ratio_43_convergence/PROOF.tex), a [verification note](lean/general/cross_ratio_43_convergence/VERIFICATION.md), and a [report](results/general/cross_ratio_43_convergence/REPORT.md).

All three theorems concern the actual BDRS updates for an arbitrary positive matrix satisfying the respective theorem's hypotheses, positive marginals with equal sums, and a positive start, and all three conclude that the iterates converge to a diagonal scaling of the matrix with the prescribed row and column sums. Theorem B combines them.

## The 4x3 counterexample

The positive 4x3 matrix below, with the marginals and start given after it, makes the BDRS iterates enter a cycle of least period 22 after the first update, with 22 distinct matrix phases, so the algorithm never converges. The cycle is attracting: every multiplier of the cycle (eigenvalue of the derivative of the 22-step map of the normalized BDRS state) has modulus at most 0.8901, and the return map is a contraction on a neighbourhood of the cycle, so every nearby start is drawn into the cycle. Since the cycle is attracting, it also persists under small changes to the matrix, the marginals and the start, so BDRS fails on an open set of data; Lean proves both the attraction and this persistence. The largest cross-ratio of the matrix lies strictly between 2^157 and 2^158, far above the bound of 43 under which convergence is proved in this repository.

The table shows the matrix with each row scaled to have largest entry 1, together with the row marginals r and the column marginals c:

| Row | Column 1 | Column 2 | Column 3 | r |
| :-: | --: | --: | --: | --: |
| 1 | 1.10e-34 | 1.59e-27 | 1 | 0.0232 |
| 2 | 2.25e-42 | 8.23e-10 | 1 | 0.193 |
| 3 | 1.01e-42 | 1 | 1.11e-8 | 0.784 |
| 4 | 1 | 3.08e-6 | 1.38e-6 | 3.06e-5 |
| c | 2.41e-4 | 0.815 | 0.185 | |

The start is v = (2.46, 0.0189, 1), all to three significant figures. The exact data are a matrix with rational entries, exact rational marginals, and an enclosure of the periodic point, stored in the [certificate](results/4x3/reduced_cross_ratio_twenty_two_cycle/stronger_attraction/certificate.json). Lean also proves an explicit piece of the basin: on a closed ball of radius 10^-10 around the periodic point, in rational chart coordinates, the 22-step return maps the ball into itself and is 999/1000-Lipschitz. The rational centre of the certificate's enclosure lies in that ball, so BDRS started from the matrix and start built from it, which have exact rational entries, also fails to converge, and its iterates approach the 22 phases of the cycle.

The proof is computer-assisted. Interval arithmetic with directed rounding proves that a period-22 point exists in a small box and that its phases are distinct, and Lean turns that point into an actual BDRS input. The theorem `BDRS.ReducedFourThree.four_by_three_theorem` in [ReducedFourThreeTheoremA.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeTheoremA.lean) states the whole result for one input: positivity and the marginals, least period 22 from the first update for both the BDRS matrices and the normalized BDRS states, 22 distinct phases, nonconvergence, attraction, the bound 0.8901 on every multiplier, and 2^157 < largest cross-ratio < 2^158. It is built from `BDRS.ReducedFourThree.four_by_three_period_twenty_two_counterexample` in [ReducedFourThreeCounterexample.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeCounterexample.lean), which proves the period, the distinct phases, the cross-ratio bounds, and nonconvergence, and `BDRS.ReducedFourThree.attracting_twenty_two_cycle` in [ReducedFourThreeStability.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeStability.lean), which proves the attraction. The ball and the rational start are `BDRS.ReducedFourThree.reduced_four_three_basin` in [ReducedFourThreeBasin.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeBasin.lean) and `BDRS.ReducedFourThree.rational_start_counterexample` in [ReducedFourThreeRationalStart.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeRationalStart.lean). The [report](results/4x3/reduced_cross_ratio_twenty_two_cycle/REPORT.md) and the [verification note](lean/4x3/reduced_cross_ratio_twenty_two_cycle/VERIFICATION.md) give the details.

Ma's 36x6 cycle behaves differently: Lean proves that it has both an expanding and a contracting direction. In mean-normalized log coordinates of the BDRS state, the six-step return map fixes the state of Ma's actual run on the cycle, and its derivative there has a real eigenvalue above 2 and a positive one below 10^-8, with eigenvectors in the space of normalized states. The expanding direction establishes instability by the standard linearization argument; this is consistent with floating-point runs on Ma's matrix leaving the cycle and converging. Numerical computations indicate that the cycle is a hyperbolic saddle, although the absence of eigenvalues of modulus 1 is not formally verified. The theorem is `BDRS.Ma36.ma36_cycle_is_saddle` in [Ma36Saddle.lean](lean/36x6/saddle_six_cycle/Ma36Saddle.lean), with a [verification note](lean/36x6/saddle_six_cycle/VERIFICATION.md).

## The 3x4 counterexample

With 3 rows, BDRS fails in a very different way. The kernel is the 3x4 matrix K whose first three columns are the identity matrix with every zero replaced by e = exp(-50000/h) and whose fourth column is all ones, where h is approximately 4.68e-40 and is an exact rational number. The row marginals are r, approximately (0.0751, 0.00798, 0.917), and the column marginals are c = (r_1 - h b_1, r_2 - h b_2, r_3 - h b_3, h) with b approximately (0.512, 0.0529, 0.435), where r and b have exact rational entries that each sum to 1. All parameters are stored in the [data file](code/3x4/attracting_period_ten_forty_cycle/data/attracting_three_row_cycle.json).

There are a positive column scaling M = K diag(w) and a positive start for which the BDRS iterates are periodic from the first update with least period 10^40 and do not converge. The states of the run lie on an attracting cycle whose phases are not all equal; whether they are pairwise distinct is not proved. The cycle contracts at rate 1 - 1.3867e-35 per return, and every multiplier of the cycle has modulus at most 1 - 1.38e-35. The largest cross-ratio of M is exactly exp(100000/h), about 2^(3.08e44), so the entries cannot be represented in floating-point arithmetic.

The proof is checked by the Lean kernel without native code. A period of 10^40 cannot be followed one step at a time, so the certificate follows the orbit through long stretches on which the state moves slowly and predictably, with proved error bounds, and through the short crossings between them step by step. The theorem `BDRS.A34.three_by_four_attracting_cycle` in [A34Main.lean](lean/3x4/attracting_period_ten_forty_cycle/A34Main.lean) proves the least period, nonconvergence and attraction in the reduced row coordinates, and `BDRS.A34.three_by_four_theorem` in [A34Lift.lean](lean/3x4/attracting_period_ten_forty_cycle/A34Lift.lean) states the whole result for one input, including the bound on the multipliers and the largest cross-ratio. The [report](results/3x4/attracting_period_ten_forty_cycle/REPORT.md) and the [verification record](results/3x4/attracting_period_ten_forty_cycle/VERIFICATION.md) give the details.

## A 33x6 counterexample with cross-ratios below 2^48

The 4x3 and 3x4 matrices have huge cross-ratios, at least 2^157. A larger matrix fails with much smaller ones. For a positive 33x6 matrix M, with marginals and a start given in the [state certificate](results/33x6/attracting_low_cross_ratio_six_cycle/interval_certificate.json), the BDRS iterates are periodic from the first update with least period 6. The 6 matrix phases are pairwise distinct, so the iterates do not converge. Every cross-ratio of M is below 2^48, and the largest one is above 2^47 (numerically 2^47.41). This is far below the 4x3 and 3x4 examples, though still far above the bound of 43 under which convergence is proved. The cycle is attracting: every multiplier of the cycle has modulus at most 0.7911, and its numerical spectral radius is 0.79108. As with the 4x3 example, the failure therefore persists on an open set of data, at shape 33x6 and at every larger shape, and every cross-ratio on that set stays below 2^48. The matrix, rounded to three figures with each row scaled to largest entry 1, is listed in the [report](results/33x6/attracting_low_cross_ratio_six_cycle/REPORT.md), and the exact data are rational numbers in the certificate.

The proof follows the 4x3 proof. Interval data turned into exact integer checks give a period-6 point of the normalized BDRS state within 10^-40 of a rational centre, and Lean turns that point into an actual BDRS input. The cross-ratio bound is checked in a reduced form. For each pair of columns, the data name the rows with the largest and the smallest ratio of the two columns. The kernel then checks 2,376 integer inequalities and 36 extreme cross-ratios in place of all 39,204 cross-ratios. Attraction is proved in a rational chart of eigenvectors, in which the six-step derivative has row-sum norm at most 7911/10000. The theorem `BDRS.ThirtyThreeSix.thirty_three_by_six_theorem` in [ThirtyThreeSixTheorem.lean](lean/33x6/attracting_low_cross_ratio_six_cycle/ThirtyThreeSixTheorem.lean) states the whole result for one input: positivity and the marginals, least period 6 for both the BDRS matrices and the normalized BDRS states, 6 distinct phases, nonconvergence, attraction, the bound 0.7911 on every multiplier, and 2^47 < largest cross-ratio < 2^48. In the same file, `thirty_three_by_six_attracting_every_shape` carries the attracting counterexample to every shape with at least 33 rows and 6 columns. `thirty_three_by_six_open_failure` gives, at each such shape, an open set of data of positive measure on which every cross-ratio is below 2^48 and BDRS fails to converge. The [verification note](lean/33x6/attracting_low_cross_ratio_six_cycle/VERIFICATION.md) gives the details.

## Larger shapes

A counterexample of one shape gives a counterexample of every componentwise larger shape. A row of the matrix can be replaced by several proportional copies whose row marginals add up to the original one, and a column can be replaced in the same way, with its entry of the start repeated; BDRS on the enlarged data then performs the original updates on each copy, so the period, the distinct phases, and the nonconvergence all carry over. In Lean, `BDRS.CounterexampleLifts.periodic_counterexample_lift` in [CounterexampleLifts.lean](lean/mxn/counterexample_lifts/CounterexampleLifts.lean) proves this for every period and every pair of componentwise larger shapes, and `BDRS.ReducedFourThree.four_by_three_counterexample_for_every_m_ge_four_n_ge_three` in [ReducedFourThreeLifts.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeLifts.lean) applies it to the 4x3 example, giving a counterexample of period 22 at every shape with at least 4 rows and 3 columns.

The splits also preserve attraction. In [lean/mxn/attracting_lifts](lean/mxn/attracting_lifts), a split of an attracting cycle is again attracting, with the same period and the same contraction rate, and [AttractingSpectral.lean](lean/mxn/attracting_lifts/AttractingSpectral.lean) proves that the largest modulus of a multiplier of the cycle is unchanged (`row_split_cycle_radius`, `column_split_cycle_radius`) and that the largest cross-ratio is unchanged (`row_split_largestCrossRatio`, `column_split_largestCrossRatio`). An attracting counterexample persists on an open set of data, perturbing the matrix, both marginals and the start, and that set has positive measure (`attracting_persistence_measure`). In Lean, "attracting" is stated as an exponential bound on the powers of the derivative of the return map; this bound is proved to imply that every multiplier has modulus at most the rate, while the converse is not formalized and is not needed, since both examples prove the bound directly.

`BDRS.ReducedFourThree.theorem_A` in [ReducedFourThreeTheoremA.lean](lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeTheoremA.lean) combines these for the 4x3 example: at every shape with at least 4 rows and 3 columns there is an open set of data, of positive measure, on which every cross-ratio is below 2^158 and the BDRS matrices approach 22 distinct limits and never converge. `BDRS.A34.three_by_four_theorem_A` in [A34Lift.lean](lean/3x4/attracting_period_ten_forty_cycle/A34Lift.lean) does the same for the 3x4 example at every shape with at least 3 rows and 4 columns, with limits that are not all equal. Theorem A combines the two. The [verification note](lean/mxn/attracting_lifts/VERIFICATION.md) gives the details.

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
| Theorems A and B | [lean/general/main_theorems](lean/general/main_theorems) | [lean/general/main_theorems/VERIFICATION.md](lean/general/main_theorems/VERIFICATION.md) |
| 2 columns | [lean/mx2/implicit_energy_extension](lean/mx2/implicit_energy_extension) | [proofs/mx2/implicit_energy_extension](proofs/mx2/implicit_energy_extension) |
| 2 rows | [lean/2xn/global_arc_reflection](lean/2xn/global_arc_reflection) | [proofs/2xn/global_arc_reflection](proofs/2xn/global_arc_reflection) |
| Cross-ratio at most 43 | [lean/general/cross_ratio_43_convergence](lean/general/cross_ratio_43_convergence) | [proofs/general/cross_ratio_43_convergence](proofs/general/cross_ratio_43_convergence) |
| 4x3 counterexample | [lean/4x3/reduced_cross_ratio_twenty_two_cycle](lean/4x3/reduced_cross_ratio_twenty_two_cycle) | [results/4x3/reduced_cross_ratio_twenty_two_cycle](results/4x3/reduced_cross_ratio_twenty_two_cycle) |
| 3x4 counterexample | [lean/3x4/attracting_period_ten_forty_cycle](lean/3x4/attracting_period_ten_forty_cycle) | [results/3x4/attracting_period_ten_forty_cycle](results/3x4/attracting_period_ten_forty_cycle) |
| Larger shapes, multipliers, positive measure | [lean/mxn/counterexample_lifts](lean/mxn/counterexample_lifts), [lean/mxn/attracting_lifts](lean/mxn/attracting_lifts) (including [AttractingSpectral.lean](lean/mxn/attracting_lifts/AttractingSpectral.lean)) | [lean/mxn/attracting_lifts/VERIFICATION.md](lean/mxn/attracting_lifts/VERIFICATION.md) |
| 33x6 counterexample with cross-ratios below 2^48 | [lean/33x6/attracting_low_cross_ratio_six_cycle](lean/33x6/attracting_low_cross_ratio_six_cycle) | [results/33x6/attracting_low_cross_ratio_six_cycle](results/33x6/attracting_low_cross_ratio_six_cycle) |
| 36x6 expanding and contracting directions | [lean/36x6/saddle_six_cycle](lean/36x6/saddle_six_cycle) | [lean/36x6/saddle_six_cycle/VERIFICATION.md](lean/36x6/saddle_six_cycle/VERIFICATION.md) |

The other directories hold the rest of the research record, including other certified counterexamples, results that rule out particular cycles, and the audits of each result.

## Checking the proofs

The Lean proofs are checked one module at a time with Lean 4.35.0 (pinned in [lean-toolchain](lean-toolchain)) against a built Mathlib project, using Mathlib commit `56a005855ea17e0b0958f73ec801ae140b0a1679`. Set `BDRS_MATHLIB_PROJECT` to that project (by default `.lean` in the repository root) and, if Lean is not in its `.tools` directory, `BDRS_LEAN_BIN` to the Lean binary; the compiled modules are written under `.work/lean`. From the repository root, the convergence theorems, the counterexamples, the lifts, and the expanding and contracting directions of Ma's cycle are checked by

```sh
bash code/mx2/implicit_energy_extension/check_lean.sh
bash code/2xn/global_arc_reflection/check_chord_lean.sh
bash code/general/cross_ratio_43_convergence/check_lean.sh
bash code/4x3/reduced_cross_ratio_twenty_two_cycle/check_lean.sh
bash code/mxn/attracting_lifts/check_lean.sh
bash code/3x4/attracting_period_ten_forty_cycle/check_lean.sh
bash code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh
bash code/36x6/saddle_six_cycle/check_lean.sh
bash code/33x6/attracting_low_cross_ratio_six_cycle/check_lean.sh
```

and everything that Theorems A and B depend on, followed by the two theorems themselves, is checked in one empty build directory by

```sh
bash code/general/main_theorems/check_lean.sh
```

The cross-ratio check runs at most nine Lean processes at once (pass another number as its argument to change this), each using at most about 2.3 GB, and takes about 26 CPU-hours. The 3x4 check takes about 15 minutes and runs at most four processes at once, using about 32 GB in total. The 3x4 lift check also builds the 4x3 chain and the lifts and takes about 35 minutes, with the same peak. The 33x6 check builds its 67 modules, generic ones included, in about 8 minutes, one process at a time with a peak of about 5.2 GB. The check of Theorems A and B runs all of these stages one after another and takes about 4 hours. The other checks run one process at a time. The lift checks and the check of Theorems A and B stop on any `sorry` and on any axiom other than `propext`, `Classical.choice`, and `Quot.sound`.

`bash code/4x3/reduced_cross_ratio_twenty_two_cycle/check.sh` replays the interval certificate of the 4x3 counterexample independently of Lean, in Python with mpmath.

## Verification status

Independent rebuilds cover the 2-row proof (twice, each from an empty cache), the 2-column proof, and the 2026-12-04 versions of the 4x3 proof and of the lifting and persistence results. Codex also rebuilt all 67 modules for the 33x6 counterexample from an empty build directory, including the current shared attracting-lift modules. [33x6 verification record](lean/33x6/attracting_low_cross_ratio_six_cycle/VERIFICATION.md#independent-rebuild)

The cross-ratio theorem, the 36x6 saddle, the 3x4 counterexample and its lifts, the later 4x3-specific lifting results, and Theorems A and B have so far been built only by their authors. The dates and resource use of each build are recorded in the verification notes.
