# Agent2 full original column-splitting and all-shape source audit

**2026-11-16 10:00–10:05 UTC — semantic/source audit: PASS.** Read
all three new sources PositiveColumnSplit, ColumnFailureLift and
AllLargeShapes completely. The exact copied-start formal scope
matches the analytic proof; wider analytic statements are kept separate.

The core defines expanded matrix entries beta_a*X_i,g(a), copied
auxiliary v_g(a), and marginal beta_a*c_g(a), with positive beta
and unit weight sum in each fiber. Its finite fiber identity makes
every original row normalization denominator identical. Column
denominators and masses acquire the same positive beta, which
cancels exactly. Both the matrix and auxiliary state update are
therefore intertwined, including time zero, and induction proves
this for every original update.

Aggregation by fiber sum is a continuous left inverse. It proves
matrix-lift injectivity, equivalence of every pair of phases, and
ordinary matrix convergence iff for copied starts. All periods and
least periods are genuinely preserved; the result does not merely
compare reduced-map profiles. The core algebra need not assume
base positivity/equal totals; the failure applications supply the
actual valid positive data and probability marginals separately.

IsOriginalSixCounterexample explicitly includes positive input,
row/column masses and start, both probability totals, six-tail
periodicity, injectivity of six actual matrix phases, every positive
tail period at least six, and nonconvergence. ColumnFailureLift
transfers every component. Its rational fiber-copy weights exist
by a surjection fixing old columns and sending extras to column0.

AllLargeShapes composes the independently proved compact-five and
compact-nine row-lift theorems with this copied-column construction.
Its two unconditional tops cover m>=12,n>=5 and m>=9,n>=6 with
suitable positive probability marginals and valid positive starts.
Copied row/column directions are allowed. Uniform row marginals,
uniform column marginals at every expanded n, full ordinary rank,
all-distinct rows/columns, arbitrary expanded starts, balanced-target
identification and cross-ratio preservation are not inserted as
explicit conclusions. The new analytic conic distinct-row extension
is a separate theorem.

All5 core files/3 Lean modules matched manifest
`f26a64455befc2f4ada2378f89abad66facfcbc33a2a58c72da56580e7b124d3`
at **10:05:31.828972–10:05:31.829271 UTC**:
[AGENT2_CORE_MANIFEST_REPLAY.json](AGENT2_CORE_MANIFEST_REPLAY.json).
All79 combined files/63 Lean modules matched
`572df8054054e5bc4e077345cd721a9d1b2b75a8e64a5dbe1aaa18256e09bea8`
at **10:05:31.829418–10:05:31.848855 UTC**:
[AGENT2_ALL_SHAPES_MANIFEST_REPLAY.json](AGENT2_ALL_SHAPES_MANIFEST_REPLAY.json).
Only propext, Classical.choice and Quot.sound are reported.

Agent3 separately records the empty-cache core rebuild and the
new-three-module composition atop source/object-checked freshly
rebuilt five-/nine-column dependencies. This audit starts no
duplicate compiler and does not relabel that reuse method as a
single empty-cache63-module compilation. A coordinator independent
fresh rebuild is separately tracked.
