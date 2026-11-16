# Independent semantic and frozen-source audit

Agent2, 2026-11-16 16:09 UTC. **PASS.** I fully read all eleven new
Lean modules in the frozen manifest, together with the inherited explicit
scalar-cycle/original-problem realization. This audit did not run another
compiler. The coordinator and Agent3 own the independent compiler replays.

The [exact hash record](AGENT2_LEAN_FROZEN_CHECK.json) checked all 25 frozen
files and all 21 local modules, with manifest SHA256
`a3c819e42e7f403a4677de21e34c988a93c1949fe4d7e31f7b6f7fd86304bd15`.
All hashes match, every new local import resolves inside that closure,
and the new sources introduce no `sorry`, `admit`, or axiom declaration.

## Pencil, source and interpolation

`PencilAlgebra` uses the positive definite pencil `A+x B`. Its inverse
column identities give the source value and the same quadratic jet. The
distinguished source is precisely `v=B e_none`, so the mass is
`vᵀ B⁻¹v=B_none,none=R`; it is not merely a free asymptotic scale.

`HermitePencilData` defines both Loewner matrices with the correct divided
difference orientations. Its exact columns satisfy
`(A+x_i B)e_i=v`, including the source coordinate `R-x_i q_i`.
`SchurPositive` proves positivity of the completed `A` by an explicit
square completion with positive unit remainder. Only `B>0` and `G1>0`
are input matrix inequalities.

`PencilWhitening` constructs an invertible symmetric inverse square root
of `B`. Its congruence preserves the value, the B-quadratic jet, and the
source mass simultaneously. `SpectralMoments` then uses one orthogonal
spectral expansion: every pole is positive, each residue is a square,
the same residues give both value and jet at every positive argument,
and their total is the whitened source norm.

`StrictInterpolation` composes these identities and explicitly filters
out precisely the zero residues. Positive total mass makes the retained
support nonempty. `HermiteResponse` passes to that finite subtype,
preserves the exact mass and jets, and proves its cardinality is at most
`card(I)+1`. Repeated poles remain permitted. The partial fraction
identity uses physical column ratio `k=1/s`; the exact phase equation
therefore gives the actual scalar recurrence, not an interpolation-only
surrogate.

## Cyclic and original-input binding

`HermitePeriodicWitness` uses the same finite support and physical
ratios to apply the inherited scalar-cycle realization. Positivity,
periodicity and nonconstancy are explicit premises. The inherited
construction chooses positive equal-total row marginals with ratio
`rho`, actual input
`M=matrix(k,1) diag(profile(x_1))`, and positive original start
`v=profile(x_1)/profile(x_0)`. It proves nonconvergence of the actual
original matrix sequence; it does not substitute the uncentered kernel
for that input.

`FiniteHermiteWitness` proves the modulo-p indexing identities and lifts
finite cyclic equations to every natural time. Injectivity of the phase
knots and two different phase indices supply nonconstancy. Its finite
support bound is at most `p+1`. `CholeskyPositive` obtains positive
definiteness from a lower triangular factor with positive diagonal by
invertibility and congruence. `SixHermiteWitness` rotates the
predecessor/current/successor phase equation by one index, giving exactly
the orientation required by the finite transition theorem; it specializes
the total to one and the support bound to seven.

## Scope

The resulting original failure construction is conditional on exact
strict feasibility. This chain asserts no feasible word or solver
outcome, singular PSD converse, SMT-AST parser theorem, least matrix-tail
period, exact count of distinct atoms, or rational physical matrix/start.
It establishes no global two-row convergence result. These exclusions
agree with the frozen manifest's stated scope.
