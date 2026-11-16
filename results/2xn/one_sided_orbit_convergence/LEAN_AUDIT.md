# Agent3: physical Lemma A Lean closure

The final theorem
`BDRS.TwoRow.OneSided.original_converges_of_eventually_one_sided`
proves convergence of the SAME positive original matrix/input and
auxiliary start whenever its deterministic actual scalar history is
eventually on one weak side of the positive diagonal equilibrium.
The limit has positive scaling factors and both prescribed positive
equal-total marginals. A positive equilibrium is constructed by a
separate top, and a nonconvergent original matrix history must visit
both strict scalar sides arbitrarily late.

The full formal scope and actual-history reconstruction are in
[VERIFICATION.md](../../../proofs/2xn/one_sided_orbit_convergence/VERIFICATION.md).
The accepted [analytic proof](../../../proofs/2xn/one_sided_orbit_convergence/PROOF.md)
and before-use [route](../../../proofs/2xn/one_sided_orbit_convergence/FORMAL_ROUTE.md)
are pinned by the [Lean manifest](LEAN_SOURCE_MANIFEST.json),
SHA256
`262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478`.
It binds fourteen modules and eighteen files. The three new bodies
have 499 lines; all eleven inherited sources are unchanged.

The generic order theorem uses weak previous antitonicity and strict
diagonal restoring signs, so it includes fixed-axis visits and the
constant-ratio physical case. The actual specialization proves its
global log continuity, positive finite output bounds and every order
premise. The canonical cumulative history has seeds `1/v,1`, and
its row-ratio history is the same witness used for the actual
profile and limit reconstruction. No alternative physical model or
unbound scalar reachability premise is introduced.

The unresolved universal `hscalar` premise from the older
conditional transfer theorem is neither assumed nor invoked. Its
module is absent from the new closure. `R1_original` is reused on
the exact actual cumulative history and its proved projective limit.

All three fresh modules compiled individually with standard-three
axiom reports. The complete canonical empty-cache replay
[AGENT3_REBUILD.json](AGENT3_REBUILD.json) passed at
**2026-11-16 18:05:10.296446–18:06:45.463360 UTC**, using the unique private
`.work/agent3-one-sided-cold-isolated` tree and
`.work/agent3-one-sided-cold.log`. All eighteen main/copied hashes,
fourteen ordered zero exits and nonempty objects, eight named tops
and all 23 standard-three-only axiom reports were checked. Session
87867 was consumed with exit zero; no own compiler job remains.

The coordinator's independent whole canonical empty-cache
[ROOT_REBUILD.json](ROOT_REBUILD.json) passed at
**18:05:07.654055–18:06:33.253495 UTC**, checking the same full
hash/order/object/top coverage. Both full three-source semantic and
frozen-hash gates are also closed: [Agent2](AGENT2_LEAN_AUDIT.md)
at 18:06:10 UTC and [Agent4](AGENT4_LEAN_AUDIT.md) at 18:06:13 UTC.
All eighteen frozen files remain unchanged.

This formal closure does not assert global two-row convergence,
force-budget summability, finite excursion bounds, a local basin,
an index/area theorem, a cycle exclusion or any solver conclusion.
All old sources and live search inputs remain frozen and unchanged.
