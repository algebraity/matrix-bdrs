# Every sufficiently large row count has uniform-marginal failure

Status: **complete independently audited analytic deduction**;
Agent2 audit passed **04:02 UTC**, including the integer corollary.
Full Lean chain remains pending. Recorded **2026-11-16 04:00 UTC**.

There is an integer N0 such that every integer N≥N0 has a
nonempty open set of positive N-by-6 actual matrices with
uniform marginals r_i=1/N,c_j=1/6 and some positive valid
original start producing six distinct phase limits. Each set
contains positive rational matrices with all N rows nonproportional.
By scalar input invariance, their denominators can be cleared
to give positive **integer** inputs with the same bad start
and tail, still with all rows nonproportional. Scaling the
open neighborhood gives open failure around each such integer input.

The proof extends the already audited18 saddle stable-chart
argument to row marginals as parameters. For every sufficiently
large N choose positive integer counts k_i summingN, with
|k_i/N−r0_i|<=1/N inside that open marginal neighborhood.
Replicating old row i k_i times coalesces uniform row masses
exactly to k_i/N and preserves the whole state map. The
inherited hyperbolicity/current projection then gives open actual
matrix failure for the uniform marginals, with distinct rational
matrices obtained inside the open set.

* Shape/period: N-by6 for every sufficiently large integer N;
  continued period-six phase limits. Least direction period6
  remains by persistence of six distinct phases.
* Parameter region: existential joint positive-marginal neighborhood
  of either certified18 model; no explicit threshold N0 or
  actual-matrix neighborhood radius.
* Solver/search: none; zero solver variables/assertions.
  Exact rounding/counting, whole-map row coalescence and the
  internal analytic stable-chart theorem. No new numerical or
  interval precision is used.
* [Complete proof](../../../proofs/mx6/uniform_marginal_eventual_failure/PROOF.md),
  [18-row openness proof](../../../proofs/18x6/open_matrix_failure/PROOF.md),
  [stability audit](../../18x6/nondegenerate_cycle/AGENT4_AUDIT.md).

This removes an eventual divisibility-by-six restriction even
for uniform row masses. It does not settle uniform18/30/42/44/48,
give an explicit uniform-row numerical witness or assert attraction.
The integer consequence is qualitative existence; it supplies
no explicit integer entries or denominator.

An additional conditioning corollary, recorded **04:05 UTC**,
keeps the largest cross-ratio **strictly below2^69**, uniformly
in every sufficiently large N. The compact18 base has that
exact bound; changing marginals and replicating rows leave it
unchanged. Shrinking the open neighborhoods preserves the strict
bound, and scalar integer conversion preserves all ratios exactly.
This transfer uses no new numerical search and gives no effectiveN0.

Section7 adds a two-sided qualitative corollary using the audited
column-splitting stability bridge. Jointly perturb r,c, round them
to positive integer copy counts with denominatorsN,P, then split
rows and columns. Before splitting, column-rescale the source
by the continued cycle's current factor so that its exact
cycle lies on the valid original current=0 slice; this
preserves marginals, monodromy and all cross-ratios. For every sufficiently large N,P, both marginals
are uniform and full actual-input open failure persists. The
open set contains positive integer inputs with all rows and
columns nonproportional and CR<2^69. There are no effective
thresholds and no new small-column result. For columns6t,
equal column splitting already covers every t>=1 with sufficiently
large row count. No numerical search outside the requested
six-column shapes is used in this deduction.
The copied center can have repeated rows; its open neighborhood
contains fully distinct rational row directions. The perturbed
marginal may break cyclic symmetry, so the continued six-cycle
is not claimed to remain a pure rotating construction.
