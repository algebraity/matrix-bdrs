# Why the two-column recurrence does not transpose into the two-row one

**Complete analytic comparison; full Agent3/4 reviews passed.**
[Full proof](../../../proofs/2xn/transposition_comparison/PROOF.md).
The actual row update H(a,b) and the inertial update of the transposed
kernel have different weighted-sum orders. A finite positive weighted
square identity gives H(a,b)≤S_(K^T)(a²/b) componentwise, strictly
at every row when a,b are nonproportional. This order does not transfer
to a normalized projective ratio.

An explicit positive two-by-three input and positive original start
give actual next row ratio 133/274, while the transposed recurrence
at the same row pair gives 83/171. Their integer cross difference
is exactly one. Both current/previous ratios lie in the attainable
interval. The standalone [exact checker](../../../code/2xn/transposition_comparison/check.py)
passed **2026-11-16 14:09:02.463434–14:09:02.464228 UTC**,
including the complete first original update. [Receipt](exact_check.json).

This rules out a direct transposition identity and provides a precise
Cauchy gap for further energy work. It neither disproves universal
two-row convergence nor proves it. No solver, periodic orbit, numerical
trajectory or original failure is asserted. The generic input Cauchy
comparison, strictness/proportional equality, exact original row-factor
identity and literal positive two-by-three distinction now have a
complete separate Lean chain, manifest `1be8b3e0` (seven modules/nine
files), fully source/hash audited by Agent2. The velocity-gap companion
now also has a complete quantitative formal chain as described below.

The quantitative [velocity-gap companion](../../../proofs/2xn/transposition_comparison/VELOCITY_GAP.md)
also has complete Agent3/4 analytic/source audits. It proves, uniformly
over every positive two-row matrix and marginals,

`|log F(x,y) − sigma(2 log x−log y)| ≤ 2 log cosh(log(x/y)/2) ≤ log(x/y)^2/4`.

Here sigma is the exact transposed ordinary Sinkhorn diagonal in row-log
coordinates. The [exact calibration](gap_exact_check.json) passed
**14:13:24.789144–14:13:24.813219 UTC**, 75 fixtures and 255 cells.
The error is explicit and quadratic; no summability or velocity decay
has been proved. Thus this comparison does not yet extend the global
two-column convergence theorem to two rows.

The full one-step bound now has an independently rebuilt
[Lean proof](../../../proofs/2xn/transposition_comparison/INPUT_GAP_VERIFICATION.md),
manifest `40edd50e` (15 modules/19 frozen files). It proves the generic
component interval `[1/cap,1]`, Hilbert log-cap bound, exact log-cosh
identity and quadratic bound, and explicitly binds both directions to
the existing scalarMap. All four new modules passed independent
Agent2/4 semantic and hash audits. Agent3's entire empty-cache replay
passed **14:53:57.763892 UTC**; the coordinator's separate entire
empty-cache replay passed **14:54:54.813329 UTC**, matching all frozen
files. See [coordinator receipt](ROOT_INPUT_GAP_REBUILD.json).
Neither formal theorem assumes or establishes that successive
velocities vanish. Universal two-row convergence remains unresolved.
