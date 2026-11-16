# Agent3 full analytic/source audit of lag-root products

2026-11-16 UTC. Full six-section proof and complete checker review
PASS on proof SHA-256
`839d8849` (full current hash is in the linked source receipt).
See the [proof](../../../proofs/2xn/lag_root_product_constraints/PROOF.md).

The lag-root quadratic has one positive and one negative root because
C>0 and its constant term is negative. For nonconstant physical
ratios the strict lag antitonicity and strict current monotonicity
give uniqueness and strict increase of the SAME root map Q. The
positive y*F(x,y) comparison gives Q(x)^2 between the geometric
product and the next state's square in the stated orientation.
The constant-k case is excluded by the nonconstant-cycle premise;
strict bracket conclusions are not applied to its constant map.

At the six ordered phases each neighboring previous/next comparison
is strict even when a=f or c=d. Applying monotonicity of Q at
a<=f, c<=d, and b<e proves bf<ae, bd<ce and ac<df, respectively.
The common physical fixed point satisfies Q(s_star)=s_star.
Its order between b and e then supplies ac<s_star^2<df and
b^2<s_star^2<e^2, proving the two remaining comparisons. These
steps retain arbitrary positive rho and all positive column masses.

Both listed fixed words satisfy the older product guards but fail
the first new strict guard. Equality in the first example is
correctly excluded; the second has a strict reverse sign and hence
an open excluded neighborhood. They are abstract prescribed words,
not certified periodic matrices. The remaining cone is not claimed
empty, and positivity of these guards is not a realization converse.

The own exact replay passed at 16:54:07.599505–16:54:07.636632 UTC:
36 exact rational roots, 72 transition comparisons, 108 strict root
brackets and 72 ordered-current root-polynomial controls, plus the
two excluded and one surviving word controls. See the
[receipt](AGENT3_EXACT_REPLAY.json). All frozen files match the
[source check](AGENT3_SOURCE_CHECK.json).

No solver, live query or production input was changed. The combined
formal lag-root/product client and any new strengthened query still
need their own closure; no global two-row theorem follows here.
