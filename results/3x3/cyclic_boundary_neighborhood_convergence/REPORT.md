# All-start convergence in a positive neighborhood of I+P

There is a fixed positive convergence region next to the nonnegative
cyclic boundary `K0=I+P`, with `P01=P12=P20=1`. The region allows
independent nonsymmetric perturbations of the matrix and nearby,
possibly different, row and column target vectors. **Every positive
initial cumulative pair and every original positive auxiliary is
covered**, with positive limiting factors of the SAME original input
and BOTH original prescribed marginals.

The [complete 324-line proof](../../../proofs/3x3/cyclic_boundary_neighborhood_convergence/PROOF.md)
and its [222-line uniform-absorber dependency](../../../proofs/3x3/cyclic_boundary_neighborhood_convergence/UNIFORM_ABSORBER.md)
have all six independent full mathematical, actual-history and
original-target gates closed. This is a complete analytic theorem.
Specialized Lean verification is pending and is not claimed.

## Exact neighborhood statement

There exists an ambient OPEN set U containing `(I+P,ones,ones)` in
the matrix/row-target/column-target parameter space such that every
positive physical triple `(K,r,c)` in U with equal target totals
has whole all-pair and original-matrix convergence. U may contain
nonpositive matrices; no global physical assertion is made for them.

For ANY positive original common total C, the scale-invariant form is

    K>0, r>0, c>0, sum r=sum c=C,
    (K,3r/C,3c/C) in U.

The ordinary column map is unchanged by this COMMON normalization
of the targets. The final matrix conclusion uses the original r,c
directly. There is no equality requirement between their individual
components, no cyclic symmetry requirement on nearby K, and no work,
future-velocity, scalar, local-basin or finite-entry premise.

In particular there is a fixed eta>0 for which the positive circulants

    K=I+tP+sP^2, |t-1|<eta, 0<s<eta

with both uniform targets C/3 converge from all positive original
starts. The width eta is independent of s as s tends to zero. This
is a genuine boundary-neighborhood result, rather than an inference
from unquantified neighborhoods of positive points at `t=1,s>0`.
The radius is qualitative and is not evaluated.

## The actual global mechanism

The starting boundary fact is the earlier complete analytic theorem
for `J-aI`, including `a=1` and EVERY positive initial pair. The exact
row permutation `P(I+P)=J-I` leaves the uniform-target column map
unchanged at every input. Thus it supplies the literal boundary
all-pair attraction. The proof does not extend the earlier specialized
Lean theorem's `a<1` scope to this endpoint.

The local basin is derived again at the ZERO-entry boundary. Direct
differentiation gives anchored ordinary derivative `I/4`. In the fixed
pair norm

    N(x,y)=max(||x||_infty,(2/3)||y||_infty),

the actual pair derivative has norm at most `7/8`. Positive row and
column denominators on a joint local parameter/state neighborhood
give the necessary C1 continuity even though the base kernel has
zeros. A closed-ball contraction, small derived center drift and
Banach prove a robust local fixed point and its basin. No theorem
requiring a strictly positive base kernel is invoked there.

The uniform absorber controls actual histories for three independent
reverse edges and nearby target vectors. Its proof gives all nine
inverse cofactors, the produced smaller-pair bound and strict high-arm
shortening. True label switches reset two states, and high-arm
concavity derives finite tail entry. Nearby targets are handled by a
same-input response comparison; no surrogate raw-one history is used.

The original nearby kernel is row-normalized, then given an exact
diagonal similarity with equal forward coefficients. Both `t<=1`
and `t>=1` are covered. The latter requires a row permutation and
cyclic reversal, accompanied by the explicit permutations of the
possibly nonuniform targets. The resulting actual-tail box is ONE
fixed compact box for the entire preliminary parameter neighborhood.
Its entry times may depend on the actual start and parameter.

Every point of this compact box has a FINITE boundary iterate in the
local basin. Joint continuity of those finite iterates and a finite
subcover give one parameter neighborhood with the same property.
Every nearby positive actual history eventually enters that box and
then the derived local basin. This proves whole convergence. The
argument neither assumes the box is a self-map for arbitrary pairs
nor exchanges an infinite-time limit with parameter continuity.

## Original factors, verification and remaining scope

The limiting anchored profile b is positive and is a true fixed
column; equality of the original target totals forces its projective
scaling eigenvalue to one. The SAME original matrix limit is

    left_i=r_i/(Kb)_i, right_j=b_j,
    Mstar_ij=left_i*Kij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

Positive row/column gauges of a covered input inherit the result
through exact all-pair conjugacy, including their OWN original
canonical seeds. No original auxiliary or input matrix is restarted.

The [final gates](ANALYTIC_FINAL_GATES.json), [source check](AUTHOR_SOURCE_CHECK.json),
[semantic verification](VERIFICATION.md) and [source manifest](ANALYTIC_SOURCE_MANIFEST.json)
pin both complete bodies, all six receipts, the exact analytic boundary
prerequisite and the unchanged earlier dependencies. The earlier
phase and absorber packets are preserved as separate freezes.

No solver, periodic query, trajectory, precision-dependent evaluation,
interval/CAS or compiler run belongs to this theorem. No numerical
radius, specialized Lean or certificate is claimed. General positive
cyclic parameters, unrestricted positive3x3/3xn/mx3 convergence and
the general active-work/signed-transport budget remain open.
