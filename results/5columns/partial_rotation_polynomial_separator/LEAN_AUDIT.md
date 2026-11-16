# Complete five-column fixed-profile exclusion

Recorded **2026-11-16 05:37:53 UTC**. Start05:30:38UTC; final corollary
05:37:39.901253UTC. Every positive finite m×5 kernel/row marginal,
q exponents(14,13,0,10,0), c=(1/6,1/6,1/6,1/6,1/3), period4,
arbitrary positive phase gauges. Lean4.35.0, exact algebra; only
propext/Classical.choice/Quot.sound. Solver, variables, assertions and
interval precision:N/A. All seven new modules compiled.

Both exact coefficient vectors now have complete kernel proofs and a
complete arbitrary-kernel phase-averaging bridge. The final theorem has
no row-mixture, covariance or row-total premise. The concrete uniform-c
m×6 profile with two fixed directions is also formally excluded by merging
its two actual fixed columns, without assuming they are proportional.

[Full semantic audit and replay](../../../proofs/5columns/partial_rotation_polynomial_separator/VERIFICATION.md).
Agent2's independent literal/coefficient audit is saved in
[AGENT2_LEAN_DATA_AUDIT.json](AGENT2_LEAN_DATA_AUDIT.json).
The nearby direction box/openness and boundary-only certificates remain
separate analytically audited results; there is no general C4 or
five-column convergence claim.

Independent clean rebuild confirmed **2026-11-16 05:51:18.953249 UTC**:
the parent rebuilt the complete chain in an empty isolated .olean cache,
all19 frozen hashes unchanged. Weak top05:42:04.997454UTC, six-column
corollary05:42:11.282483UTC, strict top05:47:10.888815UTC; only the three
standard axioms. See [ROOT_REBUILD.json](ROOT_REBUILD.json). This concerns
the original fixed profile, not the newer boundary-only packet or a box.
