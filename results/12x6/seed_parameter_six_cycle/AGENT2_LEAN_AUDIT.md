# Independent semantic audit of compact twelve-row root and row lifts

Agent 2. Recorded **2026-11-16 07:02 UTC**. Full source review passes.
Agent 3's final distinct-row top compiled **07:00:16.921131 UTC** and
Lift12 compiled **07:00:19.461921 UTC**, each with only `propext`,
`Classical.choice` and `Quot.sound`. Parent's fully independent rebuild
is separate evidence. I did not duplicate that compilation.

I read all nine new root/minor modules and the final Lift12 wrapper,
then checked every frozen file in both manifests: **35/35 root files**
and **56/56 lift files** match their recorded SHA256 values. The root
manifest is `c1eff4ec5a83261e8674096b64b5ad33513b32f7d66ec1424363660409198fb9`;
the lift manifest is
`ee8aab0d498043dd8f9fd6b137119832755d5c9c2813f8e7522a9929e7976ed9`.

The concrete exact compact model remains
`93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee`,
not the older interval model `17e2828891...`. My independent posterior
reconstruction matched its 72 center posteriors, six residual values
and 36 derivative entries. My separate custom Lean literal parser then
matched every q/seed/control/target/initial-factor/start literal, all
posterior and center/preconditioner tables, all 36 exact inverse
identities and all 132 ordered relative minor gaps. The source-data
replay passed **06:57:34.185021–06:57:34.248974 UTC**; its
[record](AGENT2_LEAN_LITERAL_AUDIT.json) identifies the nine-source snapshot.
The independent checker imports no Lean emitter or production numerical
code; the earlier [finite audit](AGENT2_COMPACT_REPLAY.json) also imports
no production residual/Jacobian implementation.

`NormalizedNewton12` identifies its actual positive two-block residual
with the generic normalized affine-posterior model. Both lengths are six,
so all twelve private rows are actual rows; no zero-mass dummy row enters
the matrix theorem. `CenterIdentity12` proves the exact value and Jacobian
identities. `CenterPacket12` proves the rational inverse, preconditioner
norm at most2^47, center defect and displacement at most10^-30.
`CertifiedRoot12` discharges every condition of the generic360r root
theorem on radius10^-20. There is no root, derivative, interval enclosure,
contraction or reachability premise left in its top theorem.

The generic positive-real orbit theorem then supplies positive M and r,
uniform c=1/6, probability marginal totals, a positive rational auxiliary
start, the all-time original update formula, six distinct matrix phases,
and nonconvergence. `StrictRows12` proves nonzero two-coordinate minors
throughout the cube by ordinary kernel-evaluated rational finite checks;
`DistinctModel12` uses the SAME root for all row distinctions and failure.
The matrix, unknown seeds and row masses are real, not asserted rational.

`Lift12.counterexample_for_every_m_ge_twelve` quantifies over every
literal `Fin m` with m≥12. It invokes the previously audited positive-row
subdivision theorem at the compact12 root. Its statement includes positive
actual M, positive probability r, uniform c, the same valid positive
start, exact six-periodic matrix tail, six distinct phases and actual
nonconvergence. It does not claim all larger-row directions are distinct;
these copies can repeat directions. No uniform-row, attraction,
conditioning, robustness or minimum-row theorem is present.

The [verification report](../../../proofs/12x6/seed_parameter_six_cycle/VERIFICATION.md)
and frozen root/lift manifests document compilation and semantic scope.
The original interval model remains separately interval-certified and is
not made kernel-certified by this different compact model.
