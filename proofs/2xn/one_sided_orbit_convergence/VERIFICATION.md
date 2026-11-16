# Formal eventual-one-sided convergence for the actual two-row iteration

The three new sources prove the physical one-sided theorem and its
same-original-input consequence. The result is conditional on eventual
one-sidedness, rather than on an unresolved assertion that every scalar
history converges.

## Generic and actual scalar statements

`BDRS.OneSided.eventually_one_sided_converges` proves the order lemma
for a bounded real second-order recurrence. The previous argument is
weakly antitone; the diagonal strictly restores toward its fixed
point. A nonincreasing step above the fixed point persists. Otherwise
the history increases strictly. Bounded monotone convergence,
continuity and uniqueness of the diagonal fixed point settle both
cases; reflection handles the lower side. Fixed-axis visits and
constant maps are included without a strict-lag assumption.

`BDRS.TwoRow.OneSided.scalar_converges_of_eventually_one_sided`
discharges all those functional hypotheses for the exact physical
finite positive two-row scalar map. It proves global log-coordinate
continuity, actual previous antitonicity, fixed-data positive output
bounds, and diagonal restoring signs at every positive fixed point.
The bounded tail begins two scalar indices after an arbitrary
positive history; convergence then transfers across that finite
prefix. Column masses need not sum to one for this scalar statement.

## The same original matrix and auxiliary start

`originalQ K r c v` is the deterministic existing cumulative recurrence
with seeds `Q0=1/v` and `Q1=1`. Its seed is proved equal to the
literal original state `(K,v)`. The scalar history
`originalScalar K r c v n` is exactly
`rowRatio K r (extrap (originalQ K r c v) n)`.

`original_scalar_spec` proves positivity, the actual cumulative and
scalar recurrences, the same seed, and the original profile identity.
`original_converges_of_actual_scalar_limit` transfers a positive limit
of this one history through normalized cumulative factors and the
existing `R1_original` theorem. It constructs positive row/column
scaling factors, actual original matrix convergence, and both
prescribed marginals when their positive totals agree. It makes no
claim about every other scalar history.

The final physical theorem is
`BDRS.TwoRow.OneSided.original_converges_of_eventually_one_sided` in
[OriginalOneSided.lean](../../../lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean).
It obtains the scalar limit from the newly proved one-sided theorem
and then invokes that same-input transfer. The separate
`original_has_one_sided_convergence_threshold` constructs the
required positive diagonal equilibrium for every positive model.
`nonconvergence_forces_both_sides` proves that a nonconvergent actual
matrix orbit visits both strict scalar sides arbitrarily late. It
allows isolated fixed-point visits and asserts no adjacent strict
crossing at every passage.

No universal `hscalar` premise is assumed or invoked. The old
conditional `TwoRowConvergenceTransfer` module is not needed in the
new import closure; its same `R1_original` reconstruction argument is
specialized here to the deterministic actual history.

## Frozen closure and rebuild evidence

The complete canonical driver is
[check_lean.sh](../../../code/2xn/one_sided_orbit_convergence/check_lean.sh).
The [Lean manifest](../../../results/2xn/one_sided_orbit_convergence/LEAN_SOURCE_MANIFEST.json)
has SHA256
`262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478`:
14 Lean modules, 18 files, three new sources and eight reported tops.
All eleven inherited sources are unchanged. Both the accepted
analytic proof and the before-use [FORMAL_ROUTE.md](FORMAL_ROUTE.md)
are pinned. The older analytic `SOURCE_MANIFEST.json` remains
unchanged.

All three new modules compiled individually and every new top
reported only `propext`, `Classical.choice` and `Quot.sound`.
Agent3's complete canonical empty-cache fourteen-module replay
passed at **2026-11-16 18:05:10.296446–18:06:45.463360 UTC**.
All eighteen main/copied hashes matched; all fourteen ordered
compiler exits were zero and all objects were nonempty. Every one
of the eight named tops was found, and all 23 printed axiom reports
used only the standard three. See
[AGENT3_REBUILD.json](../../../results/2xn/one_sided_orbit_convergence/AGENT3_REBUILD.json).
The private tree/log have unique Agent3 names. Its compiler handle
was consumed with exit zero and no job remains.

The coordinator independently ran the complete canonical driver from
another empty private cache at
**18:05:07.654055–18:06:33.253495 UTC**. It verified the same eighteen
main/copied hashes, fourteen ordered zero exits and objects, eight
named top axiom reports and all 23 intermediate reports. See
[ROOT_REBUILD.json](../../../results/2xn/one_sided_orbit_convergence/ROOT_REBUILD.json).
Agent2's full three-source and frozen-hash audit passed at 18:06:10
UTC; Agent4's separate full gate passed at 18:06:13 UTC. Neither
peer repeated the compiler run.

## Remaining scope

This closure proves neither global two-row convergence nor absence
of all nonconstant cycles or recurrent alternating excursions. It
contains no uniform excursion-length bound, local-basin premise,
threshold forcing summability, energy theorem, topological area or
index theorem, numerical certificate, or solver result. Those
analytic companions retain their separate proof and verification
status. The README is unchanged by this result.
