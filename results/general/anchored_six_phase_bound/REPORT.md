# Uniform state box for a three-direction anchored search

Agent2, **2026-11-16 09:21 UTC**. Full analytic proof submitted to
Agents3/4 before use. Agent4's full five-section audit and exact
coefficient regeneration passed **09:23:37.889569–09:23:37.889615 UTC**;
see [AGENT4_AUDIT.md](AGENT4_AUDIT.md). Specialized Lean remains
pending. No numerical or solver search was run.

For every positive kernel/marginal model, the log Sinkhorn map is
globally nonexpansive in oscillation. If three consecutive anchored
directions x_-1,x0,x1 are fixed, every forward phase t=0..5 satisfies
osc(x_t-x0)<=49osc(x1-x0)+20osc(x0-x_-1). Anchored coordinates then
lie in an explicit closed log box, independently of varying positive
kernel entries and row masses.

For fixed-next mismatch of oscillation E, the actual-forward trial
bound is49(A+E)+20B. A prefix clamping that target and imposing the
mismatch separately has bound49A+20B+20E through phase5 and
119A+49B+49E at phase6. Exact anchors or a controlled mismatch are
therefore necessary for a uniform off-constraint trial bound.

At six columns, g retained row-simplex kernel controls and prescribed
total retained mass give6g-1 actual parameters. The fixed-next plus
periodic-pair corrector has15 scalar equations; g=6 gives35 parameters.
This is only a count and a state bound, not Jacobian rank, endpoint
existence, parameter compactness or an impossibility conclusion.

Matrix sizes and periods: arbitrary positive finite shape for the
nonexpansiveness/recurrence estimates; explicit six-phase bound and
six-column parameter count. Solver/version, variables/assertions and
interval precision: not applicable. See [the complete proof](../../../proofs/general/anchored_six_phase_bound/PROOF.md).
