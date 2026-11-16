# Universal two-row period-six exclusion: complete Lean proof

Coordinator, Agent2 and Agent4, **2026-11-16 UTC**. The
[complete proof](../../../proofs/2xn/no_period_six/PROOF.md) excludes
every nonconstant positive scalar period-six word of the actual
two-row BDRS map, for every finite positive column measure and every
positive row ratio. Repeated phase values are included. The exact
scalar/original reduction transfers this exclusion to nonconstant
positive projective six-cycles and actual matrix tails of period six.
The complete Lean binding includes the different row-dual model,
actual projective clients and original matrix tails beginning at
any time, including time zero. Two independent empty-cache rebuilds
have passed.

The key is an explicit opposite-phase separator. For the necessary
temporal order `0<a<=f<b<e<c<=d`, the actual equations give
`bf<ae` and `bd<ce`. With
`E1(k)=(1+ak)(ck-rho)/(1+bk)^2` and
`E4(k)=(1+dk)(fk-rho)/(1+ek)^2`, the numerator of
`bd E1(k)-ce E4(k)` has **five strictly positive coefficients**
for every `rho>0`. Both phase responses would have zero mean
under the SAME positive column masses, contradicting that strict
pointwise positivity.

All coefficient signs have full analytic proofs: two affine terms
are positive at both permitted endpoints of `d`, and the remaining
terms have explicit positive decompositions. The argument needs no
reciprocal symmetry, fixed-point normalization, uniform marginals,
numerical root or hypothesis about orbit stability. Row exchange
changes to a different positive physical model; the universal
separator applies to that model too. An older symmetric Lean order
interface cannot be reused by assuming same-map reciprocity.

[Agent2's full analytic review](AGENT2_ANALYTIC_AUDIT.md) and
[Agent4's independent review](AGENT4_ANALYTIC_AUDIT.md) passed for
proof SHA256
`d8413b77900144eb9f5defd9d903187aeb0d84cf1b8bb50cc90dbaf92b3cd70b`.
The [standalone independent coefficient checker](../../../code/2xn/no_period_six/independent_agent4_coefficients.py)
verifies fifteen universal polynomial/rational identities, including
all coefficients, positive decompositions, affine endpoints and
the actual phase denominator. Its
[Agent4 replay](AGENT4_COEFFICIENT_REPLAY.json) and
[root replay](ROOT_COEFFICIENT_REPLAY.json) both pass. The latter ran
**18:34:42.151376–18:34:42.554191 UTC**, using exact symbolic
arithmetic and no sampling, numerical integration or solver call.
The identities support the implementation; the stated inequalities
and finite-measure contradiction are proved in the analytic text.

Exploratory analysis of already excluded fixed profiles led to this
separator. The proof covers the whole stated parameter region and
does not infer universality from those samples. There is no SMT
SAT/UNSAT report, parameter box or interval precision for this
analytic theorem. The only orbit period here is six; the symbolic
variables are arbitrary positive real phase/kernel parameters.

Together with the earlier period-two through period-five exclusions,
this leaves periods seven and above and aperiodic nonconvergence
as open possibilities for two rows. **Universal 2×n convergence
remains open.** No README convergence entry has been added.

The [frozen formal source manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`3112a3007abd93ede428f2df2ffbe702c45efde7921590da10617ea3a5f479f4`,
contains 39 files and a canonical 28-module dependency order, with
nine new Lean sources totaling 1,046 lines. The
[verification explanation](../../../proofs/2xn/no_period_six/VERIFICATION.md), [formal semantic audit](LEAN_AUDIT.md),
[root full-source audit](ROOT_LEAN_SOURCE_AUDIT.json),
[Agent2 gate](AGENT2_FROZEN_CHECK.json) and
[Agent4 gate](AGENT4_FROZEN_CHECK.json) record the actual scope.
All inherited compiled sources are unchanged. The temporal argument
uses two genuinely different physical maps when it exchanges rows;
it assumes no reciprocal symmetry of a single map.

The [root canonical cold rebuild](ROOT_REBUILD.json) ran
**18:53:09.147927–18:56:23.375323 UTC**; the
[independent Agent3 cold rebuild](AGENT3_REBUILD.json) ran
**18:52:49.851149–18:56:04.976797 UTC**. Both verified all frozen
main/copied hashes, all 28 ordered compiler exits and fresh objects,
and eight final theorem axiom lists. All 53 reported axiom lists
contain only `propext`, `Classical.choice` and `Quot.sound`.
The compiler is Lean 4.35.0, with exact real arithmetic and no
interval/root premise or unchecked solver certificate.

The final original-algorithm theorem states that if a positive
two-row matrix sequence is six-periodic from any finite time,
then that tail is constant. Its proof derives the actual scalar
history from the same input and positive auxiliary start; it does
not assume auxiliary periodicity or a scalar convergence theorem.
This rules out minimal period six and every other nonconstant
period dividing six. It does not rule out asymptotic approaches
to longer cycles or aperiodic failure. The existing live queries
have not been changed, and no SMT UNSAT verdict is claimed.
