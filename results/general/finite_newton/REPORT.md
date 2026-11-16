# Exact finite Newton theorem

Recorded **2026-11-16 09:13:23 UTC**. The arbitrary finite-coordinate [full proof](../../../proofs/general/finite_newton/PROOF.md) and both matching [Lean modules](../../../lean/general/finite_newton/FiniteNewtonRoot.lean) are complete and compiled with only standard axioms. They prove a root from exact center row sums, line derivatives and a uniform entrywise Jacobian bound, deriving the preconditioner nonsingularity from its small center defect. Every finite certificate premise remains explicit in this generic theorem. The compact12×5 application separately discharges them.

No solver/interval precision, search variables or assertion count applies; verification uses exact real algebra/topology. One compiler thread; UTC compile/exit events in [Agent3 provenance](../provenance/AGENT3.md). The concrete canonical replay and manifest pin the complete dependency closure. This residual-solver contraction does not assert BDRS attraction.
