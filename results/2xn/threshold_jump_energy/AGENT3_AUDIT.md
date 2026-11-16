# Agent3: exact threshold accounting and forced energy

Full eight-section proof and complete pure implementation review:
**PASS**, 2026-11-16 UTC. The frozen proof/source hashes and review
timestamp are in [AGENT3_SOURCE_CHECK.json](AGENT3_SOURCE_CHECK.json).

The energy uses `y_n = sigma(t_n)`, so every inverse-diagonal
evaluation belongs to its genuine open range. The absorbing
physical interval maps into a compact subinterval of that range.
Positive finite variance and Bernoulli activity give the explicit
strict derivative bounds and the positive strong-convexity
constant there. Constant column ratios are separated first.

Both comparison defects have exact same-model identities. The
output moment products lie in `[1,cosh(w/2)^2]`, so their ratio
pays one logarithmic cap. The input factor's threshold window
contains both the previous state and bare extrapolation; the
polynomial predicate retains equality. Its curvature correction
is the actual diagonal second difference, rather than an
independently chosen reference map.

The forced implicit-step identity gives exactly the stated energy
inequality. Young's inequality then proves convergence under a
square-summable forcing budget. The separate small-velocity
argument absorbs the injection by the acceleration and velocity
losses, proving that any nonconvergent orbit must make infinitely
many jumps larger than the fixed-data positive threshold. The
conservative rational constants use a valid single activity term
and a valid positive pair-variance term over the full absorbing
interval.

I read `expressions.py` and the separate finite audit completely.
The implementation normalizes masses exactly, rejects binary
floats, preserves row orientation and returns the correct physical
step, diagonal comparisons, positive defect ratios, full-window
predicates and rational jump constants. It has no solver, process,
quadrature or automatic execution side effect. The existing
[Agent4 exact receipt](AGENT4_EXACT_REPLAY.json) is independent
finite calibration; I did not relabel it as my execution.

The proof establishes neither universal forcing summability nor
an excursion-summed injection sign. Repeated threshold and
curvature passages remain possible. There is no global two-row
convergence theorem or new production cut here.
