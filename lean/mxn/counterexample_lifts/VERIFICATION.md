# Lean verification of counterexample lifts to larger shapes

A counterexample is positive input data, probability row and column marginals, and a positive auxiliary start for which the original BDRS matrix sequence does not converge; the predicate `IsCounterexample` states exactly this. A periodic counterexample of period `p`, stated by `IsPeriodicCounterexample p`, also has a matrix sequence that repeats with period `p` from iteration one, `p` distinct phases, and no smaller positive tail period. Both predicates refer to the original iteration `bdrsStep` from the original input and start, with no normalization or reduced model. [Predicates and theorems](CounterexampleLifts.lean)

The column lift replaces each column by positive proportional copies whose weights add up to one, splits its marginal in the same proportions, and repeats its entry of the start. The theorems `column_split_counterexample` and `column_split_periodic_counterexample` prove that the lifted data are again a counterexample, with the same least period and the same number of distinct phases. They apply the matrix-sequence identity and the convergence equivalence already proved for column copies. [Column copies](../positive_column_splitting/PositiveColumnSplit.lean)

The row lift replaces each row by equal copies and divides its marginal equally among them. The theorems `row_split_counterexample` and `row_split_periodic_counterexample` prove the same conclusions for rows, using the tail-equality and convergence equivalences proved for grouped rows. [Grouped rows](../row_direction_reduction/GroupedRowsOriginal.lean) · [Row copies](../../general/positive_row_splitting/PositiveRowSplit.lean)

The theorems `counterexample_lift` and `periodic_counterexample_lift` combine the two lifts. Given a counterexample of shape `m×n`, they produce one of every shape `m'×n'` with `m≤m'` and `n≤n'`, copying the first row and the first column for the extra rows and columns. The lifted matrices have repeated row and column directions.

Build the module after `ColumnFailureLift.lean` from the repository root.

    bash code/5x4/check_lean.sh lean/mxn/counterexample_lifts/CounterexampleLifts.lean

All four combined and periodic theorems list `propext`, `Classical.choice`, and `Quot.sound` as their axiom dependencies.
