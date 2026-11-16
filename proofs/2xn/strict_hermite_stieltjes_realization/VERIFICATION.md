# Lean semantics of the strict Hermite witness construction

Agent3, 2026-11-16 UTC. All eleven new sources compiled individually
with only the standard axioms `propext`, `Classical.choice`, and
`Quot.sound`. Both canonical whole-driver empty-cache replays and
both independent full semantic/source reviews passed.
The mathematical input is the complete [strict realization proof](PROOF.md).

## The exact formal conclusion

The generic interpolation theorem accepts distinct positive knots
`x`, real values `q,d`, and positive mass `R`. Its two strict matrix
premises are precisely the augmented mass matrix `hermiteB R x q d`
and `loewner1 x q d`. It constructs a nonempty finite collection of
strictly positive poles and strictly positive masses, at most one
more than the number of knots. The masses sum to exactly `R` and
their value and squared-denominator moment sums are exactly `q,d`
at every knot. No positivity of the supplied values or jets and no
physical measure are assumed in order to obtain that collection.

The periodic clients additionally accept positive rho and the exact
linear phase equations. The finite-period client uses `Fin p`,
with positive p, injective positive phase values and at least two
distinct phase indices. It constructs one finite column set `S`,
positive column masses `c`, a positive actual input matrix `M`,
positive row marginals `r`, and a positive original auxiliary start
`v`. Both marginal totals are the supplied `R`, the row ratio is
exactly rho, and the actual iterated BDRS matrices do not converge.
The six-state client has total one and at most seven columns, so
both supplied marginals are positive probabilities.

These are conditional feasibility-to-witness theorems. They do not
assert that a nonconstant strict feasible point exists. The formal
tops do not assert a singular converse, rational physical data,
exactly seven distinct poles, a least matrix-tail period, stability,
global two-row convergence, a solver answer, or a theorem about
parsing the emitted SMT input.

## Matrix construction and finite spectral measure

[PencilAlgebra.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/PencilAlgebra.lean)
defines the actual pencil value and its B-quadratic resolvent jet.
It proves that an interpolation column gives the corresponding
value and diagonal jet, and that source `B*e0` has mass `B00`.

[HermitePencilData.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/HermitePencilData.lean)
defines both Loewner matrices and the augmented A/B data. For every
pair of knots it proves `G1(j,i)+x(i)*G0(j,i)=q(j)`, including the
diagonal case. This discharges all interpolation-column obligations
at the same source `(R,q)`.

[SchurPositive.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/SchurPositive.lean)
proves A positive definite from G1 positive definite. Its upper-left
entry is exactly `r^T G1^-1 r+1`. The proof expands the quadratic
form into a G1-square plus the square of the zeroth coordinate.
There is no extra undisclosed A-positivity certificate premise.

[PencilWhitening.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/PencilWhitening.lean)
obtains an invertible symmetric positive square root from Mathlib's
matrix continuous functional calculus. Inverse-square-root
congruence gives unit mass matrix and preserves the SAME pencil
value, quadratic jet, and total mass. All inverse identities have
their invertibility hypotheses discharged by positive definiteness.

[SpectralMoments.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/SpectralMoments.lean)
uses Mathlib's finite real Hermitian spectral theorem. Every pole
is a positive eigenvalue; every residue is a squared real coordinate
in the orthonormal eigenbasis. Direct matrix identities prove the
value sum, squared-denominator jet sum and total mass using the same
residue vector. The theorem does not take a spectral representation
as a new hypothesis.

[StrictInterpolation.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/StrictInterpolation.lean)
composes these results and removes precisely the zero residues by
filtering a finite index set. The sum identities remain exact. A
positive prescribed mass makes the surviving set nonempty. No zero
mass, negative mass, zero pole or infinite pole enters the physical
construction.

## Physical scalar equations and original initialization

[HermiteResponse.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/HermiteResponse.lean)
turns the filtered finite set into its genuine finite column type.
With `k=1/s`, it proves the exact response identity

```
E(rho,y,x,z,1/s)
  = -rho + (z-rho*y+2*rho*x)/(x+s)
         + (y-x)*(z+rho*x)/(x+s)^2.
```

Consequently the linear phase equation is exactly the actual scalar
transition `scalarMap k c rho x y=z`, through the already frozen
positive-column equation equivalence. The row and column denominator
positivity is supplied by the same positive poles and masses.

[HermitePeriodicWitness.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/HermitePeriodicWitness.lean)
allows a periodic map from natural times into the distinct knot set;
repeated current values at different phases are permitted in this
generic client. Its nonconstant-word premise is explicit. It invokes
the frozen scalar-cycle original realization on this SAME physical
kernel and recurrence. The actual seed uses `K*diag(profile(X1))`
and positive auxiliary start `profile(X1)/profile(X0)`. Thus the
conclusion concerns the original algorithm from a valid initialization,
not just a periodic pair elsewhere in an unrelated state space.

[FiniteHermiteWitness.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/FiniteHermiteWitness.lean)
discharges the infinite recurrence and period by reducing natural
indices modulo p. The finite equations use previous index i, current
index i+1, and next index i+2. They include all cyclic phases.

[SixHermiteWitness.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/SixHermiteWitness.lean)
reindexes those equations into the current-index orientation of the
strict six-word query: predecessor i+5 and successor i+1 modulo six.
Every reindexing is proved by finite cases. The six knots remain
distinct and positive assumptions; a query's strict order must
supply those assumptions.

[CholeskyPositive.lean](../../../lean/2xn/strict_hermite_stieltjes_realization/CholeskyPositive.lean)
provides the generic certificate lemma for lower triangular factors
with positive diagonal. Their determinant is nonzero, so `L*L^T` is
positive definite. This matches the strict query's matrix certificate
mechanism. It is distinct from a formal parser-to-query AST theorem;
the emitted constraints and the alternative off-diagonal formulas
have their separately recorded complete source audits.

## Frozen closure and replay

The [source manifest](../../../results/2xn/strict_hermite_stieltjes_realization/LEAN_SOURCE_MANIFEST.json)
pins 21 Lean modules and four drivers, SHA-256
`a3c819e42e7f403a4677de21e34c988a93c1949fe4d7e31f7b6f7fd86304bd15`.
Ten inherited modules are the unchanged actual scalar/original
realization closure. The eleven new sources are exactly the files
described above. The [canonical driver](../../../code/2xn/strict_hermite_stieltjes_realization/check_lean.sh)
rebuilds that whole closure with single-threaded Lean.

The Agent3 cold replay used the separate initially empty
cache `.work/agent3-strict-hermite-isolated`, with unique log
`.work/agent3-strict-hermite-cold.log`. It passed EXIT0 on
2026-11-16 at 16:07:29.030027–16:08:53.479064 UTC. All 25 main and
copied file hashes matched, all 21 module objects were nonempty,
and every printed axiom list was a subset of the standard three.
All seven named top theorems appeared in those records. See the
[whole-driver receipt](../../../results/2xn/strict_hermite_stieltjes_realization/AGENT3_REBUILD.json).
Independent root replay and peer audits must not be inferred from
this local record. Their separate evidence is now available:

* The [root whole-driver receipt](../../../results/2xn/strict_hermite_stieltjes_realization/ROOT_LEAN_REBUILD.json)
  records an independent empty-cache run on 2026-11-16 at
  16:08:07.822060–16:09:33.060433 UTC. All 25 frozen hashes matched;
  all 21 ordered module exits and objects passed; all seven top
  axiom lists are exactly the standard three. Its uniquely named
  log and cache are recorded there. The receipt filename is
  `ROOT_LEAN_REBUILD.json`, not the conventional `ROOT_REBUILD.json`.
* The [Agent2 full semantic audit](../../../results/2xn/strict_hermite_stieltjes_realization/AGENT2_LEAN_AUDIT.md)
  and [frozen check](../../../results/2xn/strict_hermite_stieltjes_realization/AGENT2_LEAN_FROZEN_CHECK.json)
  passed at 16:09:05.603440–16:09:05.606973 UTC.
* The [Agent4 full semantic audit](../../../results/2xn/strict_hermite_stieltjes_realization/AGENT4_LEAN_AUDIT.md)
  and [frozen check](../../../results/2xn/strict_hermite_stieltjes_realization/AGENT4_LEAN_FROZEN_CHECK.json)
  passed at 16:09:14 UTC. This review covered all eleven new modules,
  the inherited actual original-input client, drivers and scope prose.
