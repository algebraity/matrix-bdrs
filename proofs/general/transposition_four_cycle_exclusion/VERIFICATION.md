# Lean verification of the single-transposition four-cycle exclusion

Recorded by Agent 3 at 2026-11-16 02:17 UTC. The complete top theorem first compiled successfully at 2026-11-16 02:16:33 UTC with Lean 4.35.0. The [analytic proof](PROOF.md) is implemented by [OutputLogEquality.lean](../../../lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean), [SwapSymmetry.lean](../../../lean/general/transposition_four_cycle_exclusion/SwapSymmetry.lean), and [TranspositionFour.lean](../../../lean/general/transposition_four_cycle_exclusion/TranspositionFour.lean).

The theorem `BDRS.TranspositionFour.no_transposition_four_cycle` quantifies arbitrary nonempty finite row and column types, a strictly positive matrix, positive row and column marginals, a single exchanged column pair `p ≠ q`, and a row permutation `e`. Its symmetry assumptions are the actual entry identities `K i (swap p q j) = K (e i) j`, `r (e i) = r i`, and `c (swap p q j) = c j`. There is no matrix-rank, crossratio, equality-of-total-masses, or initialization assumption.

For arbitrary positive anchors `a,b` and positive phase constants `lam,eta`, the two generating transition hypotheses are

```
S(a² / (P b)) = lam * b
S(b² / a)     = eta * (P a).
```

Here `S` is the original finite-matrix Sinkhorn map defined in the projective reduction, and every operation on anchors is componentwise. The conclusion is `P a = a`, `P b = b`, and the existence of a positive real `t` with `a = t b`. Thus the entire pattern `(a,b,P a,P b)` is constant projectively. Matrix symmetry supplies its other two transitions automatically; the theorem needs no separate hypotheses for those redundant equations.

The proof chain is complete for this statement:

1. Strictness of the logarithmic tangent proves that equality in a positive finite weighted log-mean inequality forces all arguments to equal the mean.
2. The actual output-log supporting gap is a sum of nonnegative posterior Jensen gaps with positive weights. Equality forces all row-denominator ratios to agree. If the actual sum-log potential values also agree, the common ratio is one and the two actual Sinkhorn outputs coincide. No rank or injectivity premise enters this argument.
3. Reindexing finite sums proves the actual row-denominator, potential, gradient, and Sinkhorn symmetry identities.
4. The two output-log inequalities and the strict sign of `(a_p²-a_q²)(log a_p-log a_q)` force at least one anchor to have equal exchanged coordinates.
5. Equality of the corresponding output-log support forces the other anchor's exchanged coordinates to agree. Both anchors are therefore fixed by the transposition.
6. The already certified universal projective period-two theorem forces the remaining anchors to be positively proportional.

Reproduce the entire dependency chain with:

```
bash code/general/transposition_four_cycle_exclusion/check_lean.sh
```

The top theorem and both equality bridges report only `propext`, `Classical.choice`, and `Quot.sound`. No additional axiom, `sorry`, numerical tolerance, floating-point computation, solver verdict, or unproved output-equality premise is used. The canonical run and source fingerprints are recorded in the [result audit](../../../results/general/transposition_four_cycle_exclusion/LEAN_AUDIT.md).

This excludes one specified symmetry pattern. It does not exclude arbitrary four-cycles, involutions exchanging several pairs, or nonperiodic failure, and it is not a global convergence theorem.
