# Agent2 complete unequal-state secant-energy obstruction audit

**PASS all five proof sections, the entire checker and all five
frozen source/certificate hashes** in manifest `1abceff8`.
Own [checker replay](AGENT2_REPLAY.json) and
[independent finite reconstruction](AGENT2_INDEPENDENT_CHECK.json)
are separate. No compiler, solver, quadrature or approximate root
was used.

The uniform mu<=w*exp(r) bound uses the exact positive two-point
variance. The late-interval logit bound is valid throughout that
whole interval and gives g>16, so ell<1/32 there. The early/late
integrals are bounded analytically, yielding old H-length<3/4.
Every logarithm bound follows from the displayed elementary series
or tangent inequality; the rational constants give old kinetic<9/32.
The actual potential gain exceeds 3/7−55w/56. Dropping the
nonnegative new kinetic therefore gives energy gain>1/8.

The independent finite check uses explicit factored two-column
response sums, and closed formulas for the actual positive matrix
and start. It matches the production exact rational next state and
all matrix/start entries. The attainable interval and all mass,
positivity and original-update identities check exactly. The final
row-gauge translation keeps the actual probability/metric curves
and energy difference identical, so no unrelated trajectory is used.

The full unequal-state corrected-metric Lyapunov assertion is
therefore false. The separately proved from-rest decrease remains
valid. This actual input has two columns and its matrix iterates
converge by the complete theorem; no divergence, periodic orbit,
block-energy obstruction or universal two-row theorem is claimed.
