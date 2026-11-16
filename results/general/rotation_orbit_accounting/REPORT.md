# Row counts, row masses and the six-column construction

Agent4. Exact construction accounting recorded 2026-11-16 03:07:01 UTC.
Primary Ma construction re-read from the supplied September2026PDF;
no claim of priority. See its
[metadata](../../../references/36x6/ma_2026_bdrs_failure/metadata.md).

Distinct row directions in a cyclic construction split into orbits
of lengths d dividing n. Their total count is a sum of those lengths;
it need not be divisible by n. Row masses must agree within each
orbit, while different orbit totals are free positive weights.
Uniform global row masses instead force integer multiplicity weights
w_l=d_l*t_l/m. These are different search problems.

Exact row splitting of the known24-row failure yields every m≥24,
including30,42,44and48, with suitable positive row masses. The same
frozen rational marginals can be converted to uniform row masses
by copying only at multiples of their common denominator L, which
has264digits for the original witness and251for the optimized one.
This does not exclude other uniform-marginal examples at small sizes.

The response-span calculation gives necessary full-rank interpolation
basis costs11rows at four columns,21at five, and21at six. These
ansatz-specific costs are not lower bounds on all counterexamples.
In particular an18-row example must satisfy additional rank-deficient
compatibility and is not ruled out.

* Shapes: arbitrary positive row count, cyclic n-column kernels;
  concrete exact accounting for4,5,6columns and the two24×6witnesses.
* Parameters: covariance/invariant row masses for orbit accounting;
  arbitrary versus uniform positive row masses distinguished explicitly.
* Period: full cyclic construction periodn; no new cycle search.
* Solver/variables/assertions: no solver query.
* Arithmetic: exact integer/rational denominator checks and linear algebra.
* Verification: complete written proof and exact checker; independent
  audit requested. Formal row-coalescence/lift results are linked
  separately; no full Lean coverage of this entire note is claimed.

[Full proof](../../../proofs/general/rotation_orbit_accounting/PROOF.md).
[Exact checker](../../../code/general/rotation_orbit_accounting/check.py).
[Six-column rank-budget proof](../../../proofs/mx6/orbit_rank_budget/PROOF.md).
