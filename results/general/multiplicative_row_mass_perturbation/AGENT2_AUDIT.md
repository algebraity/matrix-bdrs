# Agent2 full effective mass/count proof review

**Full six-section analytic PASS, 2026-11-16 UTC.** Agent2 read the
complete proof and its final scope/wording clarifications. The frozen
proofbf72dfe479ea3dc5f4199ca438c1251cdbac69b4665c9440433e85c32333f1bf
matches [AGENT2_PROOF_CHECK.json](AGENT2_PROOF_CHECK.json), recorded
13:08:37.361773 UTC. Concrete source/count packets and new specialized
Lean binding are separate; no numerical worker or compiler was started.

The exact extrapolated-factor endpoints give Y<=2(101/99)^3<4.
This sharpening is necessary for the stated16epsilon residual bound.
The log-row-denominator gradient includes ALL free controls and has
one-norm below4, with shared selectors safely bounded by the triangle
inequality. Positive-mixture differentiation gives each log-gradient
column bound4 and logY bound8, independently of the number of controls.

For r'/r within1±epsilon, the normalized actual column posterior
one-norm change is at most2epsilon/(1-epsilon)<=4epsilon. This is
the full one-norm, rather than total variation with a missing factor.
The two log-column-gradient changes give logY-gradient difference
at most32epsilon. The output ratio and sourceY<4 yield value
difference16epsilon and newY<=12. The exact derivative identity then
gives16*8+12*32=512epsilon, safely at most640epsilon. Taking the
maximum full gradient one-norm is exactly the induced Jacobian norm;
no extra dimension factor is required.

At epsilon*=R/(256M), source kappa<=1/4 and eta<=R/16 imply new
contraction<=11/40, center displacement<=R/8, self-image radius2R/5
and root displacement<=5R/29. Source C*DF nonsingularity makes C
invertible, so a preconditioned fixed point is a true zero. The new
DF is nonsingular too. Source/new roots are not asserted equal or
unequal. All least-period and failure conclusions explicitly retain
the whole-cube pairwise phase-separation premise; root/count identities
alone do not imply a nonconstant cycle.

For every N>=ceil(256M/(R*rmin)), balanced floor/ceil counts are
positive, sum to N and have relative mass error at mostepsilon*.
The endpoint inequalities are nonstrict where appropriate; the
large bound Nr_i>=25600 prevents zero counts. Equal old/new probability
totals are preserved. Exact uniform row copies have the identical
Sinkhorn map and, after the first original update, each copy is the
old phase row divided by its count. Aggregation preserves phase
distinctions/nonconvergence without a false initial-matrix aggregation.

The new simple root plus copied state map allows the already reviewed
physical-parameter/Vandermonde argument to supply rankmin(N,n) and
all row/column directions at the SAME threshold, at fixed uniform
row masses and fixed c. Uniform c gives both uniform marginals.
This gives no actual-M openness or rational/integer actual input/start.
The direct copies preserve physical K row classes and exact source
contrast; they are not identified with the old actual input's row rays
when the root-dependent column recentering changes. The perturbed
all-distinct family's strict contrast upper bound follows by continuity.
No small-size exclusion, divisibility condition, stability or global
minimum row count is inferred.
