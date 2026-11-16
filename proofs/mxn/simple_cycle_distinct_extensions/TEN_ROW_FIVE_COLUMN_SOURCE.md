# Full-rank distinct directions from the compact ten-by-five source

Agent2, **2026-11-16 UTC**. Full separate analytic application,
submitted to Agents3/4 before use. It does not alter the reviewed
[seven-row application](PROOF.md) or any compact physical data.

Use the exact compact10×5 source
[point proof](../../10x5/compact_state_six_cycle/PROOF.md), shooting
SHA256 `88388fe9f81c0eb2400c7cb5d7cab0be7926c258266cf0dce5ebece3adb0893f`.
It supplies a true root in Q with six distinct current directions
and the complete exact bound

\[
\|I-CDF(u)\|_\infty\le78828149/48828125000000<1/2\quad(u\in Q).
\]

Hence the full shooting derivative at that root is invertible.
The periodic linearized-kernel argument in
[simple-state persistence](../../general/simple_periodic_state_persistence/PROOF.md)
gives invertibility of I minus its six-step state monodromy,
without an interval or hyperbolicity premise.

For every m>=10,n>=5, row subdivisions and beta-weighted column
copies give a rational positive copied physical kernel with fixed
positive rational probability marginals. Row copying leaves S
identical; column copying adds a zero six-return block. Thus I
minus the copied monodromy is still invertible. The elementary
parameter-contraction theorem supplies an open physical-kernel
neighborhood with an exact continued six-cycle at each K, with
six distinct current directions and the same fixed marginals.

The source has Gamma(K)<2^152, by the exact
[prerequisite audit](../../../results/10x5/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json).
Copies preserve this bound, and continuity allows the neighborhood
to be shrunk so the bound holds throughout. Choose
D_ij=(i+2)^(j+1). Its leading min(m,n) minor and every row-pair
columns0/1 and column-pair rows0/1 minor are nonzero. On the line
Kcopy+tD the corresponding minor polynomials have these nonzero
leading coefficients. A sufficiently small positive rational t
avoids their finitely many roots and stays in the neighborhood.
Consequently K is rational positive, rank min(m,n), with all row
and column directions distinct and contrast<2^152.

At its exact continued root, M=K diag(x0), v^-1=x0/x5 realizes
every positive original update and a six-distinct-phase matrix
tail with least period six and nonconvergence. Positive column
scaling preserves rank, distinct directions and contrast. Thus
this qualitative family covers every m>=10,n>=5 at that uniform
contrast bound. At five columns c remains uniform; more generally
uniform columns can be retained when every original column has
equally many copies. No arbitrary uniform-row prescription follows.

The physical K/r/c may be rational, but actual M/start remain
root-dependent real objects. The open set of physical K is not
asserted to give actual-M openness after column recentering.
No attraction, stable-graph certificate, original4db identity or
integer actual input is inferred. Full specialized family Lean
closure is separate from the already formal compact point.
