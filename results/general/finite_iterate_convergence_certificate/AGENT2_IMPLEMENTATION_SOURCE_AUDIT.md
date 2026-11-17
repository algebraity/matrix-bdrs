# Agent2 complete interval implementation source audit

PASS SOURCE REVIEW ONLY, 2026-11-17 00:46:15 UTC. Exact source pins and
execution-attribution fields are in
[AGENT2_IMPLEMENTATION_SOURCE_AUDIT.json](AGENT2_IMPLEMENTATION_SOURCE_AUDIT.json).
I read all four new files completely, plus frozen dyadic.py. All four
requested source hashes, the primitive hash and the mathematical
manifest/its four child pins match. No blocking gap found before a run.

interval_graph.py implements the literal raw-target rational state map
and its LOG Jacobian. pi, nu and alpha have the physical normalizations;
the anchored block subtracts the actual anchor row in the free-column
coordinates. The top pair blocks are 2B,-B and the bottom is I,0. The
factored product computes 2*OLD Wtop-OLD Wbottom before forming the new
top, then copies OLD Wtop into the new bottom. Forward state updates
retain c and put the old current profile into the previous slot. Only
M-1 updates are needed for the M correctly ordered derivative factors.

certificate.py validates positive exact source bounds, the fixed anchor
and global output inequalities before allowing range intersections.
Its row-weight/column-weight and profile flattening order matches the
declared coordinate order. The parser and producer agree on every
strict schema field; Boolean integer impostors and floating endpoints
are rejected. Adaptive choice compares ALL nondegenerate source
parameter/state intervals by exact cross products, preserves the first
tie, and uses exact unrounded rational midpoints. Both closed children
are pushed with left-first processing. A failed reciprocal or norm
test never accepts a leaf. Depth/budget exhaustion preserves unresolved
branches as INCONCLUSIVE. PASS requires an empty pending stack and
complete full-tree accounting, not a diagnostic digest or partial set
of accepted leaves. Time budgets are explicitly cooperative between
node evaluations, as the report says.

The profile/probability caps are enclosure tightenings, not derivatives
of a clipped map. Their physical premises are validated beforehand.
Source positivity is an exact rational fact even when outward dyadic
enclosures touch zero; every actual reciprocal still needs its own
strict positive interval guard. Frozen primitive operations use signed
floor/ceil rounding, preserve the reciprocal guard for a zero numerator
and compute the accepted operator norm as an exact integer row sum.

run_candidate.py checks the pinned mathematics before emission/checking,
requires the implementation's four operative files in its source packet,
checks the recipe hash and rechecks all pins after execution. Raw
artifacts stay under .work. The emitted diagonal-box recipe is exactly
the reviewed independent-increment target with the fixed rational
absorber. Its output distinguishes a complete cover from INCONCLUSIVE
and leaves independent replay/physical Lean gates explicit. The
mathematical API uses a Recipe from the validated factory, which both
provided caller paths honor; no arbitrary unvalidated dataclass is
treated as trusted input by the runner.

check_interval_graph.py has an independent mathematical expectation:
it differentiates the raw positive column denominators directly,
subtracts the anchor row and uses ordinary dense Fraction matrix
products. It does not reuse the production pi/alpha formula or the
factored companion multiplication for that expectation. All input
points are checked inside a globally proved profile box before caps.
The four models include unequal raw row/column totals and a different
anchor/column count. The control's scope is point derivative inclusion,
not all-start convergence or a complete adaptive cover.

No project module was imported and none of these files, cells or point
controls was executed for this audit. Root owns the first controls and
later candidate runs. This source read supplies no actual numerical
certificate, positive perturbation radius or new convergence instance.
