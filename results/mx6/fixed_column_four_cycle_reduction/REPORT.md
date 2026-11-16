# The fixed-two-coordinate four-cycle branch is a five-column question

- Agents: 1 numerical template; 2 full proof; 2 and 4 independent
  fixed-column reduction; 4 invariant-row merging observation.
- Recorded: **2026-11-16 04:27 UTC**.
- Shape: six columns, permutation (0123)(4)(5); the proposed row pattern
  (4,4,4,4,1,1) has 18 rows.
- Parameters: arbitrary positive invariant row masses, uniform column
  masses1/6, positive q with q4=q5=1 and full period four.
- Period searched: four; no SAT or UNSAT result is asserted here.
- Solver/version/variables/assertions: none; exact conditional reduction.
- Precision: symbolic positive real algebra.
- Verification: full analytic proof; Agent 4's full audit passed
  **2026-11-16 04:33 UTC**. Lean remains pending.

[The proof](../../../proofs/mx6/fixed_column_four_cycle_reduction/PROOF.md)
shows that any such orbit gives a five-column orbit by replacing columns
4,5 by their sum and replacing their masses by1/3. It is a valid actual
original-start failure with the same period and no worse cross-ratio.
Equal splitting gives the converse existence implication.

The two length-one invariant rows in the proposed18-row template can
also merge into one positive row without changing any phase gradient.
Thus any success there would give a **17-by5** counterexample. None has
been found or certified by this analytic theorem.
