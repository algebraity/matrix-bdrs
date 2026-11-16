# Open positive-marginal failure at every shape above twelve-by-five

Agent2. Full analytic corollary recorded **2026-11-16 09:10 UTC** and
submitted to Agents3/4 before use. It applies the already audited
compact12-by5 stability and general splitting/transversality proofs.
Specialized nonlinear Lean certification remains pending.

## 1. Statement and the certified source

For every m>=12,n>=5 there are fixed positive rational probability
marginals r',c' and a nonempty open set of actual positive m-by-n
input matrices such that every matrix in this set has positive valid
original starts with six distinct matrix phase limits and no limit.
The starts include a local(n-3)-parameter C1 family after fixing the
final auxiliary coordinate to one. The open set may be chosen with
maximum cross-ratio below2^151.

It contains rational matrices with rank min(m,n) and all row and
column directions pairwise distinct. Positive integer matrices with
the same properties and fixed rational marginals also exist, with
positive bad starts. These density-based trajectories are not claimed
literally periodic; in general they approach a continued six-cycle.
No explicit rational/integer entries or rational start are asserted.

The source is the [compact12-by5 actual-input theorem](../../12x5/open_matrix_failure/PROOF.md),
with fixed positive rational probability r and uniform c_j=1/5.
Its exact root is realized at an actual input M0 and positive start.
The period derivative has stable dimension6, unstable dimension2 and
stable projection onto the four current-direction coordinates. This
uses the explicit same-root/refinement association, not a transfer
from the original uniform5b62 or weightedb92 physical models.

## 2. Exact row subdivision to every m>=12

Set d=m-11. Duplicate the first input row d times, give each its
source mass r0/d, and retain the other eleven rows and masses. All
new r' entries are positive rational and sum to one. The S map is
unchanged at EVERY positive input because each copied gradient term
has mass r0/d and there are d equal copies. Therefore the entire
direction map, its six-phase orbit, its derivative, invariant splitting
and current-projection condition are unchanged.

The same original auxiliary start realizes the copied center cycle.
From the first update onward each copied matrix row is1/d times
the source row; aggregating copies is a left inverse. Thus its six
matrix phases remain distinct. Row covariance is not imposed on any
later input perturbation: the general theorem varies every actual
entry in the expanded m-by5 space at fixed r'.

## 3. Exact column subdivision and the extra stable modes

Set h=n-4. Split the first source column into h copies with beta=1/h,
keeping one copy of each remaining source column. The expanded input
columns are beta times their source column, their column masses are
beta times1/5 and their auxiliary starts are copied. Thus c' is
positive rational with total one: its first h masses are1/(5h),
and the other four are1/5. Uniformity at arbitrary n is not asserted.

The complete [positive column-splitting theorem](../positive_column_splitting/PROOF.md)
gives all original lifted iterates and preserves least matrix-tail
period at the copied center. Its independently audited
[robustness proof](../positive_column_splitting/ROBUSTNESS.md), Sections1--3,
applies to arbitrary source column count and invariant splittings.
Here are the needed identities specialized to the present source.

On log direction quotients let E copy coordinates and P average
copies with their beta weights. Then PE=I, and the expanded quotient
splits as EW direct_sum V, dim V=n-5. The exact split log Sinkhorn
map has derivative E J P at every copied input. Consequently each
current-first pair derivative decomposes into the source derivative
and N(eta,zeta)=(0,eta) on V times V. Since N^2=0, its six-step
monodromy is the source monodromy direct_sum zero_(V times V).

The expanded stable and unstable dimensions are therefore

\[
\dim E'^s=6+2(n-5)=2n-4,\qquad \dim E'^u=2.                 \tag{1}
\]

The stable current projection covers EW and the extra V, hence all
n-1 current coordinates. The original source contraction norms,
extended by a maximum norm on the zero modes, give the same strict
stable/unstable-inverse bounds. Invertibility of the full monodromy
is not required, so these exact zero modes cause no gap.

## 4. Full actual-entry openness and bad-start dimension

The copied cycle lies on the valid original initial slice by the
exact row/column lift identities. The general
[stable-slice theorem](../../general/cycle_persistence_transversality/PROOF.md)
now applies with arbitrary variation of all mn positive actual input
entries, at the fixed expanded r',c'. It gives a nonempty open
neighborhood in that full entry space, with positive original bad
starts whose phase subsequences approach the continued cycle.
The copied center has six distinct matrix phases by aggregation;
their distinctness persists in a sufficiently small neighborhood.
Hence all these trajectories fail to converge.

The stable chart has2n-4 parameters, and the current=0 constraint
has surjective differential of rank n-1. The slice implicit-function
theorem leaves

\[
(2n-4)-(n-1)=n-3                                             \tag{2}
\]

free parameters. The stable chart is locally an embedding; restricting
to the slice retains an embedding into the previous-state coordinates.
Exponentiating their negatives gives distinct positive normalized
auxiliary starts. Equation (2) is a local family dimension, not an
open/full-measure bad-start conclusion in the(n-1)-dimensional
normalized initialization space. The two unstable modes remain.

The exact fixed compact K has contrast below2^151. Positive row
subdivision and positive column splitting preserve the maximum
cross-ratio exactly. It is a continuous maximum of finitely many
positive-entry ratios, so the neighborhood can be shrunk to retain
the strict bound2^151 throughout.

## 5. Distinct full-rank rational and integer actual inputs

In the full actual m-by-n entry space, failure of full rank is
contained in the zero set of one nonzero min(m,n)-minor polynomial.
That polynomial is nonzero even on positive inputs: the all-ones
matrix with a positive diagonal perturbation in this square block
has nonzero determinant. Likewise proportionality of a fixed row
pair is contained in the zero set of its columns0,1 minor polynomial,
and proportionality of a fixed column pair is contained in its
rows0,1 minor polynomial. Each selected polynomial is nonzero.

A nonzero real polynomial cannot vanish on an open box: view it
successively as a polynomial in each variable and use the elementary
one-variable root bound. The complement of the finite union of
these zero sets is dense and open. Its intersection with the positive
open failure set is nonempty and open, hence contains rational
matrices. They have full possible rank, all row/column directions
distinct, the fixed rational r',c', and positive bad starts. The
center itself may have copied directions; density concerns the open
neighborhood in all actual entries.

For any one such rational input multiply by a common positive integer
clearing its denominators. The first original row multiplier is divided
by this scalar, its first column multiplier is unchanged, and X1 and
every later matrix/auxiliary state are identical. Thus the resulting
positive integer input has the same positive bad start and the same
nonconvergence, rank, directions and contrast. Its trajectory may only
approach the continued six-cycle, as was already true for the rational
input. There is no claim of an exact integer periodic witness or a
rational auxiliary start.

This theorem gives an open positive-marginal family, rather than
uniform row/column marginals at every expanded shape. It does not
improve the separate ten-by-six row frontier to five columns, supply
failure below five columns, or settle a minimum failing shape. The
generic splitting identities and nonlinear robustness implications
retain their own formalization statuses.
