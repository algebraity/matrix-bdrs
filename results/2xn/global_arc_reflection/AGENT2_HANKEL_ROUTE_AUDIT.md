# Agent2 full correlation Hankel route review

2026-11-16, reviewed after 22:01 UTC. **Analytic PASS** on all six
sections of `CORRELATION_HANKEL_ROUTE.md`, source prefix `7d7fbb41`.

The same transformed weight z=c/d is positive, and the original mass
identity `sigma*m0-(sigma-1)*m1=1` is retained explicitly. I independently
checked the covariance factor `sigma*(m0*m2-m1^2)` and the polynomial
residual reducing the correlation derivative numerator to
`sigma*(sigma-1)*hankel(m)`. It uses no probability normalization for z.
The endpoint and rich-support guards correctly supply strict minor and
Hankel positivity through the previously frozen weighted Gram theorem.

Differentiating the squared correlation removes fractional powers without
changing the sign. Positivity of correlation permits transfer back to its
unsquared ordering. The sharpened actual reflection factor, SAME-model
diagonal derivative, covariance cap, output-between-input ordering and
both signed-speed work derivatives match the complete 09753026 proof.
The threshold motions and energy endpoints stay in the actual interval;
no reciprocal-measure symmetry or convex implicit potential is assumed.

This is a valid simpler formal route for the established outward/crossing
laws. It proves neither inward work payment nor universal unequal-row
convergence. I ran no compiler, solver or numerical experiment for this
review. The separate implicit inward energy obstruction does not affect
these algebraic or directional statements.
