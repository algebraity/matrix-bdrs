# matrix-bdrs

The Bregman Douglas-Rachford splitting method (BDRS), used as a matrix scaling algorithm, is known to converge for every positive matrix whose cross-ratios are all below 7+4√3 and to cycle forever on a strictly positive 36×6 matrix, and this project works in the gap between those two results. It asks where exactly BDRS can fail, measured by the shape of the matrix, the size of its cross-ratios, and the robustness of a failure to perturbations; [PROBLEM.md](PROBLEM.md) states the algorithm, the known results, the open questions and the current research status. The search is run by a four-agent team described in [PROCESS.md](PROCESS.md), and the repository is laid out around those roles: Agent 1 runs the SMT and interval searches for periodic orbits, with verification scripts in `code` and every SAT or UNSAT report in `results`; Agent 2 writes analytic proofs in `proofs`; Agent 3 formalizes each proof in `lean` and explains why the machine-checked statement matches the claim; and Agent 4 records the literature in `references`, with the two source papers kept in `resources`. Each of these directories is split into one subdirectory per matrix size studied (for example `2xn`, `7x6` or `mx2`), with matching names across `proofs`, `lean` and `results` so that a result can be traced from its report to its proof and its formalization. Every successful search ends in one of two ways: a certified periodic orbit, which shows that BDRS fails on some matrix of that shape, or a certificate that feeds into a proof of convergence.

## The shape map

✅ means BDRS converges for every positive matrix of that shape, for all positive marginals and starts; ❌ means a counterexample of that shape has a complete Lean proof; ❔ means open.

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

### At most two rows or columns

Every positive matrix with at most two rows or at most two columns converges for all positive equal-total marginals and positive starts. The two-row theorem is `BDRS.GlobalArc.original_two_row_converges` in [OriginalTwoRowConvergence.lean](lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean); its [proof and verification](results/2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md) use a strictly decreasing chord energy and compactness to cover periodic and aperiodic histories. The [two-column theorem](lean/mx2/implicit_energy_extension/VERIFICATION.md) is independent.

### Six columns, seven rows

The [7×6 example](results/7x6/compact_state_six_cycle/REPORT.md) has uniform column marginals c = 1/6, rank six and seven pairwise nonproportional rows. Its theorem is `BDRS.CompactSeven.seven_by_six_counterexample` in [CompactSevenCounterexample.lean](lean/7x6/compact_state_six_cycle/CompactSevenCounterexample.lean), and its exact K, r and root enclosure are in the [state certificate](results/7x6/compact_state_six_cycle/interval_certificate.json). The start is v ≈ (1.35e8, 1.64e15, 1.71e15, 1.6, 1.02, 1).

| Row | Column 1 | Column 2 | Column 3 | Column 4 | Column 5 | Column 6 | r |
| :-: | --: | --: | --: | --: | --: | --: | --: |
| 1 | 5.35e-18 | 1.99e-29 | 6.20e-31 | 7.18e-59 | 3.44e-15 | 1 | 5.53e-16 |
| 2 | 3.27e5 | 2.16e-15 | 9.64e-31 | 1.25e-46 | 5.21e-25 | 4.92e-12 | 6.93e-7 |
| 3 | 3.22e-20 | 21.1 | 2.96e-46 | 8.99e-62 | 1.64e-44 | 9.92e-47 | 2.85e-15 |
| 4 | 2.98e-20 | 4.17e-5 | 8.99e-5 | 8.40e-20 | 1.22e-21 | 9.15e-23 | 0.294 |
| 5 | 2.12e-23 | 4.94e-28 | 3.00e-9 | 9.53e-9 | 6.93e-26 | 7.53e-25 | 8.97e-17 |
| 6 | 1.21e-8 | 3.24e-17 | 1.72e-22 | 2.40e-29 | 0.995 | 0.995 | 0.0746 |
| 7 | 6.34e-6 | 21.1 | 1.82e-29 | 1.09e-44 | 9.33e-23 | 8.77e-17 | 0.632 |

### Five columns, seven rows

The [7×5 example](results/7x5/compact_state_six_cycle/REPORT.md) has column marginals c ≈ (4.81e-253, 2.37e-175, 1.49e-234, 1.00, 4.78e-57), rank five and seven pairwise nonproportional rows. Its theorem is `BDRS.CompactSevenFive.seven_by_five_counterexample` in [CompactSevenFiveCounterexample.lean](lean/7x5/compact_state_six_cycle/CompactSevenFiveCounterexample.lean), and its exact data are in the [state certificate](results/7x5/compact_state_six_cycle/interval_certificate.json). The start is v ≈ (770, 6.48e107, 5.72e483, 4.39e84, 1).

| Row | Column 1 | Column 2 | Column 3 | Column 4 | Column 5 | r |
| :-: | --: | --: | --: | --: | --: | --: |
| 1 | 8.27e-199 | 2.11e-169 | 2.65e-844 | 1.17e-103 | 1.00 | 1.78e-152 |
| 2 | 1.00 | 2.22e-376 | 1.01e-588 | 6.86e-593 | 2.24e-430 | 6.87e-208 |
| 3 | 7.26e-812 | 1.98e-318 | 1.00 | 2.90e-546 | 7.26e-812 | 5.66e-381 |
| 4 | 9.44e-336 | 8.88e-1048 | 1.49e-234 | 1.00 | 1.46e-171 | 8.16e-3 |
| 5 | 6.54e-219 | 1.00 | 2.49e-664 | 2.50e-664 | 4.47e-663 | 4.65e-212 |
| 6 | 1.77e-294 | 6.02e-114 | 1.00 | 1.18e-305 | 2.09e-474 | 1.72e-176 |
| 7 | 1.54e-245 | 7.60e-168 | 2.19e-230 | 1.00 | 1.53e-49 | 0.992 |

### Five columns, eight rows

The [8×5 example](results/8x5/compact_state_six_cycle/REPORT.md) has uniform column marginals c = 1/5, rank five and eight pairwise nonproportional rows. Its theorem is `BDRS.CompactEightFive.eight_by_five_counterexample` in [CompactEightFiveCounterexample.lean](lean/8x5/compact_state_six_cycle/CompactEightFiveCounterexample.lean), and its exact data are in the [state certificate](results/8x5/compact_state_six_cycle/interval_certificate.json). The start is v ≈ (1.50e19, 1.74e25, 9.21e43, 7.66e8, 1).

| Row | Column 1 | Column 2 | Column 3 | Column 4 | Column 5 | r |
| :-: | --: | --: | --: | --: | --: | --: |
| 1 | 1.39e-21 | 1.31e-27 | 2.90e-46 | 4.96e-30 | 1 | 2.16e-22 |
| 2 | 2.28e25 | 8.26e-29 | 9.89e-41 | 2.82e-56 | 3.52e-61 | 7.63e-31 |
| 3 | 1.93e-30 | 2.06e-4 | 3.51e15 | 7.42e-43 | 7.30e-51 | 5.56e-21 |
| 4 | 6.70e-5 | 7.24e-6 | 7650 | 2.63e4 | 1.22e-19 | 3.36e-8 |
| 5 | 2.28e25 | 66.9 | 5.01e-18 | 3.12e-31 | 4.08e-17 | 5.31e-5 |
| 6 | 1.89e11 | 2.49e24 | 7.29e-23 | 2.09e-34 | 1.31e-37 | 1.10e-10 |
| 7 | 2.92e8 | 1.19e14 | 3.51e15 | 1.65e-27 | 1.67e-33 | 3.53e-3 |
| 8 | 1 | 0.992 | 0.237 | 2.24e-8 | 1 | 0.996 |

### Four columns, five rows

The refined 5×4 example has an attracting cycle of least period ten. Its largest cross-ratio is about 2^234.4955, and Lean verifies that it lies strictly between 2^234 and 2^235. Lean also proves ten distinct matrix phases, nonconvergence from a positive start, and a locally contracting ten-step return with spectral radius below 0.971. [Report](results/5x4/attracting_ten_cycle/REPORT.md) · [Counterexample theorem](lean/5x4/attracting_ten_cycle/RefinedFiveFourCounterexample.lean) · [Attraction theorem](lean/5x4/attracting_ten_cycle/RefinedFiveFourStability.lean)

The column marginals are c ≈ (8.80e-12, 4.30e-6, 2.24e-7, 0.999995). The auxiliary start is v ≈ (4.49e25, 1.00, 6.51e9, 1). The table shows the input matrix with each row scaled to maximum one. [Exact kernel, marginals and root enclosure](results/5x4/attracting_ten_cycle/interval_certificate.json)

| Row | Column 1 | Column 2 | Column 3 | Column 4 | r |
| :-: | --: | --: | --: | --: | --: |
| 1 | 3.05e-12 | 4.30e-6 | 5.90e-22 | 1 | 0.999965 |
| 2 | 7.29e-6 | 1.72e-12 | 1 | 1.94e-15 | 3.51e-5 |
| 3 | 0.368 | 1.10e-17 | 1 | 4.41e-50 | 8.17e-10 |
| 4 | 2.23e-29 | 1 | 1.94e-41 | 3.93e-62 | 4.28e-9 |
| 5 | 1 | 1.15e-42 | 8.69e-13 | 6.87e-56 | 3.00e-22 |

This example refines the team's earlier attracting 5×4 six-cycle. A minimax linear program over tropical itineraries supplied lower-contrast seeds. Repeating selected phases and continuing the smooth shooting equations produced the ten-cycle, with a cross-ratio about 271 decimal orders smaller. [Team discovery](results/5x4/attracting_six_cycle/REPORT.md) · [How the reduction was done](results/5x4/attracting_ten_cycle/REPORT.md#how-the-reduction-was-done)

### Carrying the examples to larger shapes

A row of M with marginal rᵢ can be split into several proportional copies αₐ·(row i) with marginals αₐ·rᵢ, where the positive weights αₐ sum to one. A column can be split in the same way into copies βₐ·(column j) with marginals βₐ·cⱼ, with the start v copied onto the new columns. BDRS on the enlarged matrix then performs exactly the original updates on each copy, and adding the copies back together recovers the original iterates, so the six distinct phases, the least period six and the nonconvergence all carry over. Splitting rows of the 7×6 example gives a counterexample at every m×6 with m ≥ 7, still with uniform column marginals, and splitting its columns as well gives every shape with m ≥ 7 and n ≥ 6; the 8×5 example gives every shape with m ≥ 8 and n ≥ 5 in the same way. These [splitting lifts](results/mxn/positive_column_splitting/REPORT.md) have complete Lean proofs for both families. The [earlier 5×4 six-cycle also has Lean-checked subdivision lifts](lean/5x4/continuation_six_cycle/ContinuationFiveFourLifts.lean) to every shape with m ≥ 5 and n ≥ 4. The enlarged matrices use suitable positive marginals rather than arbitrary prescribed ones, and their copied rows and columns are proportional to the originals; a separate [conic extension](results/mxn/conic_distinct_row_extensions/REPORT.md) keeps every row direction distinct, with an analytic proof whose Lean formalization is pending.
