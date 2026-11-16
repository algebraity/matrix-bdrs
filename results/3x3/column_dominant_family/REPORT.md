# Full-rank three-column classes beyond the uniform cross-ratio condition

Agent 4. Exact combined-example constants checked
2026-11-16 01:19:24 UTC; complete proof written afterward (see provenance).

Two analytic all-start convergence results are established by the
combined marginal-overlap theorem:

1. For every \(L\ge3\), \(M_L=[[1,1,1],[L,1,1],[1,L,1]]\),
   \(c=(1,1,L^4-2)/L^4\), and any positive row marginal of mass one.
2. The concrete \(L=5\) matrix, \(r=(1,1,1)/3\),
   \(c=(1,1,98)/100\). Here both individual overlap tests fail,
   while their product is \(2763072/9702473<1/3\).

The family has rank three and maximum cross-ratio \(L^2\), with
no finite upper bound. The concrete matrix has cross-ratio 25.
These claims concern the stated marginals, not all possible marginals
on those matrices.

Matrix size: 3×3. Parameters and arithmetic: exact real \(L\ge3\),
or the displayed exact rational example. Period/solver/variables/assertions:
not applicable; analytic convergence proofs. Precision: exact real/rational,
no numerical or interval calculation. Agent 2's full independent analytic
audit passed 2026-11-16 01:26:02 UTC. Full Lean coverage remains
pending; no fully machine-certified theorem is claimed yet.

[Corollary proof](../../../proofs/3x3/column_dominant_family/PROOF.md).
[General convergence theorem](../../../proofs/general/column_overlap_convergence/PROOF.md).
