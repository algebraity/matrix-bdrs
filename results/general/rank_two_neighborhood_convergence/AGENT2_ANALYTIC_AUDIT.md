# Agent2 full rank-two-neighborhood review

Full eight-section analytic PASS, 2026-11-17 00:00:19.644903 UTC.
Proof SHA256 c851c8119524d4dd66123787112d303a3eccd65d92eb7cec3e772feba9972f30.
All five inputs in ANALYTIC_SOURCE_PACKET.json match their pins. The
independent exact source record is
[AGENT2_ANALYTIC_AUDIT.json](AGENT2_ANALYTIC_AUDIT.json).

I also read the entire earlier openness and universal-local proofs.
The stronger all-pairs premise is genuinely derived here: applying the
actual rank-two original theorem to K0 diag(Qcur), auxiliary Qcur/Qprev,
starts its K0-based cumulative columns at previous Qprev/current Qcur.
The actual matrix limit gives normalized cumulative-column limits by
canceling one fixed positive matrix row. Strict quotient convexity of
the balancing objective supplies uniqueness of the limiting scaling
direction; cancellation alone is not used to assert uniqueness from
the marginal equations.

The parameter/state spaces, anchor and quadratic norm stay fixed when
K,r,c vary. The modal local energy includes the zero modes, so rank
deficiency causes no loss of local contraction. The implicit local
branch and derivative continuity give one common invariant local ball.
The common positive compact absorber includes every pair after two
steps. Its finite cover, together with local invariance, supplies the
uniform base entry time before finite-iterate parameter continuity is
used. Thus neither all-pairs entry nor global-stability openness is
assumed without proof.

The compact uniform tube uses a compact positive rank-at-most-two set
with target coordinates bounded away from zero. A Frobenius-close real
rank-two approximant is automatically positive under epsilon<alpha/2;
no convergence theorem for a nonpositive approximant is invoked. The
unit-vector corrections annihilate one column/row direction and have
exactly the stated Frobenius norm. Their use for three columns or rows
is therefore justified without an unproved quantitative SVD bound.
For shapes with at least three rows and columns, the single-entry
update has its selected determinant exactly t times the nonzero
two-minor and rank at most three, so its rank is exactly three. The
rank-one base can first receive one arbitrarily small positive entry
update creating rank two. All perturbations retain positivity.

The original-matrix completion keeps the same input and arbitrary
positive auxiliary start; restoring a common target total multiplies
the output and row factor, preserving both original marginals. The
result covers whole histories, including aperiodic ones, and an open
neighborhood of the entire positive rank-two locus. It gives no
computed radius, no unrestricted full-rank-three theorem and no new
specialized Lean closure. No compiler, solver, cover computation or
numerical experiment was run for this independent paper/source review.
