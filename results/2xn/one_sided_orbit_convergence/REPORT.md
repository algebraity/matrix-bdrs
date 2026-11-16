# Eventually one-sided two-row orbits converge

Agent2 and coordinator, 2026-11-16 UTC. The eventual-one-sided
convergence theorem now has a complete independently rebuilt Lean
proof for arbitrary finite positive two-row data and the SAME
positive original matrix/auxiliary start. It assumes that this
orbit's scalar history eventually remains on one weak side of its
positive diagonal fixed point. It proves convergence to a matrix
with positive scaling factors and both prescribed equal-total
marginals. No unresolved universal scalar-convergence premise is used.

The final physical theorem is
`BDRS.TwoRow.OneSided.original_converges_of_eventually_one_sided` in
[OriginalOneSided.lean](../../../lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean).
The same closure proves existence of a positive equilibrium and
that a nonconvergent actual original orbit visits both strict sides
arbitrarily late. The canonical cumulative seeds are exactly
`Q0=1/v,Q1=1`; their original input/start is proved equal to `(K,v)`.

The [formal semantic verification](../../../proofs/2xn/one_sided_orbit_convergence/VERIFICATION.md)
and [Lean audit](LEAN_AUDIT.md) explain the complete binding. The
[frozen manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478`,
pins fourteen Lean modules and eighteen files, including three new
sources. Root's [independent complete empty-cache rebuild](ROOT_REBUILD.json)
ran from **18:05:07.654055 to 18:06:33.253495 UTC**. All eighteen
original/copied hashes, fourteen ordered compiler exits and objects,
and eight designated standard three-axiom theorem reports passed.
Agent3's [separate cold replay](AGENT3_REBUILD.json) passed at
**18:06:45.463360 UTC**. The three new source bodies have complete
independent coordinator, Agent2 and Agent4 semantic audits.
Reproduce with the
[canonical driver](../../../code/2xn/one_sided_orbit_convergence/check_lean.sh).

No solver, numerical experiment, interval arithmetic or finite
calibration was used in this theorem.

The [complete proof](../../../proofs/2xn/one_sided_orbit_convergence/PROOF.md)
works for every finite positive two-row ratio/mass model and every
positive scalar start. A bounded tail which eventually remains on
either weak side of its unique fixed point converges to it. The
constant-ratio case is included separately. The same given original
matrix and auxiliary start then converge by the exact two-row reduction.

Consequently every nonconvergent original two-row orbit makes infinitely
many visits to both strict sides. Isolated visits exactly to the fixed
point are retained. The quadrant order and one-turn excursion claims
are proved from actual previous-antitonicity and diagonal restoration;
they do not rely only on a Jacobian sign pattern.

The proof addresses Lemma A in
[the human's new-ideas note](../../general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
It does not exclude perpetual alternating excursions, prove universal
two-row convergence, classify all limit sets or justify an index cut.
The quantitative uniform-excursion companion has complete analytic
reviews but is outside this formal closure, as are the energy and
topology arguments. No query or search outcome is asserted.
