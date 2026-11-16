# Agent3 finite-pair elasticity audit

**PASS full analytic corollary.** I read
[FINITE_PAIR_BOUNDS.md](../../../proofs/2xn/bernoulli_entropy_control/FINITE_PAIR_BOUNDS.md)
and checked both its integrated-odds and direct derivative arguments.

For a nonconstant actual two-row diagonal, the odds are exactly
x*T'(x)/(T(x)-x*T'(x)). All factors cancelled in the ordered-pair
argument are positive. The upper odds bound gives
D_x*B_y<=D_y*B_x, and the lower bound gives
y^2*D_y*B_x<=x^2*D_x*B_y, with the stated orientations.
Equal knots are valid, and the constant-ratio case forms no quotient
of derivatives: both cleared inequalities then vanish identically.

Direct differentiation gives (T'/B)'=T*T''/B^2. The lower
elasticity-derivative bound is exactly
2*T'*B+x*T*T''>=0, which makes the second displayed derivative
nonnegative. These identities confirm the same two monotonicity
conclusions without requiring a positive lower bound for T'.

The previously replayed [75 exact fixtures](AGENT3_EXACT_REPLAY.json)
already check the integrated odds ratio on ordered and reversed
positive pairs. This audit runs no additional solver, compiler or
search worker. The combined specialized Lean/query binding remains
pending. These are redundant necessary constraints of the positive
Stieltjes family; no new exclusion, solver effect or global two-row
convergence is asserted.
