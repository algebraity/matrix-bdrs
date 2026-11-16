# Fully Lean-verified 18-by-6 six-cycle

There exists a strictly positive **18 by 6** real input matrix, positive
probability marginals and a positive original BDRS initialization for which
the actual matrix iterates have six distinct phases after the first update
and do not converge. All **18 actual input rows are pairwise nonproportional**.
This is a complete Lean theorem, including exact root existence.

The final compact-model theorems compiled on **2026-11-16 04:10:43 UTC**.
The coordinator independently rebuilt the entire chain, including all
larger-row lifts; exit zero was confirmed and recorded **04:26:13 UTC**.
Every printed top theorem uses only `propext`, `Classical.choice` and
`Quot.sound`. No root, numerical, interval, derivative or contraction
hypothesis remains in the final existence theorem. No `sorry`, custom
axiom or `native_decide` is used.

The exact result improves the certified six-column row upper bound from
24 to **18**. It does not establish that 18 rows or six columns are minimal.
The chosen row masses need not be uniform.

## Formal evidence and exact model

[The complete verification record](../../../proofs/18x6/seed_parameter_six_cycle/VERIFICATION.md)
explains the semantic chain. The principal sources are
[Root18](../../../lean/18x6/seed_parameter_six_cycle/Root18.lean),
[the same-root distinct-row theorem](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean),
and [the larger-row corollary](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean).

The complete theorem concerns the **40-significant-digit rational-center
model**, [rational_newton_certificate.json](rational_newton_certificate.json),
SHA256 `e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
All fixed data are rational; the exact root, actual matrix and row masses
are real. The statement does not assert a rational or integer input matrix.

Three normalized controls multiply block masses and three multiply seed
entries `(2,3),(0,4),(0,5)`. Lean proves a root in the closed cube
`|t_h-1| <= 10^-20`. It checks all 108 exact center posterior values,
all six residuals, all 36 Jacobian entries, the rational preconditioner
and finite bounds, then applies its proved contraction theorem.
The exact [center arrays](rational_center_data.json) and
[normalized row data](rational_row_data.json) support reproducible
arithmetic; the identities and inequalities are checked again by Lean.

At the root, the six response balances imply that the positive block
masses sum to one. For the three full six-row blocks,
`r_(block,shift)=w_block/6` and `c_j=1/6`. With positive rational q,

```text
d = R^-1 q, e = R^-2 q, z = d^2/e,
alpha = (sum_j z_j/q_j)/6, p_j = z_j/(6*alpha*q_j),
M = K diag(d), v^-1 = d/e.
```

The generic orbit theorem proves these are valid original data and gives
the exact six-phase matrix tail. The six projective rotations of q are
distinct, so the actual matrix phases are distinct. The formal minor
bounds prove row nonproportionality for the same root.

Independent full semantic/data audits:
[Agent 2](AGENT2_LEAN_AUDIT.md), [Agent 4](AGENT4_LEAN_AUDIT.md).
The [source manifest](LEAN_ROOT_SOURCE_MANIFEST.json) pins the complete
local import closure and supporting data.

## Separate interval models and chronology

The first high-precision endpoint was found at **03:13:54.364650 UTC**
from a run started **03:13:45.909009 UTC**, using mpmath 1.4.1 at
120 decimal digits. The original longer model passed 250-digit directed
Krawczyk certification **03:17:44.337156–03:17:44.440654 UTC** and an
independent raw quotient-rule replay **03:17:52.305409–03:17:52.374670 UTC**.
Its parameter root and all 153 row separations have independent audits.

That [interval_certificate.json](interval_certificate.json) is a nearby
**distinct model**. Its particular root implication is formalized, while
the complete unconditional Lean root proof above uses the compact model.
No mpmath arithmetic is a premise of the compact-model theorem.

A further [18-row conditioning variant](../lower_crossratio_six_cycle/REPORT.md)
has an interval-certified root and exact cross-ratio bound below `2^66`.
It is also separate from the complete compact-model proof. The best
current global six-column conditioning bound remains `2^64` from a
larger certified witness.

## Replay and larger shapes

```sh
bash code/18x6/seed_parameter_six_cycle/check_lean.sh
bash code/18x6/seed_parameter_six_cycle/check_lean_with_lifts.sh
```

The latter includes the full inherited grouping chain and proves failure
for **every integer row count m>=18**, with literal `Fin m` matrices.
Those particular lifts may repeat row directions. Separate
[all-distinct-row extensions](../../mx6/distinct_row_extensions/REPORT.md)
and [the requested-shape campaign](../../mx6/targeted_shape_search/REPORT.md)
retain their own exact certificates and verification levels.

[Linear stability certificates](../nondegenerate_cycle/REPORT.md) and
[actual-matrix openness](../open_matrix_failure/REPORT.md) are separate
results. The full18 Lean existence theorem does not assume or certify
attraction, typical-start behavior, conditioning, or robustness.
