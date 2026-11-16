# Independent compact12 Lean source and literal audit

Agent 4. Semantic review and exact literal replay completed
**2026-11-16 07:00 UTC**. This records source composition, not a new Lean
compilation. Agent 3 owns compilation and the final frozen manifest;
Agent 1 owns the independent complete rebuild.

The source snapshot consists of all ten files in
[lean/12x6/seed_parameter_six_cycle](../../../lean/12x6/seed_parameter_six_cycle/).
Every mathematical statement and proof composition in those files was
read in full. Long literal arrays were independently parsed in full by
a restrictive arithmetic/list/option AST evaluator, rather than sampled
or inspected through a truncated display. Its exact replay passed at
**07:00:18.471869–07:00:18.556599 UTC**. The complete ten-source snapshot
is pinned in [AGENT4_LEAN_LITERAL_REPLAY.json](AGENT4_LEAN_LITERAL_REPLAY.json);
the [independent auditor](../../../code/12x6/seed_parameter_six_cycle/independent_audit_lean.py)
uses exact unbounded Fraction arithmetic and no Lean or production parser.
No SMT solver, variables or assertions were used.

The semantic audit **passes** for this snapshot:

* `RationalNewton12` uses the separate compact model `93f6fc...`, two
  literal full-six row blocks, the correct six multiplicative controls,
  radius `10^-20` and the new exact q. Its geometric data, positive
  rational start, full rotation period and exact row count match the
  analytic proof. A root implies an actual counterexample through the
  already proved arbitrary-positive-real divisor-block theorem.
* `NormalizedNewton12` proves equality between the explicit seed/mass
  residual and the finite normalized-posterior model for every positive
  control tuple. There is no replacement of the actual nonlinear model
  by its first-order approximation. The padded interface contains exactly
  the twelve physical rows here; it introduces no zero-mass actual rows.
* `PosteriorTable12` proves every normalized center entry from the raw
  seed formula. `CenterIdentity12` then proves the six center residuals
  and 36 center derivatives from those posteriors and their control tags.
* `CenterPacket12` contains the exact C, J0, F0 and left inverse D.
  All 72 posterior, 6 F0, 36 J0, 36 C and 36 D literals independently
  match the audited data or exact inverse identities. Its C norm,
  center defect and displacement bounds have the correct norms and
  constants. The inverse identity is `D C=I`, exactly the injectivity
  premise required by the generic root theorem.
* `CertifiedRoot12` applies the fully proved normalized-posterior root
  theorem with `N=2^47`, `S=delta=10^-30`, `r=10^-20`. All remaining
  scalar inequalities are concrete rational goals. The resulting exact
  root has no external interval-library or assumed-root premise.
* `MinorCertificate12` covers all 132 ordered distinct row pairs with
  a rational strict relative product gap. The independent replay checks
  those stronger, uniform `1±r` gaps directly from all twelve shifted
  center rows. `StrictRows12` transports them throughout the full cube
  and through the actual positive column scaling.
* `DistinctModel12` uses the **same existential root** for the actual
  `CertifiedKernel` and row-direction statements. The latter predicate
  includes positive input/marginals/start, both probability totals,
  the actual original update at every time, six distinct matrix phases
  and nonconvergence. It is not merely a recurrence-only cycle.
* `Lift12` applies the previously proved exact positive-row subdivision
  to give failure for every integer row count at least twelve, with a
  fixed positive rational auxiliary start and uniform six-column masses.
  Its conclusion does not assert that all lifted rows are distinct.

I reread the complete generic `ModelRoot`, `PaddedOrbitModel`,
`OrbitCounterexample`, `RealCovariantSix` and `CovariantRowLift`
interfaces used in this composition. Their hypotheses align with the
concrete inputs above. The separately audited analytic proof and finite
exact data are in [AGENT4_AUDIT.md](AGENT4_AUDIT.md).

Agent 3 then completed the final distinct-row top at **07:00:16.921131
UTC** and the lift top at **07:00:19.461921 UTC**, reporting only the
standard three axioms. I independently checked every file in the frozen
root and lift manifests (35 and 56 files respectively); all match the
read/audited snapshot. See
[AGENT4_LEAN_MANIFEST_CHECK.json](AGENT4_LEAN_MANIFEST_CHECK.json).
This completes the independent semantic/data/hash audit. Agent 1's
independent full frozen-source root/lift rebuild then passed at
**07:07:32.724352 UTC**, with all 56 frozen files matching; see
[ROOT_REBUILD.json](ROOT_REBUILD.json). The complete compact twelve-row
counterexample and every-m≥12 row-lift theorem are therefore compiled,
independently semantically audited and independently rebuilt. The
original interval model and nonlinear robustness retain separate status.
