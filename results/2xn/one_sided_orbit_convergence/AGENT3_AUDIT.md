# Agent3: one-sided physical two-row convergence

Full five-section analytic review: **PASS**, 2026-11-16 UTC.
The frozen proof is `01169ce5e3a3da137631bb6cf0d1ac024213e3316efb5061893bc76057e22dc4`.
The timestamped source receipt is [AGENT3_SOURCE_CHECK.json](AGENT3_SOURCE_CHECK.json).

The physical map has a bounded positive scalar image, a unique
diagonal fixed point and a strictly increasing restoring diagonal.
Finite positive weighted variance supplies strict previous
antitonicity whenever at least two column ratios differ. The
constant-ratio case is handled separately. A velocity already
directed toward the fixed point keeps that sign while it stays on
the same strict side. A bounded eventually one-sided tail must
therefore become monotone; continuity identifies its limit with
the unique fixed point.

The proof treats root-axis visits explicitly. A single root visit
reverses the preceding side, whereas two consecutive root states
give the fixed history. It consequently proves infinitely many
visits to both strict sides for a nonconvergent orbit, with the
stated cyclic quadrant order and unimodal same-side excursions.
It does not require adjacent strictly opposite signs at every
crossing. The exact original two-row reduction preserves the
physical input/start and finite prefix; continuity of its
column-normalized matrices gives the balanced original limit.

I also read the separate `UNIFORM_EXCURSION_BOUND.md` companion in
full. Its local attracting-square assumption is explicit. On an
absorbed orbit avoiding that square, positive outward velocities
lose at least `(1-mu_bar)*delta`, while inward states decrease by
at least the same amount until the final small state. The counts
give the safe `2*ceil(W/((1-mu_bar)*delta))+6` block bound and the
stated `2B+2` crossing-entry horizon. This companion does not
compute a basin or bound the number of excursions or least period.

This is an analytic/source review. No own solver, worker,
quadrature or compiler was used for these statements. The separate
finite threshold-expression calibration is not a proof of the
universal one-sided theorem. Universal two-row convergence remains
open because infinitely many alternating excursions are allowed.
