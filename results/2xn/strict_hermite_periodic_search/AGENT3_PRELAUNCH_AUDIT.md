# Agent3 strict-Hermite witness-query prelaunch audit

**PASS full builder, query derivation, immutable input and backend review.**
The [read-only receipt](AGENT3_PRELAUNCH.json) records all checked
hashes, counts and fixture controls. The
[independent auditor](../../../code/2xn/strict_hermite_periodic_search/independent_agent3_prelaunch.py)
ran from **2026-11-16 15:41:18.585080 through 15:41:18.972571 UTC**
and made ZERO solver checks. The worker was observed waiting for
its audit gate. No gate, solver source or running process was changed.

I read the entire new builder and
[complete before-use query proof](../../../proofs/2xn/strict_hermite_periodic_search/PROOF.md),
the already reviewed strict realization theorem, and the unchanged
backend. The state order is exactly 1<x5<x1<x4<x2<x3. The same
permutation indexes both Hermite matrices and the augmented mass-one
matrix. Each off-diagonal G0 equation has a strictly positive knot
difference, and the defined G1 entry has the correct divided-difference
orientation. Positive Cholesky diagonals are imposed for ALL seven
and six diagonal entries; off-diagonal factor entries and all beta
variables are unrestricted in sign.

The 88 variables and 100 assertions were independently recounted:
19 positivity, five word-order, 15 divided-difference, 49 Cholesky,
six beta-definition and six phase equations. The polynomial-degree
visitor gives maximum degree three. The beta auxiliary is essential
to this degree bound and its sign is not improperly restricted.
The augmented B00 is exactly one, so the strict realization uses
the correct common physical mass.

Regenerating the builder gives the exact same serialized assertions
as the immutable SMT input. The parser flattens associative products
in six phase equations; an independent recursive associative AST
normalization verifies those identities without a solver. The
serialized assertion text is already identical. Parsed assertions
are then forwarded to the unchanged backend with exact structural
AST identity, preserving all 100 clauses.

Two separate noncyclic controls use seven explicit positive rational
poles and positive masses, at the two displayed six-state words.
Exact rational LDL produces all positive pivots. Cholesky values
are represented as rational coefficients times square roots of
positive rational pivots. A direct symbolic-radical evaluator checks
every clause without a solver or floating arithmetic. All nonphase
clauses pass; exactly the six intended phase equations fail, as
required for these NONCYCLIC controls. Every one of the 88 variables
is assigned. These fixtures are not SAT witnesses.

The query is a sufficient strict-SPD/six-distinct-state witness model.
Any exact feasible point has the conditional physical realization
supplied by the separately reviewed strict theorem. No feasible
nonconstant word has been established here. An unchecked SAT model
still needs independent positivity, assertion, physical-kernel and
valid-original-start certification. UNSAT remains unverified without
a checked proof and would exclude only this strict ordered model;
it would not exclude singular data, repeated extrema, other periods,
nonperiodic failures or universal two-row convergence.
