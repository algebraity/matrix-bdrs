# Independent audit of opposite-order exclusion

Agent4, **2026-11-16 08:03 UTC**. Full analytic review of
[OPPOSITE_ORDER.md](../../../proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md):
**PASS**. This is a universal exact analytic audit, with no numerical
solver, sampled positivity argument or new interval computation.

The two actual opposite phase equations require only positive data and
half-turn-invariant c. Their positive gauges may be independent. With
`delta=(A,-B,C,-A,B,-C)`, either common weak sign of A,B,C gives
`delta_j delta_(j+2)>=0` and `delta_j delta_(j+1)<=0`. Direct subtraction
of the two extrapolated inputs gives the displayed fraction identity
in Section 3; all denominators are strictly positive. Multiplication by
delta_j makes both terms nonnegative.

Pairing opposite coordinates uses exactly `c_j=c_(j+3)` and gives the
positive factor `c_j(1/lambda+1/mu)`. The actual gradient square identity
makes the complete pairing nonpositive. Equality therefore holds, and
every positive-weight square vanishes. This proves KZ=KR^3Z and hence
equal gradients without assuming K injective or full rank. Cancelling
positive c in the two phase equations and summing h forces equal gauges
and then h=R^3h. This equality argument covers the important boundary
where just one contrast is nonzero and all coordinate products vanish.

For a full six-direction profile the three contrasts must consequently
straddle zero. Their signs agree with the stated ordinary-q
differences. The quantitative consequence
`T_alt^2 < E^2+3F^2` follows from the symmetric expansion and the
one-positive/two-nonpositive sign reduction; it is correctly presented
as a weaker consequence, not an equivalence. The rank-six examples are
direction-data exclusions and are not presented as actual positive
kernel cycles.

The proof concerns the prescribed rotating six-direction mechanism;
it is not a constraint on arbitrary six-periodic profiles. Specialized
Lean order/equality modules are separate from the frozen primitive
baseline. This audit does not promote them before compilation and
semantic binding.

An independent finite control replay then passed at
**08:06:09.352703–08:06:09.353190 UTC**; see
[AGENT4_ORDER_REPLAY.json](AGENT4_ORDER_REPLAY.json) and
[independent_order_audit.py](../../../code/6columns/rotating_gradient_rank/independent_order_audit.py).
It uses exact Fraction arithmetic and fraction-free Bareiss determinants,
independently of the original checker's Leibniz determinant expansion.
The two determinants are 15624 and 7; their weighted pairings are
53831/17280 and exactly zero, with distinct inferred gradients. All six
fraction and paired-sum identities match in both controls. These fixed
examples are separate from the universal proof and no positive periodic
kernel is claimed for them.
