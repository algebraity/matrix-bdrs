# Agent3 likelihood-ratio ordering audit

**PASS full five-section analytic proof and complete exact checker.**
I read the [complete argument](../../../proofs/2xn/likelihood_ratio_order/PROOF.md)
and checked the logarithmic derivative, all quadratic boundary cases,
the finite covariance identity and the temporal transfer. The
[fresh 72-case replay](AGENT3_EXACT_REPLAY.json) uses the unchanged
standalone checker with its own output path. No solver or compiler
was run, and no production assertion was changed.

Multiplying the logarithmic derivative of the positive weight ratio
by its four positive factors gives exactly the three stated
coefficients. The quadratic guard is necessary and sufficient on
the OPEN positive half-line: the endpoint limits force A0,A2<=0;
when A1>0 the negative leading coefficient and positive vertex give
the discriminant condition. The completed-square proof has the
correct sign when dividing by 4A2<0. Zero leading, middle and
constant coefficients are handled, rather than excluded by division.

A nonzero nonpositive quadratic gives a strictly decreasing weight
ratio because it cannot vanish throughout any nontrivial interval.
The covariance product identity has the stated orientation. Each
pair contributes nonnegatively regardless of the chosen index order;
a distinct support pair contributes strictly under the nonzero-
quadratic hypothesis. The positive denominators then give
F(x,y)>=F(u,v), with exactly the strictness and constant-support
exceptions stated. An identically zero quadratic gives identical
weight functions by the limit at k=0.

The order consequently transfers to actual cyclic next-state values
without a column count, mass normalization or common-spread bound.
The three coefficients scale by lambda, lambda^2 and lambda^3,
so the discriminant guard scales by lambda^4. Its largest temporal
polynomial degree is four. These are necessary conditional phase
orders; no sufficiency, all-period exclusion or global convergence
is supplied. Combined specialized Lean and literal query bindings
remain pending, including transfer to the Stieltjes search family.
