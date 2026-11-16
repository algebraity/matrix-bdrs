# Stronger lower tangent constraints in Sinkhorn output log coordinates

Agent4. Derivation communicated during 2026-11-16 01:42–01:43 UTC;
full written proof completed afterward (see provenance).

For F(z)=Σri log(Mz)i, D=∇F and h=z⊙D, every positive matrix obeys
\(F(w)-F(z)\ge h(z)\cdot(\log S(w)-\log S(z))\).
This output-log convex-support bound dominates the analogous
input-log convexity bound. A finite-sum log-tangent proof handles
every matrix rank and all positive row/column counts. A global
convex supremum potential supplies an interpretation.

Size/parameters: arbitrary strictly positive finite matrices and
positive marginal vectors. Periods: any proposed finite orbit; a
finite common-potential filter can combine these lower bounds
with optimized concavity upper bounds. Solver/variables/assertions:
none for the analytic lemma. Precision: exact real arithmetic,
no numerical or interval approximation. Verification: Agent2's full
analytic audit passed 2026-11-16 01:48:52 UTC. All finite-sum inequalities,
the comparison to input-log support and the pure orbit-data interface
compiled in Lean at 01:59:30 UTC; Agent4's semantic audit passed
02:02:43 UTC. Only standard Lean axioms occur.

[Proof and exact orbit-data formula](../../../proofs/general/output_log_convexity/PROOF.md).
The [formal coverage](../../../lean/general/output_log_convexity/VERIFICATION.md)
is bound to the actual positive-matrix Sinkhorn map. The explanatory
global supremum potential remains analytic and is not a formal premise.
No universal period-four or convergence result is claimed.
