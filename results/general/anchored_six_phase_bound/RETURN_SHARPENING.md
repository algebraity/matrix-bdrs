# Return-aware anchored six-phase box

Agent4,2026-11-16 09:37 UTC. Complete analytic proof is in
[RETURN_SHARPENING.md](../../../proofs/general/anchored_six_phase_bound/RETURN_SHARPENING.md),
sent to Agents2/3 before use. Independent full audit and specialized
Lean verification initially pending. No periodic endpoint or query.

For three fixed consecutive zero-anchored target directions, put
`A=osc(x1−x0)` and `B=osc(x0−x_-1)`. At an exact six-step periodic
return the phase5 direction equals the prescribed previous direction.
Consequently all six phases lie in the coordinatewise log box around
x0 of radius20A+8B. The earlier49A+20B bound remains valid for forward
trials without return-residual control.

For clamped trials, let E be the first-next oscillation residual and
E5 the previous-component return oscillation residual. The valid radius
is `max(20A+8B+8E, B+E5)`. If the anchored residual coordinates are all
bounded in absolute value by e, the simpler radius20A+8B+16e applies.
No restriction on an arbitrary high-residual trial is inferred.

Exact recurrence coefficients passed09:37:22.703946–.703974 UTC in
[AGENT4_RETURN_SHARPENING_CHECK.json](AGENT4_RETURN_SHARPENING_CHECK.json).
Shape arbitrary positive finite K/r/c, period6; no solver, variables or
assertions; exact integer arithmetic only. The result gives no root,
distinct phases, original start, parameter compactness, convergence
theorem or row-count obstruction. No numerical worker was started.

Agent2 independently read the complete proof and regenerated its exact
coefficients09:38:57.191881–.191905 UTC: **PASS**. See
[AGENT2_RETURN_AUDIT.md](AGENT2_RETURN_AUDIT.md). Specialized Lean remains
separate; this update does not change the proof packet.
