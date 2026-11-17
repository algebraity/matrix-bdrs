# Convergence for all strictly positive matrices of rank at most two

Coordinator and Agents2–4, **2026-11-16 23:43 UTC**. The complete
[eight-section analytic proof](../../../proofs/general/rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md)
establishes convergence for every strictly positive finite matrix of
ordinary rank at most two, arbitrary positive equal-total target
marginals, and every positive original auxiliary start. The limit is a
positive diagonal scaling of the same original matrix and has both
original prescribed marginals. This includes all two-row and two-column
matrices and the entire rank-two part of3×3,3×n andm×3.

The final source SHA256 is
`c769cd100024b83d3ee815b57239c538d4719df473ccad8002d1d2f22aa045de`.
All three independent full mathematical reviews pass:
[Agent2](AGENT2_CHORD_GLOBAL_ANALYTIC_AUDIT.json) at22:44:04UTC,
[Agent4](AGENT4_CHORD_GLOBAL_ANALYTIC_AUDIT.json) at22:44:12UTC,
and [Agent3](AGENT3_CHORD_GLOBAL_ANALYTIC_AUDIT.json) at22:45:30UTC.
The complete proof was written before specialized implementation.
Its exact binding, full checker-source and independent replay gates now
pass. The complete specialized Lean theorem for this mixed-row result
also passes all source reviews and two independent whole-closure builds
from empty project caches. Its formal verification is separate from the
earlier pure-two-row package.

The positive rank-two factorization uses two attained actual row
directions. After one positive column gauge it has the form
`Khat_ij=A_i+B_i*k_j`, with nonnegative A,B, attained pure endpoint
rows and strictly positive, nonconstant k. The exact original
cumulative-column seeds and auxiliary start survive that gauge.
Every output lies on the same positive column profile
`c_j/(1+k_j*x)`. Mixed physical rows change its scalar response from
the pure-two-row formula to `Phi(m)=V(m)/U(m)`.

The new calculation proves a uniform bound for this actual mixed
response. Put `l=min k`, `b=max k`, `Delta=b-l`, and
`lambda_i=Delta*B_i/(A_i+l*B_i)` in`[0,Delta/l]`.
In the ordinary affine mean z, the endpoint output is the ratio

`sum_i r_i*(1+lambda_i)/(1+lambda_i*z)`

to `sum_i r_i/(1+lambda_i*z)`.

The derivative with respect to mean logodds is a positive covariance
of increasing observations under the same finite row probabilities.
It is at most `Delta/b<1`. The unchanged column chain rule therefore
gives the global diagonal-times-tangent-correlation bound needed by
the [matching chord-energy theorem](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md).
All its kernel, reflection, turn, rest and finite-speed arguments
transfer. Strict compact descent then covers the entire history,
including aperiodic trajectories.

At the fixed profile, the two exact mass identities give `U=W`.
The proof supplies explicit positive original row and column factors
and the literal scale-invariant matrix completion. Neither a transpose
of the algorithm, an individual physical-row-ratio interpretation for
mixed rows, nor a universal convergence premise is substituted for
these identities. Rank-one data have a separate constant-direction
branch.

The [before-use binding route](../../../proofs/general/rank_two_arc_reflection/CHORD_BINDING_ROUTE.md)
specifies exact mixed-response derivatives, same-model normalized
products, original gauge identities, constructed fixed marginals and
a bounded two-update original prefix. Its
[root mathematical audit](ROOT_CHORD_BINDING_ANALYTIC_AUDIT.json)
passes. The author's [exact calibration](CHORD_EXACT_CHECK.json)
passed22:56:19.188730–22:56:19.439372UTC. The root's single
[independent replay](ROOT_CHORD_EXACT_REPLAY.json) passed
22:57:23.889495–22:57:24.029590UTC, actual exit0.
The [full source/replay gate](ROOT_CHORD_SOURCE_CHECK.json) verifies all
six [frozen pins](CHORD_SOURCE_MANIFEST.json) and every non-time author
field. Agent4's independent
[checker-source audit](AGENT4_CHORD_CALIBRATION_AUDIT.md) also passes.
Eight universal identities and three declared models with original
target totals1,3,7 check the mixed derivative/global product, literal
positive column gauges and fixed-profile factors. Two literal original
updates and a separate rank-one guard check the actual prefix.
These finite controls do not replace the universal proof.
No energy integral, numerical sign, orbit search, solver variable or
period condition supports this theorem. General rank-three convergence
remains open.

The final unconditional formal theorem is
`BDRS.RankTwoArc.original_rank_at_most_two_converges` in
[RankTwoConvergence.lean](../../../lean/general/rank_two_arc_reflection/RankTwoConvergence.lean).
Its hypotheses are only finite nonempty index types, positivity of the
original matrix, targets and auxiliary start, equal target totals, and
ordinary `Matrix.rank <= 2`. The factorization is derived from that rank
bound. Every mixed-row response condition, strict chord-energy descent,
actual compact absorber and original matrix completion is proved within
its dependency closure. No supplied scalar limit, factorization, energy
budget, symmetry, balance, contrast or periodicity condition remains.

All 100 files in the [frozen manifest](CHORD_LEAN_SOURCE_MANIFEST.json)
match. The canonical 89-module driver has two independent whole builds:
[Agent3](AGENT3_CHORD_LEAN_REBUILD.json),
23:33:01.562418–23:38:36.108431 UTC, and
[root](ROOT_CHORD_LEAN_REBUILD.json),
23:36:08.669771–23:41:45.121810 UTC. Both actual compiler processes
finished with exit 0 and were consumed by their owners. Each build checks
89 ordered zero exits and nonempty objects, 268 standard-axiom reports,
and all 20 named tops using exactly `propext`, `Classical.choice` and
`Quot.sound`. All 85 earlier two-row reference files remain unchanged.
The full 16 new source bodies, 2,062 lines, canonical driver and actual
133 local import edges have independent
[root](ROOT_CHORD_LEAN_AUDIT.md),
[Agent2](AGENT2_CHORD_LEAN_AUDIT.md) and
[Agent4](AGENT4_CHORD_LEAN_AUDIT.md) reviews.
The [final gate receipt](ROOT_CHORD_FINAL_GATES.json) records this
complete formal closure. No additional README edit is made for the
broader rank theorem.
