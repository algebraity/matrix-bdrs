# Qualitative full-rank distinct-direction extensions

**Complete analytic application; full Agent3/4 reviews PASS.** See
[AGENT3_AUDIT.md](AGENT3_AUDIT.md) and [AGENT4_AUDIT.md](AGENT4_AUDIT.md).
[PROOF.md](../../../proofs/mxn/simple_cycle_distinct_extensions/PROOF.md)
uses compact7 shooting9b5a's exact simple root, row/column copying,
parameter contraction and a rational Vandermonde perturbation.
For every m>=7,n>=6 it constructs an exact six-cycle with actual
input rank min(m,n), all row and column directions distinct and
contrast<2^272, at suitable fixed positive rational probability
marginals. At six columns c is uniform.

Physical K/r/c can be rational; actual recentered M/start remain
real-root dependent. This is distinct from the explicit conic
family's same-contrast parameterization, and it makes no claim of
actual-input openness, arbitrary uniform marginals or specialized
family Lean closure. There is no new numerical worker or solver.

The separately reviewed
[compact eleven-by-five source application](../../../proofs/mxn/simple_cycle_distinct_extensions/ELEVEN_ROW_FIVE_COLUMN_SOURCE.md)
also gives every m>=11,n>=5 with rank min(m,n), all row/column
directions distinct and strict contrast<2^151, at fixed suitable
positive rational probability marginals. At five columns c remains
uniform. Full [Agent3](AGENT3_ELEVEN_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_ELEVEN_ROW_FIVE_COLUMN_AUDIT.md) application reviews
pass. It uses the same simple-root/copy/persistence argument;
its contrast upper bound differs from the conic family's exact
same-contrast property.

The [compact ten-by-five source application](../../../proofs/mxn/simple_cycle_distinct_extensions/TEN_ROW_FIVE_COLUMN_SOURCE.md)
has complete [Agent3](AGENT3_TEN_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_TEN_ROW_FIVE_COLUMN_AUDIT.md) reviews and gives every
m>=10,n>=5 with rank min(m,n), all row/column directions distinct
and contrast below 2^152.

The latest [compact nine-by-five source application](../../../proofs/mxn/simple_cycle_distinct_extensions/NINE_ROW_FIVE_COLUMN_SOURCE.md)
has complete [Agent3](AGENT3_NINE_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_NINE_ROW_FIVE_COLUMN_AUDIT.md) reviews, closed at
12:14:50 UTC. It gives **every m>=9,n>=5**, rank min(m,n), all row
and column directions distinct and contrast below 2^187. At five
columns c remains uniform. Suitable fixed positive rational probability
marginals and rational physical kernels are supplied; actual recentered
M/start remain real-root dependent. This is an analytic family and
does not assert actual-M openness or rational/integer actual inputs.
The eleven-/ten-row sources keep their stronger contrast bounds.

The latest [compact eight-by-five source application](../../../proofs/mxn/simple_cycle_distinct_extensions/EIGHT_ROW_FIVE_COLUMN_SOURCE.md)
has full [Agent3](AGENT3_EIGHT_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_EIGHT_ROW_FIVE_COLUMN_AUDIT.md) reviews, closed at
12:57:53 UTC. It gives every m>=8,n>=5 with rank min(m,n), all row
and column directions distinct and strict contrast below2^370.
Uniformc5 remains fixed at width5; other shapes use suitable positive
rational probability marginals. Physical K may be rational, but actual
M/start remain real-root dependent. No actual-M openness follows from
this physical-parameter continuation. Older sources retain their
stronger conditioning bounds where their larger row ranges apply.
