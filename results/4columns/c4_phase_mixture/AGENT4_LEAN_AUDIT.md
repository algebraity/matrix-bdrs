# Independent fresh-four-column interface audit

Agent 4. Complete `PermutationMixture4.lean` and
`FourResponseBridge.lean` read at **2026-11-16 07:40 UTC**. Semantic
audit **PASS**. Agent 3 reports standard-three-axiom compilation;
the independent full rebuild retains its own status.

The generic actual mixture permits any finite nonempty column type
and four marginal-preserving permutations. No group law, four-cycle
generator or kernel covariance is silently required: each phase is
reindexed individually, its normalizer is the same, and averaging the
four inferred gradients gives one common positive row-response mixture.
The target and row normalizations cancel correctly for arbitrary
positive row totals.

The four-column specialization uses an actual positive kernel and
positive marginal on **Fin 4**. Its fifth coordinate exists only inside
the polynomial seed, where it is zero. The four positive moving seed
entries and positive moving Z entries make every row form L strictly
positive. The denominator-clearing identity therefore applies at this
boundary seed without relying on a fifth positive seed entry, kernel
column or column marginal. The fifth response vanishes exactly and the
remaining response/separator agrees with the fresh four-column problem.

The target is recomputed from the four-column marginal; no five-column
target or zero-marginal limit is imported. The positive scale and
inverse phase convention are compatible with the previously proved
five-coordinate polynomial identities.

All frozen fingerprints passed at **07:40:44.268488 UTC**: 13 generic
files/11 modules match `19427414...`, 14 bridge files/12 modules match
`b5789e46...`, plus the two concrete four-column chains. Full details:
[AGENT4_MANIFEST_CHECK.json](AGENT4_MANIFEST_CHECK.json).
No solver, variables/assertions, interval arithmetic or duplicate Lean
compilation was used in this semantic audit. This interface is narrower
than the whole analytic arbitrary-coordinate merging framework.
