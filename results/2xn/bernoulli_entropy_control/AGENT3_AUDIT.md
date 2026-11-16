# Agent3 entropy and elasticity review

**PASS full four-section analytic proof and complete checker source.**
I read the [complete derivation](../../../proofs/2xn/bernoulli_entropy_control/PROOF.md)
and its cited Bernoulli and Stieltjes identities. The
[fresh exact replay](AGENT3_EXACT_REPLAY.json) uses the unchanged
standalone checker with a separate output path; the original receipt
was not overwritten. Its 75 rational fixtures supplement the analytic
proof and are not evidence of energy dissipation.

The entropy is convex in its second probability argument with strictly
positive second derivative. Applying it to the exact Bernoulli mixture
therefore has the stated direction. The two changes of logit give
KL(a||qbar)=psi_a(w) and
KL(a||q)=KL(a||p)+psi_p(v)+(a-p)v, including the sign of the last term.
No division by mu or by a velocity occurs. Strictness for nonconstant
column ratios is correctly conditional on nonzero velocity; the
constant-ratio case has mu=0 and equality.

Differentiating the static entropy through the logit gives
W'=(1-mu)(p-a). Integrating this identity on either side of the unique
balanced point reverses both the integration direction and the force
sign as needed. Consequently the compact-interval potential comparison
is valid without asserting that either potential decreases in time.

The diagonal elasticity is exactly mu=xT'/T. Ordinary diagonal
concavity gives mu'<=mu(1-mu). Row swapping changes the diagonal to
1/T(1/x), so its elasticity is mu(-t); applying the same inequality
gives the opposite derivative bound. Hence |mu'|<=mu(1-mu). For
nonconstant ratios, mu lies strictly between zero and one, making the
logit derivative and the integrated odds bounds legitimate. The
constant-ratio case is handled separately and forms no logit of zero.

These are unconditional analytic identities and inequalities. The
combined specialized Lean binding remains pending. They do not compare
V at consecutive states, prove a Lyapunov decrease, establish vanishing
velocity, or resolve universal two-row convergence. No solver, search
worker or frozen production source was changed by this review.
