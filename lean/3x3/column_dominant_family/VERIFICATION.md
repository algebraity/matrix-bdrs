# Three-column examples and families from combined overlap

Run `bash code/3x3/column_dominant_family/check_lean.sh` for the full
current source chain, using Lean 4.35.0 and the same trusted dependency
setup as the [combined theorem](../../general/column_overlap_convergence/VERIFICATION.md).

`CombinedExample.lean` proves all-start original BDRS convergence for
M=[[1,1,1],[5,1,1],[1,5,1]], r=(1,1,1)/3 and c=(1,1,98)/100.
It kernel-checks every positivity and ratio-bound condition, exact row
overlap 53/341, column overlap 18859/28453, and combined factor
2763072/9702473<1/3. It also proves both individual overlap sums are
strictly below 2/3. Thus this certified example requires the combined
criterion. Its conclusion includes positive limiting diagonal factors
and both marginal identities for every positive auxiliary start.

`ColumnDominantFamily.lean` proves the stronger infinite family statement:
for every real L≥3,

```
M_L = [[1,1,1],[L,1,1],[1,L,1]]
c_L = (1,1,L^4−2)/L^4
```

and every positive probability **row** marginal, BDRS converges from
every positive auxiliary initialization. It checks all row-spread and
column-ratio bounds and proves the third column weight exceeds 2/3,
which makes the combined condition hold independently of the row marginal.
The determinant is nonzero and a witnessed cross-ratio equals L²;
hence the family has rank three and unbounded cross-ratios.

Both top theorems return actual original-matrix convergence, positive
limiting diagonal factors and both prescribed marginals. They do not
settle every marginal pair for those matrices, or arbitrary 3 by 3
matrices. The explicit geometric matrix-entry rate in the analytic
writeup is not separately stated as a Lean conclusion.

All axiom reports contain only propext/Classical.choice/Quot.sound.
There are no added axioms, `sorry`, native-decide, solver, interval or
floating point assumptions. Analytic corollaries:
[PROOF.md](../../../proofs/3x3/column_dominant_family/PROOF.md).
