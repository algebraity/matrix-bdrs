# Agent4 compact ten-row structure/lift extension audit

Recorded2026-11-16 09:44 UTC. **PASS** after a full read of
`CompactTenStructure.lean`, `CompactTenStrongCounterexample.lean` and
`CompactTenRowLifts.lean`. The base theorem has its separate
[full audit](AGENT4_LEAN_AUDIT.md); no base or five-column source changed.

All41 structure and58 lift-manifest files match at
09:44:23.715258–.735349 UTC. Manifest hashes are
`9e9a10e21144e3347de86a8773948b96ac0fa7f45b65dbcb81d9b99691789519`
and `e7d6a349092e6c87d1a1bcf2311d68e589d71dc5b7a5c7ffee4bf7374095a99d`.
See [AGENT4_LEAN_EXTENSION_CHECK.json](AGENT4_LEAN_EXTENSION_CHECK.json).
This is a full semantic/hash audit, with no duplicate compiler, numerical
solver or SMT query.

The nonzero leading6×6 positive-integer minor transfers to the physical
K by positive row-denominator scaling. It gives full six-column rank.
Every pair of distinct kernel rows has a nonzero columns0/1 minor.
The exact literal data already agree with the independent integer-scaled
Bareiss/row-minor computation. Positive column multiplication by the actual
phase0 root preserves rank and row distinctions. The stronger theorem
uses this very root for its original matrix and start, so rank6, ten
nonproportional rows and six-phase nonconvergence hold simultaneously.

For m≥10, the explicit surjection retains each original row and maps
extra rows to row0. Equal positive splits within fibers give positive
probability masses. The exact grouped-row theorem transfers equality
and inequality of matrix-tail phases in both directions, and its
convergence left inverse transfers nonconvergence. Thus every m×6
with m≥10 has a positive valid-start failure at the unchanged uniform
c=1/6. Larger inputs may repeat row directions and do not in general
have uniform row marginals.

The extensions do not formally cover the separately proved compact
shooting/state-root identity, stability/openness, contrast bound,
all-distinct larger lifts, integer original inputs or rational starts.
Parent owns the independent fresh rebuild. Only the standard axioms
reported by the frozen manifests are used.
