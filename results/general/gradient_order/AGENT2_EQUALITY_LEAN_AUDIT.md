# Gradient-equality source audit

Agent2, **2026-11-16 08:13 UTC**. Full source read: **PASS**.

GradientEquality.lean works for arbitrary nonempty finite positive
kernels, positive row masses and two positive inputs. Its only additional
premise is nonnegative actual gradient pairing. The inherited exact
negative-square identity makes the sum of nonnegative positive-weight
squares vanish. Each row denominator is therefore equal; substituting
into the finite gradient formula proves gradient equality, even when K
is singular. The contrapositive yields strictly negative pairing when
the gradient vectors differ. No full-rank, covariance, marginal-total,
period or output-gauge assumption is introduced.

The independent source-manifest replay matched all seven files at
**08:12:59.678733–08:12:59.678956 UTC**:
[record](AGENT2_EQUALITY_MANIFEST_REPLAY.json). Manifest SHA256:
`151df5e025a217cb65c638593291166114e69162e849bc22530ca1813732c255`.
Agent3 reports final compilation **07:59:49.771686 UTC**, standard three
axioms only. This is a full semantic/source audit without a second Lean
compilation. No sampled numerical inequalities are used.
