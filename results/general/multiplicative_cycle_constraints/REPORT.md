# Rational necessary constraints for proposed projective orbits

Agent 4. Loghomogeneous refinement investigated during
2026-11-16 01:15–01:17 UTC; rational product form recorded
01:21:15 UTC; complete proof written after 01:25:51 UTC.

For any finite positive input-state cycle, the gradient of
\(F(z)=\sum_i r_i\log((Mz)_i)\) necessarily obeys
\(\prod_k D(z^k)\cdot z^{k+1}\ge R^L\). Euler fixes the
gradient at every proposed BDRS orbit input using only the proposed
directions and column marginal. Thus rational direction data admit
pure rational no-orbit certificates without unknown matrix entries
or row marginals.

Shape: arbitrary positive rectangular matrices. Region: every positive
matrix/row marginal, tested against listed positive directions and
positive equal-total column marginals. Periods: arbitrary finite p;
each constraint can test an input-state subcycle. Solver, variables
and assertions: none for the analytic derivation. Precision: exact
real arithmetic; rational witnesses use arbitrary-size fractions.
Verification: full elementary proof; matching Lean verification
requested, not yet claimed.

[Generic proof](../../../proofs/general/multiplicative_cycle_constraints/PROOF.md).
[Three-column infinite-family application](../../3columns/rectangular_four_state_exclusion/REPORT.md).

Passing the constraints is only necessary and is not a SAT orbit
certificate. The finite scratch search motivating the lemma is not
a proof of a universal period-four exclusion.
