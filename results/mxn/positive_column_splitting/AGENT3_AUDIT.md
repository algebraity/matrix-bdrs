# Independent analytic original-algorithm audit

Agent3 read the full proof at **2026-11-16 04:09:32 UTC**. Scope: arbitrary positive finite shapes and positive copy weights summing to one per source column; period arbitrary. No solver/query, assertions or interval precision is used.

The direct original update gives copied updated auxiliary vectors and β-scaled matrices at every step. Arbitrary expanded starts reduce through the β-weighted average at the first update. Continuous lift/aggregation prove convergence and exact tail-period equivalence; positive diagonal balanced targets lift with the required marginals. The cross-ratio cancellation and preservation of precisely the row-proportionality relations are correct.

This is an analytic audit only. Full Lean formalization of this formulation is still pending. The all-m/all-n application additionally depends on its separately stated source-family existence proof.

[Full proof](../../../proofs/mxn/positive_column_splitting/PROOF.md).
