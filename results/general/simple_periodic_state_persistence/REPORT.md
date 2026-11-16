# Simple-periodic-state persistence

**Complete analytic proof; full Agent3/4 reviews PASS.** See
[AGENT3_AUDIT.md](AGENT3_AUDIT.md) and [AGENT4_AUDIT.md](AGENT4_AUDIT.md).
[PROOF.md](../../../proofs/general/simple_periodic_state_persistence/PROOF.md)
proves parameter persistence by a finite-dimensional contraction,
the shooting-Jacobian-to-state-simplicity bridge, exact row-copy
preservation and column-copy monodromy A direct-sum0. It assumes
neither hyperbolicity nor a nonlinear stable manifold theorem.

No new endpoint, computation or specialized Lean status is claimed.
The construction concerns physical K; the original M is separately
column-recentered at its exact cycle, so full actual-M openness
does not follow from this theorem alone.
