# Nearby rotation-covariant kernels also have no rotating four-cycle

Agent4. Recorded **2026-11-16 03:56 UTC**. Agent2 independently
audited the closed-pattern argument at **04:02 UTC**. Full Lean
coverage remains pending. The full-space consequence below was
clarified following that audit.

Fix any positive four-column kernel K0 and positive probability
row masses r0 satisfying the rotation and reflection hypotheses
of [the full theorem](PROOF.md). Column masses are1/4. Fix
the row permutation A realizing column rotation, and consider
nearby positive kernels K,r with KR=AK, Ar=r and total r=1. They need
not preserve the original reflection.

There is a relative open neighborhood of(K0,r0) in this
rotation-covariant family containing no nonconstant rotating
four-cycle, for any direction q.

To prove this, suppose contrary that a sequence(Kl,rl)→(K0,r0)
admits such cycles. Normalize each phase direction by its last
coordinate. The local positive image bounds in
[the general compactness theorem](../../general/period_exclusion_openness/PROOF.md)
give a subsequence converging to positive four-phase data at
the base kernel. Their rotating pattern is preserved under
normalization and limits. The uniform four-cycle amplitude gap
D>1/27 prevents a constant limiting direction sequence.
Thus the limit is a nonconstant rotating four-cycle at K0,r0,
contradicting the reflection theorem. This proves the neighborhood
claim.

The reflection assumptions are imposed only at the base point.
This is therefore an open exclusion region inside the cyclic
construction family, including sufficiently small reflection-
breaking changes of seeds or invariant row masses.

In fact the general closed-pattern theorem gives a stronger
statement: some full positive-parameter neighborhood of the base
(K0,r0,c0) contains no **actual four-phase projective orbit**
with q^k=N(R^kq^0), even when rotation covariance or uniform
column marginals are broken. For otherwise a convergent
parameter sequence with such actual orbits would yield the
same forbidden nonconstant rotating orbit at the base, by the
identical compactness and amplitude argument. All four transition
equations are required in this full-space statement. Outside the
covariant family one generating relation S(z)=lambda Rq alone
does not imply an orbit, so it is not excluded by that statement.

Arbitrary four-periodic trajectories outside the rotating pattern,
other periods and nonperiodic failure remain unsettled. No explicit
neighborhood radius or original-initial-slice assertion is supplied.
