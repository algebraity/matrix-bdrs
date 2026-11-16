# Agent2 full projective Bregman-work audit

Full six-section proof and complete exact checker-source read: **PASS**, 2026-11-16 19:39 UTC. No duplicate calibration, compiler, solver or quadrature was run in this review.

The [proof](../../../proofs/general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md) is pinned at SHA256 `bf6a8844b2dabd9446a8eb2e6046975ba1513dc8a0ad834f8a4732e1b8dcdc8f`; its [checker](../../../code/general/two_reversible_row_metrics/check_projective_work.py) is pinned at `411b3619c6625cc5c98c3ddf6363336dbada96e3bdb885cb2a128c25b371bf6c`.

I checked both barrier gradients/Hessians and the exact Taylor-gradient expression for the SAME row update. The orientations of the two Bregman divergences in the work identity are correct. The minimizing output gauge is the positive scalar `S/R`, where `S=a^T B(a)b`; its variance/Jensen formula is invariant under independent scaling of the two input directions. The exact column constraints `sum(c*p)=sum(c*p*q)=R`, the signed logarithmic correlation and their retained unknown sign are all correct.

The actual two reversible measures obey the displayed componentwise cocycle before gauge normalization, and its normalized probability version after arbitrary direction gauges. The Hessian-weighted current/lag derivatives are precisely `2Dcur` and `-B(a)`; this does not identify their metrics. The log-coordinate potential is proper and strictly convex on the centered row hyperplane, including rank-deficient kernels. The stated finite work-budget hypothesis would give summable projective psi dissipation, vanishing successive direction differences, the unique balanced direction and SAME-original matrix convergence. That hypothesis is explicitly unproved.

The checker reads the raw physical update, reconstructs the same Hessian matrices, uses independent first jets for the differential identities, and checks the exact rational remainders after cancelling logarithms. Its gauge and consecutive-history controls implement the stated scopes. These finite controls do not prove a work budget.

In the separate row-energy companion, the candidate `U+J` specializes in two rows to the already rejected energy `V0(x)+J(x,y)` in the [Jensen-energy obstruction](../../../proofs/2xn/jensen_energy_obstruction/PROOF.md). I notified Agent4, who is recording that overlap. This does not invalidate the exact projective work/cocycle identities audited here and does not establish or refute convergence in a three-row or three-column family. No query or frozen source was changed.
