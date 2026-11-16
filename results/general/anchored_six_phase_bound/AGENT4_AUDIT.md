# Agent4 full anchored-state bound audit

Recorded2026-11-16 09:24 UTC. **PASS** for all five sections of the
[analytic proof](../../../proofs/general/anchored_six_phase_bound/PROOF.md),
SHA256 `bf6d50bd2d97242bb90143499c12fc3bfccc675d05f7b4ca7be6703beaef010e`.
No solver, interval endpoint or external theorem is used. Shape is any
finite positive K/r/c; the parameter-count specialization has six columns.

Order preservation and positive homogeneity sandwich the log output
coordinatewise between the minimum and maximum input differences. The
anchor projection preserves oscillation. Subtracting two actual successive
updates therefore gives the increment recurrence `a_next≤2a+a_previous`.
This argument is uniform in the positive model parameters and has no
hidden parameter lower bound.

The exact phase5 sum is49A+20B. For off-constraint trials, using the actual
first output replaces A byA+E. For a clamped target next state, inserting
the actual first output once gives `a2≤2A+B+E`; subsequent updates obey the
same increment recurrence. Thus the clamped phase5 and phase6 boxes are
49A+20B+20E and119A+49B+49E. Residual maximum norm e implies oscillation
error at most2e. All integer coefficient tables were independently
regenerated at09:23:37.889569–.889615 UTC; see
[AGENT4_COEFFICIENT_CHECK.json](AGENT4_COEFFICIENT_CHECK.json).

With the same zero anchor, every coordinate is bounded by the oscillation.
The claimed finite log box is therefore valid. Its exact-anchor form
requires the first-next relation; storing three unrelated targets is
insufficient. No positive lower bound on actual denominators as K/r
approach the boundary is asserted.

The count5g+(g−1)=6g−1 correctly removes retained row scaling and fixes
the actual retained total mass. At g=6 it gives35 physical controls;
ten pair-return plus five next-anchor equations give15 scalar equations.
This is a parameter count, with no Jacobian-rank or existence implication.
The proof does not establish compactness of kernels/masses, a periodic
root, pairwise six-phase distinction, or a row-count obstruction. Full
Lean formalization remains separate.
