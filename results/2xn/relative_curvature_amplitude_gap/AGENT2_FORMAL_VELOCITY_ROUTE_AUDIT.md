# Agent2 review of the alternative physical velocity-curvature route

The complete [before-use route](../../../proofs/2xn/relative_curvature_amplitude_gap/FORMAL_VELOCITY_ROUTE.md)
was read and accepted analytically on 2026-11-16 before implementation.
It uses the same physical moments and includes the zero-variance case.

For positive A,B,C with B squared at most AC, the two logistic fractions
P=T(B,C,v),Q=T(A,B,v) satisfy 0<Q<=P<1. Their difference beta has the
displayed positive-denominator expression and derivative
beta'=beta(P+Q-1). The bounds on P and Q imply
absolute beta' at most beta(1-beta), with the correct derivative sign.
The second derivative of the stated logarithmic velocity response is
therefore bounded by its transported eta. Applying nonnegative scalar
Gronwall to eta=beta(1-beta) is safe even when eta vanishes; no division
by eta or strict nonconstant-ratio assumption is used.

The physical substitution A=moment0, B=x*moment1, C=x squared*moment2
gives the literal same F(x,x exp(-v)). For probability masses,
A+B=1-pi and B+C=pi, while B=(1-mu)pi(1-pi). These identities give
beta(0)=mu exactly. The current transport and velocity transport are
therefore coupled to the same physical eta(t), rather than to two
independently selected response functions.

This is a full analytic acceptance of that implementation route.
It does not independently assert a completed velocity Lean module,
Taylor theorem, finite-cycle amplitude client, energy dissipation or
global two-row convergence. Those remain distinct verification layers.
