# Literal auxiliary log drift

**Complete analytic proof; full Agent3/4 reviews PASS.** See
[AGENT3_AUDIT.md](AGENT3_AUDIT.md) and [AGENT4_AUDIT.md](AGENT4_AUDIT.md).
[PROOF.md](../../../proofs/general/auxiliary_log_drift/PROOF.md)
derives the exact KL gain in the weighted logarithmic mean of the
literal original auxiliary. Together with the previously audited
local convergence theorem and compact projective image, it proves
bounded auxiliary log mean iff matrix convergence, and exponential
growth of every literal auxiliary component along any bad
trajectory for fixed input/marginals.

Nonconstant exact direction cycles have product of phase gauges>1,
with exact KL identity. Arbitrary scalar normalization of stored
auxiliaries changes this statistic. No new numerical test, cycle
cut, global convergence conclusion or specialized Lean promotion
is claimed. The elementary KL/cycle identities are separately
scoped from the stronger convergence/growth consequences, which
use the prior local theorem. Parent requested full independent
reviews; no production cut before formal binding.

The elementary actual-step/all-iteration KL gain, monotonicity and
equality, and exact finite-phase product identity/strict>1 now
have a compiled standard-axiom Lean chain. The full independent
[Agent2 source/hash audit](AGENT2_ELEMENTARY_LEAN_AUDIT.md)
matched17 frozen files/15 modules at11:44:52 UTC. Independent
cold replay is separately tracked. The stronger convergence and
uniform exponential-growth conclusions retain their analytic status; the separately bound compact7 quantitative gain is linked below; this
partial formal milestone does not promote all of the report at once.

A separate compiled scalar extension now proves the exact literal
gauge-prefix formula, automatic gauge periodicity, p-step multiplier
and kth powers, with strict same-phase growth CONDITIONAL on the
product exceeding one. Full [Agent2 semantic/hash audit](AGENT2_SCALAR_LEAN_AUDIT.md)
matched20 files/17 modules at11:58:36 UTC. Its precise assumptions
and indexing, and independent cold replay, remain separate from
the stronger all-bad-trajectory theorem; the point multiplier now has its own separate full closure.

Root independent complete empty-cache15-module replay **PASS11:50:23.969248 UTC**, matching all17 frozen96e0765c files. [ROOT_ELEMENTARY_REBUILD.json](ROOT_ELEMENTARY_REBUILD.json) records the exact scope and unique root log. Both full source/semantic audits passed. This closes the elementary actual-step/iterate and finite-cycle identities; it does not promote the stronger convergence/exponential-growth theorem. The Euler-eliminated product inequality by itself is automatic for arbitrary positive projectively nonconstant periodic profiles, so no additional profile exclusion or solver-performance claim follows. No new production cut was installed.

Root's independent [scalar extension replay](ROOT_SCALAR_REBUILD.json)
passed **12:08:36.184858 UTC**, matching all 20 frozen files in
manifest3ade606f. It reuses the byte-verified 15-module fresh core and
independently compiles ProjectiveLift and OriginalCycleScalars in a
private cache with a unique root log. This is complete dependency
coverage through the cold core plus both added modules, rather than
a second whole-driver cold run. Full [Agent4 semantic/source audit](AGENT4_LEAN_SCALAR_AUDIT.md)
also passed **12:12:02 UTC**. The exact original-prefix, periodic
multiplier, p-step and kth-power formulas are formally covered; the
stronger arbitrary-bad-trajectory theorem remains analytic. The quantitative seven-row Lambda>2^22 claim has since received its separate full point binding below.

The [seven-row quantitative application](../../7x6/phase_advance_structure/AUXILIARY_GAIN.md) now proves the full same-root original-algorithm statement: Lambda>2^22 and v_after(n+6)=Lambda*v_after(n) for every n≥0 and coordinate, together with least-six distinct nonconvergent actual matrix phases. [Root's independent check](../../7x6/phase_advance_structure/ROOT_GAIN_REBUILD.json) passed12:33:19.965576 UTC, all60 frozen files/48-module closure covered by44 byte-verified fresh dependency objects plus four newly compiled modules. Full peer semantic audits pass. This is a concrete cycle theorem; the stronger convergence characterization/exponential growth of every bad trajectory remains analytic.
