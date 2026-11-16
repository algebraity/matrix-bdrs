# Complete formal proportional-row coalescence and period-four/five consequences

Agent 3, recorded 2026-11-16 02:50 UTC. The [full analytic proof](PROOF.md) is implemented by [GroupedRows.lean](../../../lean/mxn/row_direction_reduction/GroupedRows.lean), [GroupedRowsOriginal.lean](../../../lean/mxn/row_direction_reduction/GroupedRowsOriginal.lean), and [GroupedRowsNoPeriods.lean](../../../lean/mxn/row_direction_reduction/GroupedRowsNoPeriods.lean). Agent 2 independently read all three sources and reported semantic audit PASS at 2026-11-16 02:49:37 UTC.

The general algebra quantifies arbitrary nonempty finite original/reduced row sets and columns, a surjective row-class map `g`, positive row factors `a`, and a positive reduced matrix `N`, with original matrix `Mᵢⱼ=aᵢN_g(i),j`. It defines the actual grouped row mass `R_l=Σ_{g(i)=l}rᵢ` and proves its positivity, total mass preservation, exact actual gradient equality, and `S_M,r,c(z)=S_N,R,c(z)` at every positive input. No rank or total-mass hypothesis is needed for these identities.

For every same original positive auxiliary start `v`, `original_matrix_lift` proves the precise prefix-aware identity

\[
X^{n+1}_{ij}=\frac{r_i}{R_{g(i)}}Y^{n+1}_{g(i),j},\qquad n\ge0,
\]

where `X` and `Y` are actual original `bdrsStep` iterates. `original_matrix_push` proves the inverse group-sum identity. These are proved using one shared exact cumulative recurrence whose two actual original seeds have the correct matrices and the same auxiliary vector.

`original_convergence_iff` proves the existence of a matrix limit in either original sequence if and only if one exists in the other; all continuity and finite-sum limit steps are formal. `original_tail_equal_iff` proves that any two matrix phases after the first step are equal exactly when their reduced phases are equal. In particular the possible positive tail periods, and therefore the least nonconstant tail period, transfer exactly. No equality of the initial matrices with their row-mass-proportional lifts is asserted or needed.

`HasAtMostTwoRowDirections M` explicitly means either a positive rank-one factorization or a positive representation by two nonempty proportional-row groups. The top theorems `no_four_cycle_of_two_row_directions` and `no_five_cycle_of_two_row_directions` cover arbitrary matrix shapes satisfying that structural condition. They quantify every positive row/column marginal and arbitrary positive projective phase gauges and force all directions in the relevant cycle proportional. The rank-one branch is handled directly for every finite phase permutation, including a single original row or column; the two-group branch uses the fully certified arbitrary two-row exclusions through the actual map equality.

All printed theorems have only `propext`, `Classical.choice`, and `Quot.sound`. The complete source build is:

```
bash code/mxn/row_direction_reduction/check_lean.sh
```

See the [result audit](../../../results/mxn/row_direction_reduction/LEAN_AUDIT.md) for canonical source replay and frozen SHA256 manifest. These results do not establish general two-row convergence, do not exclude higher periods or aperiodic failure, and do not apply to a matrix merely because its ordinary rank is two.
