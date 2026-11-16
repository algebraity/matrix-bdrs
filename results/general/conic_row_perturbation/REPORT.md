# Explicit positive conic-row perturbation

Agent4. Full proof recorded2026-11-16 09:59 UTC, independently audited
in full by Agent2 at10:01 UTC and Agent3 at10:04:53 UTC. Specialized Lean verification is pending;
Agent3 received the complete proof before use. No new numerical endpoint,
solver query or worker was launched.

The independent full reviews are
[Agent2's audit](AGENT2_AUDIT.md) and [Agent3's audit](AGENT3_AUDIT.md).

Suppose an actual finite phase-shooting system has control cube radius
0<R≤1/100, center output calibrations A≤2, a preconditioner with norm
at most N≥1, solver contraction κ≤1/4 and center displacement η≤R/16.
The old row masses are positive probabilities. Append any finite number
of positive conic rows k0+t_h k1 and give them total mass

\[
W=R\min(r_0,r_1)/(256N).
\]

Scale the old masses by1−W and distribute W among the new rows with
any positive probability weights. New rows may be individually normalized.
The exact new phase equations have a unique root in the old cube. The
new solver contraction is at most11/40, its cube image has radius at
most2R/5, and its root is within5R/29 of the center. The proof bounds
the change of F by16WB and the full Jacobian row norm by640WB, where
B=1/min(r0,r1). A positive-row probability comparison and stochastic
log-gradient rows make these bounds independent of the number of new
rows and the control dimension. No implicit-function or stable-graph
theorem is required.

If the source cube separates the phases, the new root gives the same
least matrix-tail period via the actual original-start realization.
Selecting distinct conic rays outside the finitely many old directions
keeps all rows nonproportional. Retained source minors preserve rank.
Every new row's column ratio lies between old extremes, so the exact
source cross-ratio is retained, including its old attainer. Rational
physical source data and rational choices give rational extended K/r.
Actual M and start remain root-dependent real objects.

The full six-section proof is
[PROOF.md](../../../proofs/general/conic_row_perturbation/PROOF.md), SHA256
`6eb98792b6e4318cbf9548acf79b68d132b435a8ec2dde7f7b70e44b82879c59`.
The [exact constant checker](../../../code/general/conic_row_perturbation/check_constants.py)
passed10:01:59.019519–.021781 UTC; see
[EXACT_CONSTANT_CHECK.json](EXACT_CONSTANT_CHECK.json).
It also checks that the compact12×5 and9×6 source bounds meet all stated
numerical assumptions, keeping the sharper analytic packet and coarser
formal source constants distinct.

Shape and period are arbitrary finite positive source dimensions/periods;
parameters are the exact hypotheses above. No solver/version applies,
variables/assertions0, no interval precision: arithmetic is unbounded
exact rational/integer. Agent2 owns the separate explicit all-m source
applications. No actual-matrix openness, uniform row-marginal assertion,
rational/ integer actual input/start or global minimum-row theorem follows.
