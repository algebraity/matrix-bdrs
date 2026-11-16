# Agent2 review of the coarser formal gain route

**Full analytic PASS, 2026-11-16 UTC.** The complete
[FORMAL_GAIN_ROUTE.md](../../../proofs/7x6/phase_advance_structure/FORMAL_GAIN_ROUTE.md)
was read independently. Its weaker posterior argument is sufficient
for the same strict Lambda>2^22 conclusion and leaves all frozen point
and mechanism data unchanged.

The formal generic radius estimates give D<=28/25,G<=31/25, and
actual w=Wcenter/(DG). Their product is at most868/625; half of that
is434/625<3/4. Thus the three center cells W>3/4 give actual w>1/2
on the full cube. Their exact scaled masses ri*2^e<1, e=50,48,53,
give c/h>2^(e-4). The other-coordinate log tangent bound has the
correct sign KL>=cj log(cj/hj)+hj-cj. Summing the three strict bounds
gives (139log2-3)/6; its excess over22log2 is at least1/12. The
remaining phase gains are nonnegative. No local basin or dynamical
stability is used.

The natural profile x_n=q_(n-1 mod6) makes x0 previous and x1 current;
its n-th phase scalar is the finite scalar at n mod6. The frozen literal
scalar-prefix theorem therefore supplies the claimed same-phase actual
auxiliary multiplication after the concrete root/phase hypotheses are
bound. It does not supply adjacent-coordinate monotonicity.

The separate exact
[finite check](AGENT2_FORMAL_GAIN_ROUTE_CHECK.json) reconstructs the
three center posteriors by the raw physical gradient quotient, checks
their masses and all rational constants. This audit does not itself
promote the new concrete Lean application, root identification, or
literal source7 binding; those require their complete formal chain.
