# Global convergence near every positive diagonal pattern in 3×3

Completed analytic verification UTC: 2026-11-17T03:47:17.894813+00:00. **Full analytic proof and all
independent mathematical gates passed. Full specialized Lean verification
of the family-wide epsilon0/nonvacuity corollary remains pending. The shorter finite pointwise criterion now has a complete independently rebuilt Lean proof.**

Fix any SIX positive coefficients a_ij, i≠j. There is epsilon0>0 such
that for EVERY0<epsilon<epsilon0, the positive matrix

    Kii=1, Kij=epsilon*a_ij for i!=j

converges under the original BDRS iteration from EVERY positive original
auxiliary initialization, with BOTH original uniform margins C/3 for ANY
common total C>0. Its limit has positive row and column scaling factors
of the SAME original K. More strongly, every positive cumulative starting
pair converges to the same balanced projective direction.

This includes nonsymmetric full-rank matrices with unbounded contrast.
The six coefficients must stay fixed while epsilon shrinks. The theorem
supplies no unrestricted positive3×3,3×n or m×3 conclusion and does not
cover arbitrary unequal target vectors.

The [complete eight-section proof](../../../proofs/3x3/global_near_diagonal_convergence/PROOF.md)
is frozen at `fd6f8f9be2f3b377f14438e59efbdefba331bceb0756fba2e80c3ba9df0f6f8b`.
Root, Agent3 and Agent4 independently read all275lines and challenged its
full physical scope. [Final gates](ANALYTIC_FINAL_GATES.json) and the
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) retain their receipts and
all exact ingredient hashes. An initial title-only version is archived;
every byte after the title is identical.

The proof controls every iteration, including support changes and fast
steps. A genuine current-bare storage has actual drift at least half the
column KL minus an explicit fixed error. A separate finite detector
proves that every block avoiding an invariant attracting energy sublevel
has a positive KL payment. The small-parameter bounds pay the ENTIRE
error on each block. Avoiding the terminal set forever would force the
bounded-below storage to decrease without bound. Thus every history
enters that set in finite time and then converges. No period bound,
periodic-orbit assumption, unproved switch sum, assumed entry or future
small-velocity premise remains.

A fully reviewed [explicit curvature companion](../../../proofs/3x3/global_near_diagonal_convergence/EXPLICIT_CURVATURE_BOUND.md)
proves the global7/8 Hessian bound whenever
epsilon*amax²/amin<1/82944. A separate fully reviewed
[threshold companion](../../../proofs/3x3/global_near_diagonal_convergence/EXPLICIT_CONVERGENCE_THRESHOLD.md)
gives a finite symbolic formula epsilon0=exp(-L0), where L0 is a maximum
of explicit coefficient, domain and work-error thresholds. Its120
monomial domain constraints include every support guard. No numerical
value or practical radius has been evaluated, and no numerical solver,
trajectory or interval certificate is an ingredient in this proof.

The previous explicit diagonal-calibration family has its own completed
142-module Lean proof; this theorem is broader in a different direction
and is not assigned that formal status. The shorter [pointwise delayed-trace theorem](../diagonal_trace_convergence/REPORT.md) now has complete62-module Lean verification, deriving the physical curvature/energy/detector/entry chain and the SAME original limit. The family-wide formal existence of a single epsilon0 for every smaller parameter is still a separate pending corollary; the original switched-tree chain is not silently assigned that formal status. The universal positive3×3
question remains open, and the original research goal remains active.
No additional README edit was made.
