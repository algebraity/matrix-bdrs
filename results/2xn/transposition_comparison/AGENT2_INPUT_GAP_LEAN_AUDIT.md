# Agent2 full input-error formalization audit

**PASS all four new sources and the complete pre-use derivation.**
The final closure has 15 Lean modules/19 frozen files, all matching
`40edd50eb8bebfab7459194dc3fec47e856b23e1b025b3d4e6948d391bdd4e18`;
see [own hash receipt](AGENT2_INPUT_GAP_FROZEN_CHECK.json).
No compiler was run by Agent2.

At each actual input column the chosen positive weights sum to one.
Their first and reciprocal moments are precisely W/A and B/A, so
the frozen moment cap bounds the actual-to-dual column quotient.
Positive row summation followed by reciprocation gives one common
component interval [1/cap,1]. Logarithms lie in [-log cap,0], so
the Hilbert oscillation and every directional log error pay the
cap once. Equal input spread is included without dividing by it.

The last module explicitly identifies both row directions with the
existing scalarMap, including the input-transposed map at x^2/y.
Thus its bound concerns the actual F(x,y) and the ordinary diagonal
T(x^2/y), not an unrelated proxy. The cap/log-cosh identity and the
quadratic constant 1/4 are exact. Positive marginals suffice for
these functional comparisons; no equal-total premise is hidden.

The theorem gives an unconditional one-step error bound. It supplies
no vanishing velocity, summable error, energy decrease, new periodic
exclusion or global two-row convergence result. Original-orbit use
relies on the separately frozen exact scalar reduction.
