# Every rotating four-cycle is excluded with an additional reflection symmetry

Status: **complete independently audited analytic proof**;
Agent2's full audit passed **03:42:45 UTC**. The full
Lean theorem remains pending. The output-log inequality/equality primitives
used in the derivation are already formalized internally.

For any positive kernel with column rotation and the reflection
swapping columns0/2 realized by row permutations preserving r,
uniform positive column marginals forbid every nonconstant rotating
four-cycle. Rotation supplies the second reflection swapping1/3.
Their two separate output supports and strict equality force
period at most two; an explicit concavity identity forces constancy.

* Derivation start/stop: **2026-11-16 03:37–03:40 UTC**
  (analytic minute checkpoints; no numerical search).
* Shape/period: arbitrary finite row count x4, rotating period4.
* Region: all strictly positive entries and invariant row masses,
  uniform c, with the exact symmetry identities stated above.
* Solver: none; zero solver variables/assertions. Arithmetic:
  exact symbolic inequalities, no numerical or interval precision.
* Proof: [complete derivation](../../../proofs/4columns/dihedral_rotating_exclusion/PROOF.md).
  Existing equality primitive:
  [formal source](../../../lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean).

Reflection-closed or equally weighted seed/reversed-seed families
are covered. General cyclic seed families need not be reflection
closed. Thus this is a genuine all-direction subclass exclusion,
not universal four-column convergence or a minimum-column claim.
