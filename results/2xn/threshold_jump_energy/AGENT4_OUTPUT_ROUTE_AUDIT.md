# Agent4 independent analytic review of the output-energy route

2026-11-16 UTC. Read all six sections of
[FORMAL_OUTPUT_ENERGY_ROUTE.md](../../../proofs/2xn/threshold_jump_energy/FORMAL_OUTPUT_ENERGY_ROUTE.md).
Analytic PASS. This is a full proof review, not an independent Lean
build or numerical integral calibration.

The same-physical global upper slope bound follows from the stated
positive finite pair inequality. The primitive integral of mu*(t-sigma)
has the correct orientation and pullback strong-convexity inequality,
including mu=0. Its one-sided Polyak-type bound is used in the correct
direction. The forced-step identity yields exactly the stated ISS
coefficient1/m after division by1+m/2, so vanishing actual output
forcing implies scalar convergence without an inverse-sigma domain
assumption or a positive lower mu bound.

For the separate local client, the positive lower mu on the absorbing
interval is explicit. Ecrit, the quadratic energy recursion, the upper
potential bound and the square-to-energy estimate check. The rational
endpoint ratios give positive interior margins without approximating
the fixed point. The radius choice has a strict energy margin; its
containing energy sublevel, rather than the square itself, is invariant.
The conservative integer horizon bounds the previously proved one-sided
excursion quantity in the correct direction.

The SAME actual history/original-limit bridge is required and stated.
No assertion that actual forcing always vanishes, universal convergence,
successful finite cover, new solver assertion or finite signed-work
budget is hidden in the argument. The older518c02b4 proof remains
unchanged. New specialized formal clients and implementation calibration
are separate gates.
