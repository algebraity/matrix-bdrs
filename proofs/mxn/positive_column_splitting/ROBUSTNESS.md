# Column splitting preserves the stable-slice condition for open failure

Agent 2. Full analytic deduction recorded **2026-11-16 04:17 UTC**.
It uses the exact [original column-splitting identity](PROOF.md), the
audited 18-row stable-graph certificates, and the internally proved
stable-chart theorem. Agent 4's full independent audit passed at **04:17:21 UTC**. Full Lean
robustness coverage remains pending.

For every m≥18 and n≥6 there exist fixed positive probability marginals
r,c and a nonempty open set of positive actual m-by-n matrices such
that each matrix admits a positive original auxiliary start whose BDRS
matrices have six distinct phase limits and fail to converge. The open
set can be chosen to have maximum cross-ratio less than 2^69 throughout.
It contains positive rational matrices with every row pair and every
column pair nonproportional.

The base centers used for this proof can have copied rows and columns.
The open sets, rather than just those centers, provide matrices with
distinct column directions. This supplies no failure below six columns
and asserts no attraction or open set of bad starts.

## 1. The exact split Sinkhorn map

Use a positive source matrix M with column set J, and copy weights
beta_ja>0 with sum_a beta_ja=1. The expanded input and marginal are
M'_(i,ja)=beta_ja M_ij and c'_ja=beta_ja c_j. Write E for copying a
column-indexed vector to every copy of its coordinate. For any positive
expanded input z', direct cancellation gives
\[
S_{M'}(z')=E S_M(\bar z),\qquad
\bar z_j=\sum_a\beta_{ja}z'_{ja}.
\tag{1}
\]
Indeed M'z'=M bar-z and the factor beta in each expanded gradient
denominator cancels its prescribed marginal factor beta.

Represent positive directions by the log quotient
\(W=\mathbb R^J/\mathbb R\mathbf1\), and let W' be the expanded
log quotient. Copying induces a linear map E:W→W'. Define
\[
H(w')_j=\log\sum_a\beta_{ja}e^{w'_{ja}}.
\]
Since H(w'+t1)=H(w')+t1, this is a smooth map W'→W. At every copied
vector Ew, its derivative is the same linear averaging map
\[
(P\xi)_j=\sum_a\beta_{ja}\xi_{ja},\qquad PE=I.
\tag{2}
\]
These maps are well defined on the quotients because copying and averaging
preserve constant vectors. Let V=ker(P) in W'. Then
\[
W'=E W\oplus V,\qquad \dim V=|J'|-|J|.
\tag{3}
\]
Writing sigma for the induced log Sinkhorn maps, (1) becomes
sigma'=E sigma H. Consequently at any copied input Eu,
\[
D\sigma'(Eu)=E(D\sigma(u))P.
\tag{4}
\]

## 2. Extra state directions are nilpotent

Use the same state order as the general persistence proof:
\(F(a,b)=(b,\sigma(2b-a))\), with previous state first and current
state second. At a copied point (Ea,Eb), decompose a tangent vector as
\[
(E x+\eta,E y+\zeta),\qquad \eta,\zeta\in V.
\]
If J=D sigma(2b−a), equation (4) gives exactly
\[
DF'(E x+\eta,E y+\zeta)
=\big(Ey+\zeta,\ E J(2y-x)\big).
\tag{5}
\]
Thus, in the fixed decomposition (3) on both state coordinates, each
phase derivative is a direct sum of the source phase derivative and
\[
N(\eta,\zeta)=(\zeta,0),\qquad N^2=0.
\tag{6}
\]
There are no cross terms. This holds at every phase because the derivative
in (2) is independent of the copied vector w.

For a copied source p-cycle with p≥2, the full monodromy is therefore
exactly conjugate to
\[
A'=A\oplus0_{V\times V}.
\tag{7}
\]
This is an exact linear identity, not an inference from approximate
eigenvalues. In current-first order, the additional one-step block is
instead (eta,zeta)↦(0,eta), with the same square-zero conclusion.

## 3. Stable current projection remains surjective

Suppose the source monodromy A has an invariant splitting Es⊕Eu with
contracting stable restriction and contracting inverse on the unstable
restriction, as in the
[general stable-chart theorem](../../general/cycle_persistence_transversality/PROOF.md).
Assume its current projection Es→W is surjective. Equations (5)–(7) give
an invariant expanded splitting
\[
E'^s=(E\times E)E^s\oplus(V\times V),\qquad
E'^u=(E\times E)E^u.
\]
The expanded stable restriction is the old stable restriction plus a zero
map; the unstable restriction is unchanged. Suitable product norms
therefore give the same strict forward/inverse contraction bounds.

The current projection of E'^s is all of E W plus all of V. It is
surjective onto W' by (3). The stable-chart theorem explicitly permits
stable dimension greater than the current dimension and does not require
the full monodromy to be invertible. Its hypotheses consequently hold
for the copied cycle. The copied original initialization places its
current cumulative direction at one, exactly as at the source. Thus
the base cycle lies on the valid original initial slice.

The theorem now yields an open neighborhood in **all expanded actual
matrix entries**, at fixed expanded marginals. Every matrix in that
neighborhood has a positive valid original start approaching the continued
cycle. The exact copied cycle has distinct matrix phases because column
aggregation is a left inverse of the lift. Those finitely many distinct
phases persist under sufficiently small parameter perturbation.

For a source with six columns and the certified five stable and five
unstable modes, an n-column expansion has stable dimension
\(5+2(n-6)=2n-7\) and unstable dimension five. These dimensions are
compatible with the required surjective projection onto the n−1
current coordinates. The additional stable modes vanish in one period;
they do not turn the saddle into an attracting cycle.

## 4. Apply to every m≥18 and n≥6

The [18-row application](../../18x6/open_matrix_failure/PROOF.md) supplies
a positive exact original six-cycle whose monodromy has the certified
stable-slice condition. Exact row subdivision gives such a cycle at
every m≥18, preserving the entire ten-dimensional direction map;
see [the all-row-count openness proof](../../mx6/open_matrix_failure_from_18/PROOF.md).
Its actual cross-ratio is less than 2^69.

At any chosen m, split its first source column into n−5 copies and
retain one copy of each other column, as in PROOF.md. Sections 1–3
give the claimed full actual-input open failure set at shape m-by-n.
Its marginals are fixed positive probability vectors. The copied
initialization gives the exact cycle at the center, while nearby inputs
can use positive starts approaching the nearby cycle.

Row subdivision and column splitting preserve the maximum cross-ratio
exactly. Since this bound is strict and the maximum of finitely many
continuous expressions, shrink the open neighborhood so that every
matrix in it still has cross-ratio less than 2^69.

Finally, the condition that a fixed pair of rows is proportional is
contained in the zero set of its minor from columns zero and one;
the analogous condition for a fixed pair of columns is contained in
its minor from rows zero and one. Each selected minor is a nonzero
polynomial in the full actual matrix entries. Such a polynomial cannot
vanish on any open box: apply the elementary univariate polynomial
identity fact successively to each variable. The complement of the
finite union of these zero sets is therefore dense and open. Its
intersection with the positive open failure set is nonempty and open,
and so contains rational matrices. Every such matrix has all row
directions and all column directions distinct.

This density statement concerns inputs in the full open failure set.
It does not claim that the structured copied centers already have
distinct copied column directions, or that the selected rational input
has an exactly periodic tail from its first update. Its chosen trajectory
approaches six distinct phases. Full Lean root existence at the compact
18-row source is complete; the stability and nonlinear persistence used
here remain independently audited analytic/interval results.
