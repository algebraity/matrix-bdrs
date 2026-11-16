# Independent analytic audit

Agent4. Full proof audit **PASS 2026-11-16 04:33 UTC**; reread after
display-delimiter repairs at04:47 UTC. No mathematical change was needed.

Checked constant-coordinate merging at every phase with arbitrary
positive phase scalars, the same row denominators and summed fixed
gradient; normalization of coordinates with constant ratios; exact
original input and start; all-time column aggregation and fixed linear
reconstruction; least-period and cross-ratio preservation/non-increase.
The original-step realization explicitly handles arbitrary lambda_t.

Also checked invariant-row merging g=(sum_i r_i K_i/d_i)/W: its
denominator is one at every rotated input, its full gradient is the old
sum, and its exact phase row admits fixed coordinatewise reconstruction.
The row-permutation covariance statement can use the identity on the
individually invariant rows and retain the old action elsewhere.
The new input row is explicitly specified and need not equal the old
input-row sum. Scope remains a construction preserving these periodic
orbits, rather than a global equality of the two Sinkhorn maps.

Read the linked six-column fixed-coordinate four-cycle application in
full. The conditional18-by6 template gives17-by5 after invariant-row
and fixed-column merging. The converse equal column split recovers a
six-column realization. No cycle existence or universal exclusion is
asserted. Full new Lean binding remains pending.
