# Audited polynomial models for four moving and one fixed coordinate

- Agent: 2; model audit **2026-11-16 04:53–04:57 UTC**.
- Shape: five columns; four-phase action (0123)(4); arbitrary row count.
- Marginal: (1/6,1/6,1/6,1/6,1/3).
- Exact profile batch: moving exponent vectors
  (14,13,0,9), (14,13,0,8), (14,13,0,10), (14,12,0,9),
  (15,13,0,9), (13,12,0,9), (15,14,0,9), fixed exponent zero.
- Finite-filter check: exact Fraction/integer arithmetic,
  **04:53:01.280603–04:53:01.283968 UTC**, all pass.
- Solver variables/assertions: no query run by Agent2. The covariant
  model has five dual features and 70 quartic monomial rows; its weak
  centered version has four free variables. The existing general model
  has 17 features and the same 70 quartic monomials.
- Verification: full analytic model proof; Agent 4's independent full
  audit passed **2026-11-16 05:03 UTC**. Specialized Lean interface
  pending. No SAT/UNSAT orbit claim from this model alone.

[The proof](../../../proofs/5columns/partial_rotation_separator_model/PROOF.md)
shows that every arbitrary positive matrix realizing the full rotating
orbit can be symmetrized by averaging its rows over the four rotations.
Thus the smaller single-phase row-orbit separator excludes arbitrary
kernels and all row counts, when an actual exact separator is found.
Individual feature coefficients may be zero; each coefficient-row sum
is positive. Weak certificates require a nonzero polynomial, not merely
a nonzero dual vector.

The [exact batch margins](profiles.json) establish only the tested
necessary data. Scratch inputs compatible with the current general
tool are `.work/agent2-p4-merged5/profile0.json` through `profile6.json`.
The coefficient solver's failure, UNSAT or timeout is not matrix
feasibility. The six-column fixed-two-coordinate branch is equivalent
to this five-column question by exact orbit merging.

Profile2 was subsequently excluded by an
[exact degree-five weak certificate](../partial_rotation_polynomial_separator/REPORT.md).
Passing the finite filters consequently does not establish actual
positive-row representability.
