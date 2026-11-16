# Agent2 full universal period-six Lean source review

Final source/hash closure checked 2026-11-16
18:53:11.413708–18:53:11.417078 UTC. PASS for all nine complete new
source bodies and all39 files in the28-module closure. The manifest
SHA256 is `3112a3007abd93ede428f2df2ffbe702c45efde7921590da10617ea3a5f479f4`.
The exact per-file hashes and unchanged inherited closures are in
[AGENT2_FROZEN_CHECK.json](AGENT2_FROZEN_CHECK.json). No compiler or
solver was launched by this audit; the canonical fresh builds are
separately authored.

The source semantics match the complete
[analytic proof](../../../proofs/2xn/no_period_six/PROOF.md) and
[formal route](../../../proofs/2xn/no_period_six/FORMAL_ROUTE.md).

- `DualSixTemporalOrder` uses data for two different maps, transports
  a cycle to the reciprocal dual, and uses that dual in exactly the
  two finite extrema/opposite-order branches that need it. The full
  finite minimum/maximum case split and tied phase values are retained.
  There is no same-physical-map reciprocity premise.
- `AffineSixPieces`, `QuarticSixSeparator` and `OrderedSix` prove
  both affine endpoint bounds, all five coefficient signs, the exact
  positive numerator and denominator, the two strict products from
  the SAME actual phase equations, and the contradiction between
  positive finite column weights and two zero response means.
- `PhysicalSixData` supplies the actual monotonicity/restoring data,
  including strict nonconstant diagonal monotonicity. `NoSixScalar`
  handles constant ratios directly and otherwise normalizes the exact
  positive fixed scalar by k->s*k and x->x/s, with unchanged masses
  and rho. Its dual uses1/(s*k) and1/rho. Both normalized fixed points
  and the cross-model reciprocal identity are discharged.
- `ProjectiveNoSix` binds arbitrary positive projective six-profiles,
  positive phase gauges and the exact physical column update through
  the existing scalar-cycle reduction. Fin6 cyclic indexing retains
  repeated values. The conclusion is constant direction.
- `OriginalSixCurve` proves the exact positive scalar matrix curve
  and its injectivity at the SAME original input and auxiliary start,
  from the first original update onward.
- The FINAL `OriginalNoSix` extracts a generic positive periodic
  scalar-history lemma, correctly wraps phases0 and5 with the actual
  recurrence and six-periodicity, and proves all natural-number
  history values equal by six-step reduction. It then applies that
  lemma to the deterministic shifted original history. The added
  any-time corollary includes time zero: periodicity identifies the
  first tail matrix with its sixth successor, already in the constant
  post-update tail. Auxiliary periodicity is never assumed.

I also read the canonical driver, the before-use route and the source
generator. The driver lists the28-module dependency order. The
generator is not trusted in place of the generated proof bodies;
those bodies were read directly. Fifteen files shared with the frozen
one-sided closure and nineteen shared with the symmetric no-six
closure retain their prior byte hashes.

The formal statements exclude every nonconstant positive two-row
scalar six-word, positive projective six-profile, and actual original
matrix six-periodic tail starting at any time, for arbitrary finite
nonempty columns, positive data, positive starts and positive row
ratio. No uniformity, symmetry, phase distinction, rank condition or
unproved universal scalar-convergence assumption is required. The
statements do not prove unrestricted two-row convergence, exclude
higher periods, establish a solver verdict, parse a production query,
or authorize a live-source mutation.
