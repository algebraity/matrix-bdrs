# Agent4 independent seven-row certificate and physical-data audit

Recorded **2026-11-16T10:52:20.294066+00:00**. Fixed original
7x6 packet SHA256 `6c1a3d40db09839a0c45fac439caf5eb8cb75b7d4115cd280b0ee92c02863ab4`: **PASS**. Two independent
directed250-decimal-digit implementations, exact fixed-data provenance,
and integer full-rank/row-direction checks are complete.

The raw quotient-rule pair-map checker passed **2026-11-16T10:50:49.069364+00:00–2026-11-16T10:50:49.348941+00:00**.
The independently implemented posterior-monodromy checker passed
**2026-11-16T10:50:49.074551+00:00–2026-11-16T10:50:49.292379+00:00**. Neither relies on the numerical
continuation Jacobian. Both verify a strict self-map and contraction
on the positive normalized current-first pair box of relative radius
1e-20, with all15 distinct phase-direction pairs separated throughout
the box. The checkers are the previously fully source-audited generic
implementations; mpmath version is1.4.1. See
[raw replay](AGENT4_RAW_REPLAY.json) and
[posterior replay](AGENT4_POSTERIOR_REPLAY.json).

The exact trace/data check passed **2026-11-16T10:51:03.309859+00:00–2026-11-16T10:51:03.316466+00:00**.
Its source trace is `.work/orbits/remove8compact-flexible-drop_6.jsonl`:
physical source compact8c254, retained old rows0,1,2,3,4,5,7 and removed
row6. The final parameter is exactly1 and the discarded ACTUAL
probability is0. All frozen positive rational K/r/c entries match the
emitted candidate exactly. The probability sums are1, c is uniform1/6,
and both candidate current/previous directions are positive and last-
coordinate-normalized. Certificate-to-trace hash and runtime e3483c5c /
helper5ccd48cd provenance match. A further state correction is permitted;
no equality with the source8 state root or old trace iterate is inferred.
See [AGENT4_EXACT_DATA_CHECK.json](AGENT4_EXACT_DATA_CHECK.json).

The independent integer row-clearing/Bareiss calculation proves rank6.
All21 row pairs have a nonzero exact2x2 minor. A separate direct
all-row/all-column cross-ratio comparison gives the strict upper bound
2^272. These are properties of the FIXED rational physical kernel;
positive diagonal column recentering preserves them for the actual
input. See [AGENT4_FIXED_MATRIX_CHECK.json](AGENT4_FIXED_MATRIX_CHECK.json).
These structural checks are separate from interval root existence.

The normalized map is current-first: Phi(q,p)=(normalize S(q^2/p),q).
At its certified six-return root, choose actual original input
M_ij=K_ij*q_j and valid positive auxiliary start v_j=q_j/p_j.
The fully proved generic projective realization supplies every original
update and preserves all six direction distinctions as six distinct
matrix-tail phases, least tail period6 and nonconvergence. Its formal
scope is documented in the generic
[realization verification](../../../proofs/general/projective_cycle_realization/VERIFICATION.md);
the present concrete interval existence/literal binding remains
separate. Actual M and v depend on the real root and are not asserted
to be rational or integer.

This is an original7-row model, separate from any rounded compact7
model. No source8 stability, attracting cycle, open set of bad starts,
minimum-row assertion or column-permutation structure is transferred.
The search itself was parent-owned; this audit added no search worker,
solver or Lean compilation. Shape7x6, period6, ten state unknowns;
SMT assertion count/version not applicable; interval precision250 digits
and exact integer/Fraction provenance/structure arithmetic.

Full read of all four sections of the final specialized [analytic application](../../../proofs/7x6/remove_row_6_from_compact_eight_six_cycle/PROOF.md), SHA256 `2b7bbab81e297716b93435a3782097f05d6ef538bbd0153000aad5360842aec2`, also **PASS**, recorded 2026-11-16T10:55:58.843027+00:00. The ten-state chart, scalar-gauge induction, six matrix-phase distinctions, exact structural transfer and analytic copying scopes all match the certified model.
