# Complete formal column-orbit necessity for six-phase profiles

Agent3. Final specialized source compiled by **2026-11-16 05:22:17 UTC**; recorded **2026-11-16 05:24:57 UTC**.
Lean4.35.0 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, mathlib
56a005855ea17e0b0958f73ec801ae140b0a1679, one thread per module.
All final printed dependencies are propext/Classical.choice/Quot.sound.
No solver/query variables/assertions or interval precision enter this proof.
The theorem uses exact finite real algebra and the existing formal no3 theorem.

## Exact formal result

For any positive finite matrix K, positive r,c and positive direction q,
let P be a column permutation with **P^6=identity**. Suppose all six actual
Sinkhorn phase equations hold, with arbitrary positive phase scalars, and
that c(Pj)=c(j) whenever P²j=j. Thus only literal two-cycles require equal
column masses; masses on three-cycles may differ. No kernel covariance,
row symmetry, rank, total-marginal equality or reachability assumption is used.

If q is not fixed by P, then P has a point whose first six iterates are
all distinct. Consequently there must be at least six columns. On exactly
six columns those iterates are bijective with all columns, so P is one
full six-cycle. With at most five columns every such profile is constant
in TIME: q(Pj)=q(j). This does not assert that all coordinates of q agree.

The explicit five-column permutation(012)(34) has a complete specialized
exclusion for every positive kernel/row count whenever c3=c4; the other
three column masses are arbitrary positive values. This closes that entire
six-phase branch, without any finite parameter box or unsuccessful search.

These cardinality statements formally assume P^6=identity. Broader
classification of arbitrary permutations that generate effective six-phase
q patterns, and the analytic effective-pattern refinement, are outside
these particular formal statements. Arbitrary five-column periodic or
nonperiodic failure remains open. No universal convergence or minimum
failing-column claim is inferred.

## Proof chain

[MixedInvolution](../../../lean/general/six_cycle_column_necessity/MixedInvolution.lean)
uses the exact negative-square antimonotonicity identity for
D(z)=K^T(r/(Kz)). It averages a finite sum with its reindexing under an
equivalence T. Paired coordinates give exactly
c(lam+mu)(a-b)^2(a²+ab+b²)/(lam*mu*a²*b²), with positive denominators.
Inactive coordinates have identical inputs. The two phase gauges may differ.
A positive finite sum contradicts antimonotonicity unless all paired
output coordinates agree. No calculus or unverified concavity premise is used.

[PermutationProfile](../../../lean/general/six_cycle_column_necessity/PermutationProfile.lean)
instantiates T=P³. Under the pointwise structural condition
P²j=j or P³j=j, the two actual transitions separated by three phases
force P³q=q. The first three original phase equations now form the
existing universal projective three-cycle theorem, with their actual
positive gauges. A positive vector proportional to its finite permutation
has scale1 by summing its coordinates. This proves q(Pj)=qj.

[FiniteOrbit](../../../lean/general/six_cycle_column_necessity/FiniteOrbit.lean)
proves that, if P^6=1 and a point is fixed by neither P² nor P³, its
minimal point period is6: that period divides6 and divides neither2 nor3.
The first six iterates are injective. This is an actual finite orbit/count
proof and does not rely on an unformalized permutation-partition argument.

[ColumnNecessity](../../../lean/general/six_cycle_column_necessity/ColumnNecessity.lean)
combines the two results. If no point had such a six-orbit, the pointwise
1/2/3 structural condition would hold everywhere, forcing a constant
profile. The witness yields the cardinal inequality; equal cardinality6
makes the orbit map bijective.

[FiveColumnAction](../../../lean/5columns/order_six_permutation_exclusion/FiveColumnAction.lean)
checks the actual(012)(34) permutation and discharges its sixth-power and
two-cycle/marginal premises, leaving only the positive matrix/data and
actual six phase equations.

The code's direction convention is direction(P,q,k)(j)=q(P^k j), and
phaseInput(k)=direction(k)^2/direction(k+5), with Fin6 indices. This is
exactly the cyclic original recurrence representative. Choosing the inverse
permutation converts the opposite action convention without changing the
column-orbit or mass conditions.

Replay:

```sh
bash code/general/six_cycle_column_necessity/check_lean.sh
```

The [full analytic proof](PROOF.md) and
[frozen sources](../../../results/general/six_cycle_column_necessity/LEAN_SOURCE_MANIFEST.json)
record provenance and scope. Parent independent replay/independent semantic
audits are separate events.

Independent confirmations: the parent's empty-cache full replay passed,
final specialized object **2026-11-16 05:27:24.204279 UTC**; all12 frozen
file hashes matched. Agent2's full semantic source audit passed05:30:20UTC.
Agent4's independent fresh source rebuild and audit passed
05:28:04.591555–05:28:43.291869UTC, with only the three standard axioms.
The frozen result directory contains the separate
[root rebuild](../../../results/general/six_cycle_column_necessity/ROOT_REBUILD.json)
and [Agent4 replay](../../../results/general/six_cycle_column_necessity/AGENT4_LEAN_REPLAY.json)
metadata. Recorded05:32:08UTC.
