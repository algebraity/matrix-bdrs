# Open failure neighborhoods at distinct proper-block centers for every m≥18

Status: **complete analytic proof**, based on independently audited
compact18 root/stability certificates and the internal nonlinear
persistence theorem. Agent2's complete independent audit passed
**04:02 UTC**. Full Lean robustness remains pending.

For each m≥18, an appropriate sufficiently small positive added
mass W gives a center with all m row directions distinct and
an open neighborhood of actual matrices where some positive
original start fails, with fixed positive marginals for that
neighborhood. The centers use the proper-period padding seeds
from the [distinct-row family](REPORT.md), rather than duplicated rows.

* Recorded: **2026-11-16 03:51 UTC**; analytic derivation,
  no solver or new numerical search.
* Shapes/period: all integer m≥18 by6; exact base tail period6,
  six distinct limiting phases for suitable starts at nearby inputs.
* Exact base: the compact rounded rational18 model, kept separate
  from the original interval-source model.
* Parameters: W in an existential sufficiently small subinterval
  of `(0,10^-40)`; W can be chosen rational of the form10^-L.
  No explicit L or open-neighborhood radius is claimed.
* Key exact estimate: `||t(W)-t(0)||_infinity<=2*(2^25)*W`.
  Fixed new blocks add a constant residual, so the same root
  contraction bounds hold uniformly. This proves monodromy continuity.
* Stability: strict Riccati and inverse-power certificate margins
  persist for sufficiently small W. This does not assert stability
  at the previously fixed W=10^-40 without an additional bound.
* Solver variables/assertions: none. No new numerical or interval
  precision is used; the existing250digit stability certificate
  and exact rational root premises retain their separate audits.

[Full proof](../../../proofs/mx6/distinct_row_extensions/SMALL_MASS_OPENNESS.md),
[18-row stability audit](../../18x6/nondegenerate_cycle/AGENT4_AUDIT.md),
[rational root audit](../rational_seed_parameter_certificate/AGENT4_AUDIT.md).

Row marginals vary between selected centers and are nonuniform;
they are fixed as actual matrices vary inside each neighborhood.
The valid base start is unchanged; nearby bad starts may vary.
Attraction, open bad-start sets, uniform row masses and minimum
failing dimensions are not claimed.

An arithmetic corollary, recorded **04:11:42 UTC**, applies at
every m≥18: joint(M,r) openness permits positive rational row
marginals and rational matrices with distinct rows and CR<2^69.
Scalar denominator clearing then gives a positive **integer**
input and an open failure neighborhood at those fixed rational
marginals. The same positive bad start and tail are preserved.
This is qualitative existence, not an explicit integer witness;
the trajectory may approach the six-cycle rather than begin on
it. Uniform row marginals at the requested small sizes remain open.
