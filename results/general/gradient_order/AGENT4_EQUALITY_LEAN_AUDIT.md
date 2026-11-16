# Independent source audit of gradient equality

Agent4 full source review **2026-11-16 08:13 UTC**: **PASS** for
[GradientEquality.lean](../../../lean/general/gradient_order/GradientEquality.lean).
The frozen manifest SHA256 is
`151df5e025a217cb65c638593291166114e69162e849bc22530ca1813732c255`:
all 7 files, including 5 Lean modules, independently matched at
08:13:19.974264 UTC. See the
[manifest check](../../6columns/rotating_gradient_rank/AGENT4_ORDER_MANIFEST_CHECK.json).
No duplicate compilation was launched; the final generic object time
in the manifest is 07:59:49.771686 UTC, with the three standard axioms.

The theorem starts from the actual finite positive kernel and row
masses. Positive row denominators make every term in the antimonotone
square identity nonnegative. A nonnegative actual pairing then forces
their sum to zero and every individual positive-weight square to zero.
Thus row denominators agree. Substituting into the gradient definition
gives equal gradients even when the kernel has a nontrivial nullspace.
The strict-pairing corollary is the contrapositive for distinct
**gradients**, not for distinct inputs. All finite/nonempty and
positivity hypotheses match this interpretation. No full-rank premise,
column marginal condition or equal-total premise is hidden.

This generic equality API supports a separate literal rotating-order
application. The source audit does not assert strictness for every pair
of distinct positive inputs or impose an unrestricted cycle exclusion.
