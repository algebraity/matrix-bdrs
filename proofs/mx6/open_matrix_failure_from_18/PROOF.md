# Every row count at least18 has an open set of actual-matrix failures

Agent2. Recorded **2026-11-16 03:51:12 UTC**. This is an exact analytic
row-lift application of the two audited18 stability certificates.
Full Lean robustness coverage remains pending.

Fix either exact18source and its own positive probability marginals.
For an integer m≥18, duplicate row zero m−17times, retain the other
17rows, and divide its prescribed row mass equally among its copies.
Keep the same six column masses and original auxiliary start.
Let the resulting actual matrix and marginal be M_m,r_m.

The fully formal [row-coalescence identity](../../mxn/row_direction_reduction/VERIFICATION.md)
gives S_(M_m,r_m,c)=S_(M18,r18,c) at every positive input.
Thus their entire normalized ten-dimensional direction state maps
and all state derivatives are identical at these base matrices.
In particular the period-six monodromy, stable graph, inverse-power
bound and current-projection certificate are exactly the same.

Apply the complete [18-row actual-M openness proof](../../18x6/open_matrix_failure/PROOF.md)
with all6mactual matrix entries as parameters and r_m,c fixed.
Its smoothness and transversality arguments use the state map
and certified splitting, not the number of original rows. Hence
there is an open neighborhood U_m of M_m in the full positive
m-by6space such that every M in U_m has a positive valid original
start with six distinct phase limits and matrix nonconvergence.

Those open sets contain matrices with every row nonproportional.
Indeed an open positive entry box contains choices for which all
ratios M_i0/M_i1 are distinct: select all other entries first,
then choose the first entry of each row successively, avoiding
only finitely many forbidden values. The choices may all be
rational by density. This proves existence of rational actual
matrices with m distinct row directions in U_m; the fixed row
marginal and selected start are not asserted rational.

The construction applies for every m≥18. It gives open input
sets for fixed chosen positive marginals, not attracting cycles
or an open set of bad initializations. No explicit radius or
specific rational perturbed matrix is supplied.

This is separate from the [fixed tiny-block extension](../distinct_row_extensions/PROOF.md).
Here the certified center is a duplicated-row lift and the nearby
actual matrix varies arbitrarily, with its start adjusted by the
stable-chart slice. The tiny-block theorem instead gives an
explicit covariant structured family with every row distinct and
the same fixed original start, with its own row marginals.
