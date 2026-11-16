# Separate low-seed variant for the formal construction

Recorded **2026-11-16 05:51 UTC**. The
[complete analytic variant](../../../proofs/mx6/rational_two_moment_extensions/FORMAL_FAMILY.md)
uses low seeds `b_i=1+ebar/(i+2)` in place of the inverse-moment
amplitude tbar used in the frozen requested-size packets. It has the
same analytic existence conclusion for every m≥24: distinct-row
positive integer input, rational probability row marginal and start,
uniform column marginal, least six-phase tail and exact contrast2^64.

Agent4 independently read the full variant proof and the two generic
moment Lean sources at **2026-11-16 05:50 UTC**, with no analytic gap.
For E,O>0 and b>1,
`eta(b)=EO(b−1)^2/((E+bO)(bE+O))<(b−1)^2`.
Since0<ebar<1, this puts every low eta below ebar. The previous
positive mass formulas, exact two moments, retained-row contrast
and original-algorithm induction therefore apply. Agent2 independently
audited the same simplification before this review.

**Formal status updated2026-11-16 06:32UTC:** the complete15-module
new chain now proves all these conclusions, including rationality,
integer clearing, literal Fin m shapes, row distinctions and exact
contrast. The [full verification](../../../proofs/mx6/rational_two_moment_extensions/VERIFICATION.md)
states the actual original-algorithm theorem. The coordinator's
[independent fresh26-module rebuild](ROOT_REBUILD.json) passed,
top object completed06:19:22.206307UTC and exit zero observed
06:24:15.315513UTC; all29 frozen files match manifest7104705e.
The dependencies are only propext, Classical.choice and Quot.sound.
Complete independent semantic/source audits by
[Agent2](AGENT2_LEAN_AUDIT.md) and [Agent4](AGENT4_LEAN_AUDIT.md)
also passed. No solver, numerical root or interval certificate is used.

The [frozen main packets](REPORT.md) and their checker remain unchanged.
For m>24 their literal entries and row marginals generally differ from
this new variant. A theorem about the ebar-based construction does not
by itself identify or certify the existing tbar-based literal JSON
inputs; their separate exact arithmetic status is unchanged.
