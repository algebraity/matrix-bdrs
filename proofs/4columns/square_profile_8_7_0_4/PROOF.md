# The integer weighted-square certificate excludes the pure four-column profile

Agent2. Recorded **2026-11-16 07:42 UTC**. This is the size-specific
application of the complete five-coordinate integer polynomial identity,
using a fresh positive four-column actual-phase bridge. Agent3's final
source compiled **07:37:00.993942 UTC**, with only standard axioms.
Agent2 read all sources and verified all24 frozen files match.

Let q=(256,128,1,16) and c=(1/4,1/4,1/4,1/4), with cyclic rotation R.
The phase input and positive scale are
\[
z=(R^{-1}q)^2/(R^{-2}q)=(16384,1/16,1,512),\qquad Z=16z.
\]
For any positive actual m-by4 kernel K and row masses r, a hypothetical
four-phase profile would give S_K(R^kz)=lambda_k R^kq, k=0,1,2,3,
with positive gauges. Fresh four-column Euler normalization and phase
averaging give the common positive row-response mixture target
\[
p_4=(131072,1,2048,65536)/198657.
\tag{1}
\]
This derivation is the fully formal
[PermutationMixture4](../../../lean/general/c4_phase_mixture/PermutationMixture4.lean)
and [FourResponseBridge](../../../lean/4columns/c4_phase_mixture/FourResponseBridge.lean).
The actual kernel and marginal have exactly FOUR positive columns.

For a positive four-coordinate seed a, insert only the auxiliary
polynomial coordinate f=0 into the frozen integer19b35 identity in
[INTEGER_SEPARATOR.md](../../5columns/square_profile_8_7_0_4/INTEGER_SEPARATOR.md).
The four denominators become
\(L_i=\sum_{j<4}a_{j-i}Z_j>0\). The cleared numerator for the first four
entries of the integer vector E=(7,184767,5,−19,6) is the restriction
of its five-variable numerator to f=0. Its twenty positive monomial-orbit
terms and seven nonnegative weighted-square terms remain nonnegative
on this boundary; several positive pure-moving terms survive.
Thus its response pairing by E4=(7,184767,5,−19) is nonnegative for
every positive four-coordinate row seed.

The actual four-column target (1), freshly normalized in this problem,
has exact pairing
\[
E_4\cdot p_4=-132673/198657<0.
\]
The positive row-response mixture cannot have negative pairing, a
contradiction. Hence no positive actual m-by4 kernel, arbitrary positive
row masses or positive phase gauges realizes this specified profile.
The exact recurrence input relation is proved, so this rules out an
actual projective recurrence with these four directions. There is no
kernel covariance or initial-slice premise.

The auxiliary zero f is a polynomial substitution only. It does not
introduce a fifth matrix column, a zero column mass, or a limiting
positive-marginal argument. All actual row denominators and every
column mass in the theorem are strictly positive.

The literal integer polynomial identity and exact target are proved in
[IntegerProfile4](../../../lean/4columns/square_profile_8_7_0_4/IntegerProfile4.lean),
with [independent source audit](../../../results/4columns/square_profile_8_7_0_4/AGENT2_LEAN_AUDIT.md).
The older rational6586 vector proves the same point by a separate
identity; it is not the integer literal bound in this formal source.
This is one profile exclusion, not a general four-cycle or universal
four-column convergence theorem.
