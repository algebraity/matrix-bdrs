# Global two-row convergence when the cross-ratio is at most 676/25

Coordinator and Agents2–4, **2026-11-16 UTC**. The complete, independently rebuilt Lean theorem and
[eight-section analytic proof](../../../proofs/2xn/quadratic_crossratio_convergence/PROOF.md)
proves convergence for every positive **2×n** matrix K satisfying

`Gamma(K) = max_j(K_0j/K_1j) / min_j(K_0j/K_1j) <= 676/25`.

This includes equality, arbitrary finite nonempty column sets,
positive equal-total prescribed marginals and every positive
original auxiliary start. The limit has positive row and column
scaling factors and both prescribed marginals. Repeated ratios,
constant ratios, a single column and unnormalized positive column
masses are included. Full unrestricted 2×n convergence remains open.

The proof uses the same physical scalar map and a fixed quadratic
form on its two log-history coordinates. Tilting finite positive
probability weights by column ratios bounds each expectation
difference by `(21/31)^2 < 23/50`. The actual pair derivative
therefore has the form `[[alpha,-beta],[1,0]]` with
`0<=alpha<=23/25` and `0<=beta<=23/50`. For
`Q=[[5,-1],[-1,2]]`, all four rectangle corners satisfy
`A^T Q A <= (99/100) Q`; an exact interpolation identity extends
the inequality to the whole rectangle. Separate one-coordinate
mean value arguments give a global contraction between any two
states. The known positive equilibrium and the existing exact
original-history transfer finish the proof. No eventual-small-step,
vanishing-forcing or local-basin premise is assumed.

The proof was completed and independently read in full on
**18:49–18:50 UTC**. The
[Agent2](AGENT2_ANALYTIC_AUDIT.md),
[Agent3](AGENT3_ANALYTIC_AUDIT.md) and
[Agent4](AGENT4_ANALYTIC_AUDIT.md) analytic reviews pass.
Proof SHA256:
`d23dcb2d47c03902b9c27487222ba844e1830ce5526ce1a8c1f177729056525e`.
The [formal route](../../../proofs/2xn/quadratic_crossratio_convergence/FORMAL_ROUTE.md)
specifies finite probability bounds, literal physical derivatives,
the global finite-difference estimate and same-input original clients.
The complete specialized Lean proof is now **independently rebuilt**.
Its 24-module closure includes the literal physical derivatives and
same-original-matrix client, with no unresolved decay or universal
scalar-convergence premise.

The [exact checker](../../../code/2xn/quadratic_crossratio_convergence/check.py)
and [root receipt](ROOT_EXACT_CHECK.json) record ten universal
symbolic identities, all four exact positive-definite corner checks,
and twenty exact physical derivative controls, including boundary
and degenerate cases. The root run lasted
**18:51:28.691347–18:51:28.940363 UTC**. An
[independent Agent2 replay](AGENT2_EXACT_REPLAY.json) also passed.
The [independent Agent4 checker](../../../code/2xn/quadratic_crossratio_convergence/independent_agent4_check.py)
verifies fourteen universal identities and the four rational corners;
its [receipt](AGENT4_EXACT_REPLAY.json) records
**18:51:54.114–18:51:54.496 UTC**. The
[complete source gate](AGENT4_SOURCE_CHECK.json) passed for the final
proof, both checkers and formal route. These controls use Sympy 1.14.0
and exact integer/rational arithmetic, without floating-point
sampling, interval integration or a solver call. The universal
inequalities and convergence conclusion are proved in the analytic
text, rather than inferred from finite controls.

The [source manifest](SOURCE_MANIFEST.json) freezes this analytic
packet. No SAT/UNSAT search, numerical orbit or new production query
was run for this result. The shape is 2×n for arbitrary finite n;
the parameter region is exactly the contrast condition above,
with no fixed masses or orbit period. No three-row or three-column
global theorem follows from this two-dimensional argument. The
README is unchanged under the user's restriction to a full universal
2×n proof.

The [formal manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`cae40bdca2f52b911457dc55955d8c52e4ed9c5a390110dc2d94ddae0304e4fa`,
freezes 31 files and a 24-module canonical order, including seven new
sources totaling 644 lines. The
[semantic explanation](../../../proofs/2xn/quadratic_crossratio_convergence/VERIFICATION.md),
[formal audit](LEAN_AUDIT.md),
[root full-source gate](ROOT_LEAN_SOURCE_AUDIT.json),
[Agent2 gate](AGENT2_FROZEN_CHECK.json) and
[Agent4 gate](AGENT4_FROZEN_CHECK.json) match the complete theorem.

The [independent root whole24 empty-cache rebuild](ROOT_REBUILD.json)
passed **19:05:10.504151–19:07:57.406347 UTC**; the
[separate Agent3 whole24 empty-cache rebuild](AGENT3_REBUILD.json)
passed **19:05:03.122321–19:07:52.068579 UTC**. Both checked every
main/copied frozen hash, all 24 ordered compiler exits and fresh
objects, all 45 reported axiom lists and ten named final theorems.
Only `propext`, `Classical.choice` and `Quot.sound` appear. Compilation
used Lean 4.35.0. The final theorem is
`BDRS.TwoRow.Quadratic.original_converges_under_crossratio_cap`;
`original_converges_under_crossratio_twenty_seven` gives the convenient
inclusive integer cap. The geometric factor `(99/100)^n` is exported
for scalar log-pair energy; no additional matrix-norm rate or optimality
claim is made.
