# Complete physical convergence for balanced target row masses

Agent3, 2026-11-16 UTC. **PASS** for the complete canonical
43-module empty-cache rebuild, **21:45:52.569310 to 21:48:30.855408
UTC**. The owned process was consumed with actual exit zero. This
semantic verification document is outside the source manifest.

## Exact final scope

`BDRS.BalancedForce.original_converges_balanced` quantifies over a
positive input `K : Fin 2 -> I -> Real`, any finite nonempty column
type I, positive target rows r and columns c with equal total, and
every positive original auxiliary start v. Its only row restriction
is `r 0 = r 1`. It proves convergence of the SAME original matrix
sequence from `(K,v)` to `diag(a) K diag(b)` with positive a,b and
BOTH original prescribed marginals.

`original_converges_balanced_half` discharges the row hypotheses
literally for `r_i=(sum_j c_j)/2`. Column targets, original starts
and contrast are arbitrary positive finite data. One-column inputs,
constant or repeated ratios and arbitrary aperiodic histories are
included. No rationality, symmetry, class-count, contrast, velocity,
one-sidedness, summability, energy-budget or unresolved universal
scalar-convergence hypothesis remains in either final theorem.

This is a complete balanced-row theorem. Unequal target row masses,
unrestricted two-row convergence with arbitrary row targets and
general three-row/column convergence remain separate questions.
The theorem exports convergence, positive factors and marginals;
no uniform unrestricted-contrast geometric rate is claimed.

## Proof-to-code correspondence

The complete before-use [analytic proof](GLOBAL_CONVERGENCE.md)
has SHA256 `83a99e2599fc10fab255c6f66e43d5397673ace57d888808f06aecbbb94fa209`.
The [full physical formal route](FORMAL_GLOBAL_ROUTE.md) precedes
implementation. For its scalar minimization stage the implementation
uses the fully reviewed [compact-minimum alternative](COMPACT_MINIMUM_ROUTE.md),
preserving both earlier files unchanged. It avoids differentiating
a chosen minimum or invoking an implicit-function theorem.

1. `LogisticBasics`, `SoftplusPotential` and `FeasibleLogistic` derive
   the literal logistic inverse domain, continuous logarithmic integral
   J and both partial derivatives of the constrained second input.
2. `BudgetCalculus`, `LogComparison`, `ComparisonAlgebra` and
   `ComparisonBinding` prove strict ordered derivative signs and the
   explicit feasible comparison point G0=ell(H), including C(H,G0)<0.
   Every quotient is guarded by proved positive denominators.
3. `LocalVariations`, `ObjectiveCalculus`, `FeasibleNeighborhoods`,
   `ExteriorImprovement`, `CompactDomain` and `CompactMinimum` put
   any hypothetical negative comparison into one explicit closed
   bounded triple set. A minimum exists; every relevant boundary is
   excluded. G-Fermat forces C=0, while the exact mixture-variance
   identity gives a positive H partial and an admissible improving
   left motion, even at the upper H boundary. This is a contradiction.
4. `ScalarBudget` excludes equality by the same local variations and
   proves the strict universal scalar inequality. Sign reversal and
   H=0 are handled explicitly. There is no finite-sample or solver
   inference in this universal argument.
5. `PhysicalForce` identifies the SAME actual force, slope and
   curvature from frozen finite Bernoulli/elasticity lemmas.
   `PhysicalMixture` binds the actual physical displacement to that
   exact logistic mean, rather than an independent force or damping.
6. `PhysicalEnvelope` obtains the weak forward/backward potential
   increment bound from the checked actual elasticity. The strict
   universal scalar inequality already supplies strictness, so no
   additional strict-Cauchy hypothesis is assumed. `PhysicalEnergy`
   proves nonnegative actual pair energy and strict descent at every
   nonfixed physical pair, including zero-displacement guards.
7. `CompactDescent` proves the compact strict-Lyapunov completion:
   descending nonnegative energies converge, the continuous drops
   tend to zero, every cluster point is the fixed pair, and therefore
   the whole history converges. `PhysicalConvergence` derives the
   actual compact absorbing square and actual recurrence, preserves
   the finite prefix and handles constant ratios separately.
8. `OriginalBalancedConvergence` normalizes the ORIGINAL column
   targets, uses r0/r1=1, and applies the scalar theorem to the single
   deterministic history of the SAME actual `(K,v)`. The checked
   actual-scalar-limit transfer restores the original column masses
   and both marginals. Importing the old conditional scalar-transfer
   source supplies only its unconditional mass-scaling identity;
   no universal hscalar premise is invoked.

## Frozen source and complete checks

The [manifest](../../../results/2xn/balanced_logit_force_energy/LEAN_SOURCE_MANIFEST.json)
pins the exact 43-module dependency order, all 21 specialized sources,
22 dependency sources, canonical/helper drivers, before-use proofs and
exact calibration provenance. The
[canonical driver](../../../code/2xn/balanced_logit_force_energy/check_lean.sh)
checks all 43 modules with one compiler thread. The exact algebra
checker and numerical-free original-update controls are provenance
support; they are not the universal convergence proof.

The source manifest SHA256 is
`51c4b3285c6c72f214e0b568209d4d1356db9a903d5cba9417a637292dff8f4a`.
All 2,008 lines of the 21 specialized bodies and the 22 dependency
sources are included in the canonical import closure. The manifest
names sixteen principal final theorems, including both actual
same-original balanced convergence clients.

Every incremental named theorem printed only `propext`,
`Classical.choice`, and `Quot.sound`. The complete canonical
empty-cache [Agent3 receipt](../../../results/2xn/balanced_logit_force_energy/AGENT3_REBUILD.json)
and final independent source/rebuild gates are recorded in the
[result-side audit](../../../results/2xn/balanced_logit_force_energy/LEAN_AUDIT.md).
No solver SAT/UNSAT verdict, runtime mutation or README change is
inferred from this convergence theorem.

The complete canonical replay used a fresh private source copy and
empty project cache at `.work/agent3-balanced-global-cold-isolated`,
with unique log `.work/agent3-balanced-global-cold.log`. It verified
all 54 main/copied frozen file hashes, both manifest hashes, 43 ordered
zero compiler exits and nonempty objects, 113 allowed-axiom reports,
and all sixteen named final theorems with exactly the standard three
axioms. Shared installed Mathlib objects were read-only dependencies;
no previous project object was imported into this fresh cache.

Agent2 and Agent4 independently read all 21 specialized bodies and
matched all 54 final hashes and the exact 43-module dependency order.
Their complete semantic and frozen checks are linked in the result-side
audit. The coordinator's additional source review and independent cold
rebuild are separate verification records.

## Coordinator independent canonical rebuild

The coordinator independently ran the unchanged complete canonical
43-module driver from an empty private project cache from
**21:46:16.212191 to 21:48:53.679993 UTC**. Its owned process was
consumed with actual exit zero. The independent
[ROOT_REBUILD.json](../../../results/2xn/balanced_logit_force_energy/ROOT_REBUILD.json)
verifies all 54 main/copied hashes, all 43 ordered zero compiler exits
and nonempty objects, 113 allowed-axiom reports and every one of the
sixteen final tops with exactly the standard three axioms.

The coordinator's complete 21-body/2,008-line semantic review matches
the final frozen bytes. Together with the two independent complete peer
source audits and the two separate whole-closure empty-cache rebuilds,
the actual balanced-row all-column-count theorem is fully closed.
Unequal target row masses remain outside its scope. No README or
runtime input was changed by Agent3.
