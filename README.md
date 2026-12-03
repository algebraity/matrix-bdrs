# matrix-bdrs

The Bregman Douglas-Rachford splitting method (BDRS) is an operator splitting method for optimal transport, and with zero transport cost it becomes a matrix scaling algorithm that differs from Sinkhorn's algorithm only in rescaling the current iterate instead of the original matrix. As a matrix scaling algorithm, BDRS is known to converge for every positive matrix whose cross-ratios are all below 7 + 4 sqrt(3), or about 13.93, and it is known to cycle forever on a positive 36x6 matrix. This repository works in the gap between those two results and contains complete Lean proofs of three new ones: BDRS converges for every positive matrix with two rows, it converges for every positive matrix with two columns, and it fails on a positive 5x4 matrix whose failure is stable under perturbation. [PROBLEM.md](PROBLEM.md) states the algorithm, the published results, and the open questions in full.

## The shape map

✅ means BDRS converges for every positive matrix of that shape, for all positive marginals with equal sums and all positive starts; ❌ means a counterexample of that shape has a complete Lean proof; ❔ means open.

| Rows \ Columns | 2 | 3 | 4 | 5 | 6 | 7+ |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| 3 | ✅ | ❔ | ❔ | ❔ | ❔ | ❔ |
| 4 | ✅ | ❔ | ❔ | ❔ | ❔ | ❔ |
| 5 | ✅ | ❔ | ❌ | ❌ | ❌ | ❌ |
| 6 | ✅ | ❔ | ❌ | ❌ | ❌ | ❌ |
| 7 | ✅ | ❔ | ❌ | ❌ | ❌ | ❌ |
| 8+ | ✅ | ❔ | ❌ | ❌ | ❌ | ❌ |

The first two rows and the first column follow from the two convergence theorems below, and the red region from the 5x4 counterexample, carried to every shape with at least 5 rows and 4 columns. Every open shape has at least 3 rows and 3 columns and either fewer than 5 rows or fewer than 4 columns.

## Convergence with two rows or two columns

With two columns, the state of BDRS reduces to one number, and one Sinkhorn step becomes an increasing scalar map with slope less than one. The recurrence then reads as a ball rolling in a convex potential, and its energy decreases by a fixed fraction at every step. The theorem is `BDRS.TwoColumn.two_column_bdrs_converges` in [MatrixBridge.lean](lean/mx2/implicit_energy_extension/MatrixBridge.lean), with the [written proof](proofs/mx2/implicit_energy_extension/PROOF.md) and a [verification note](lean/mx2/implicit_energy_extension/VERIFICATION.md) explaining how the formal statement matches the claim.

With two rows, the state again reduces to one number, but the energy of the two-column proof is no longer decreasing. The proof instead places the columns on a curve of unit speed and builds an energy from chords of that curve, which strictly decreases at every state that is not fixed, and compactness then gives convergence from every start, including aperiodic ones. The theorem is `BDRS.GlobalArc.original_two_row_converges` in [OriginalTwoRowConvergence.lean](lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean), with the [written proof](proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md) and a [verification note](proofs/2xn/global_arc_reflection/CHORD_VERIFICATION.md).

Both theorems concern the actual BDRS updates for an arbitrary positive matrix, positive marginals with equal sums, and a positive start, and both conclude that the iterates converge to a diagonal scaling of the matrix with the prescribed row and column sums.

## The 5x4 counterexample

The positive 5x4 matrix below, with the marginals and start given after it, makes the BDRS iterates enter a cycle of least period ten after the first update, with ten distinct matrix phases, so the algorithm never converges. The cycle is attracting: the derivative of the ten-step return map has spectral radius below 0.971, and the return map is a contraction on a neighbourhood of the cycle, so every nearby start is drawn into the cycle. Since the cycle is hyperbolic, it also persists under small changes to the matrix and marginals, so BDRS fails on an open set of inputs and starts; Lean proves the attraction, and this last step is the standard persistence argument. The largest cross-ratio of the matrix lies strictly between 2^234 and 2^235, far above the bound of about 13.93 under which convergence is known.

The table shows the matrix with each row scaled to have largest entry 1, together with the row marginals r:

| Row | Column 1 | Column 2 | Column 3 | Column 4 | r |
| :-: | --: | --: | --: | --: | --: |
| 1 | 3.05e-12 | 4.30e-6 | 5.90e-22 | 1 | 0.999965 |
| 2 | 7.29e-6 | 1.72e-12 | 1 | 1.94e-15 | 3.51e-5 |
| 3 | 0.368 | 1.10e-17 | 1 | 4.41e-50 | 8.17e-10 |
| 4 | 2.23e-29 | 1 | 1.94e-41 | 3.93e-62 | 4.28e-9 |
| 5 | 1 | 1.15e-42 | 8.69e-13 | 6.87e-56 | 3.00e-22 |

The column marginals are c = (8.80e-12, 4.30e-6, 2.24e-7, 0.999995), and the start is v = (4.49e25, 1.00, 6.51e9, 1), all to three significant figures. The exact data are a matrix with rational entries, exact rational marginals, and an enclosure of the periodic point, stored in the [certificate](results/5x4/attracting_ten_cycle/interval_certificate.json).

The proof is computer-assisted. Interval arithmetic with directed rounding proves that a period-ten point exists in a small box and that its phases are distinct, and Lean turns that point into an actual BDRS input. The theorem `BDRS.RefinedFiveFour.refined_five_by_four_counterexample` in [RefinedFiveFourCounterexample.lean](lean/5x4/attracting_ten_cycle/RefinedFiveFourCounterexample.lean) proves the period, the distinct phases, the cross-ratio bounds, and nonconvergence, and `BDRS.RefinedFiveFour.attracting_ten_cycle` in [RefinedFiveFourStability.lean](lean/5x4/attracting_ten_cycle/RefinedFiveFourStability.lean) proves the attraction. The [report](results/5x4/attracting_ten_cycle/REPORT.md) and the [verification note](lean/5x4/attracting_ten_cycle/VERIFICATION.md) give the details.

## Larger shapes

A counterexample of one shape gives a counterexample of every larger shape. A row of the matrix can be replaced by several proportional copies whose row marginals add up to the original one, and a column can be replaced in the same way, with its entry of the start repeated; BDRS on the enlarged data then performs the original updates on each copy, so the period, the distinct phases, and the nonconvergence all carry over. In Lean, `BDRS.CounterexampleLifts.periodic_counterexample_lift` in [CounterexampleLifts.lean](lean/mxn/counterexample_lifts/CounterexampleLifts.lean) proves this for every period and every pair of larger shapes, and `BDRS.RefinedFiveFour.refined_counterexample_for_every_m_ge_five_n_ge_four` in [RefinedFiveFourLifts.lean](lean/5x4/attracting_ten_cycle/RefinedFiveFourLifts.lean) applies it to the 5x4 example, giving a counterexample of period ten at every shape with at least 5 rows and 4 columns.

## Repository map

The repository is organized by role and then by shape: `code`, `proofs`, `lean`, and `results` each have one subdirectory per matrix shape (such as `2xn`, `mx2`, `5x4`, or `mxn` for statements about every shape), and within a shape one subdirectory per line of work, with the same name in every role, so that a result can be traced from its report to its written proof and its formalization.

| Path | Contents |
| :-- | :-- |
| [PROBLEM.md](PROBLEM.md) | The algorithm, the published results, and the open questions |
| [PROCESS.md](PROCESS.md) | The roles of the AI agent team that produced the results, and its rules of evidence |
| `code/` | Search, certification, and replay scripts, and the scripts that build the Lean proofs |
| `proofs/` | Written analytic proofs |
| `lean/` | Lean formalizations, each with a verification note on how the statement matches the claim |
| `results/` | Reports, certificates, and audits for each result |
| `results/general/provenance/` | Timestamped logs of the work of every agent and every prompt from the author |
| `references/`, `resources/` | Literature notes and the two papers this work starts from |

The results above live in these places:

| Result | Lean | Written proof or report |
| :-- | :-- | :-- |
| Two columns | [lean/mx2/implicit_energy_extension](lean/mx2/implicit_energy_extension) | [proofs/mx2/implicit_energy_extension](proofs/mx2/implicit_energy_extension) |
| Two rows | [lean/2xn/global_arc_reflection](lean/2xn/global_arc_reflection) | [proofs/2xn/global_arc_reflection](proofs/2xn/global_arc_reflection) |
| 5x4 counterexample | [lean/5x4/attracting_ten_cycle](lean/5x4/attracting_ten_cycle) | [results/5x4/attracting_ten_cycle](results/5x4/attracting_ten_cycle) |
| Larger shapes | [lean/mxn/counterexample_lifts](lean/mxn/counterexample_lifts) | This README |

The other directories hold the rest of the research record, including other certified counterexamples, results that rule out particular cycles, and the audits of each result.

## Checking the proofs

The Lean proofs are checked one module at a time with Lean 4.35.0 against a built Mathlib project. Set `BDRS_MATHLIB_PROJECT` to that project and, if Lean is not in its `.tools` directory, `BDRS_LEAN_BIN` to the Lean binary; the compiled modules are written to `.work/lean`. From the repository root, the convergence theorems and the counterexample are checked by

```sh
bash code/mx2/implicit_energy_extension/check_lean.sh
bash code/2xn/global_arc_reflection/check_chord_lean.sh
bash code/5x4/check_lean.sh
```

and `bash code/5x4/attracting_ten_cycle/check.sh` replays the interval certificate of the counterexample independently of Lean, in Python with mpmath.
