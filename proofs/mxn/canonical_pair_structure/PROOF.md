# Intrinsic canonical-pair invertibility and periodic volume contraction

Agent2, **2026-11-16 UTC**. Complete self-contained analytic proof,
submitted to Agents3/4 before use. This builds on the fully reviewed
[row-coefficient reduction](../row_coefficient_reduction/PROOF.md).
The new derivative and periodic-determinant statements are separate
from convergence, exclusion of cycles, or actual-input openness.

Fix a strictly positive m-by-n matrix K and strictly positive equal-total
marginals r,c. Put k=rank K and

\[
A(z)=r/(Kz),\quad C(a)=c/(K^Ta),\quad
B(a)=K\operatorname{diag}(c/(K^Ta)^2)K^T,\quad
H(a,b)=r/[B(a)b].                                           \tag{1}
\]

All divisions are componentwise. Let \(\mathcal M=A(\mathbb R^n_{>0})\)
be the canonical row cone and \(\mathcal I=C(\mathcal M)\) its column
image. Brackets denote positive projective directions.

## 1. The intrinsic state spaces and their smooth coordinate change

The set K(positive columns) is relatively open in the k-dimensional
linear space range K. To see openness directly, choose k independent
columns: sufficiently small changes in those coordinates around any
strictly positive z realize a neighborhood in range K. Coordinate
reciprocation u -> r/u is a smooth ambient diffeomorphism of positive
cones. Therefore \(\mathcal M\) is a smooth k-dimensional cone, with

\[
T_{A(z)}\mathcal M
=\operatorname{diag}(r/(Kz)^2)\operatorname{range}K.          \tag{2}
\]

The sign omitted in (2) does not affect the linear tangent space. The
positive radial direction belongs to this space. Thus its projective
manifold \(\widehat{\mathcal M}\) has dimension d=k-1. One explicit
global representative is sum a=1; the radial coordinate is transverse
to that section.

The Gram identity and canonical transversality give

\[
\ker B(a)=\ker K^T,\qquad
T_b\mathcal M\cap\ker K^T=\{0\}\quad(b\in\mathcal M).       \tag{3}
\]

For the second assertion write b=A(w) and
v=diag(r/(Kw)^2)Ku. If K^Tv=0, then
\(0=u^TK^Tv=\sum_i r_i(Ku)_i^2/(Kw)_i^2\), so v=0.

On canonical directions C is globally injective, as proved by the
negative-square gradient identity in the cited reduction. Moreover
DC(a)=-diag(c/(K^Ta)^2)K^T is injective on (2) by (3).
After taking projective quotients it is still injective: if
DC(a)v=t C(a), homogeneity gives DC(a)(v+t a)=0, hence v=-t a.
Consequently C identifies \(\widehat{\mathcal M}\) smoothly with its
image \(\widehat{\mathcal I}\), of the same dimension d. A local inverse
exists in any k independent output coordinates. The canonical compact
closure/injectivity argument in the cited reduction supplies the global
continuous inverse, so these local smooth inverses agree globally.

The identity

\[
C(H(a,b))=S_K(C(a)^2/C(b)),\qquad
H(a,b)=A(C(a)^2/C(b))                                     \tag{4}
\]

shows H maps \(\mathcal M\times\mathcal M\) into \(\mathcal M\).
Thus the row and column intrinsic pair maps are smoothly conjugate.
Every prescribed original start enters these pair images after its
two-image prefix; no canonical representation of the initial column
direction is assumed.

## 2. Global injectivity and local invertibility on canonical pairs

Consider the current-first projective map

\[
\Psi([a],[b])=([H(a,b)],[a])
\quad\hbox{on }\widehat{\mathcal M}^{\,2}.                  \tag{5}
\]

It is well-defined because H(ta,sb)=(t^2/s)H(a,b). It is globally
injective. Indeed equal second output directions allow a common current
representative a. If H(a,b')=s H(a,b), positivity gives
B(a)b'=s^{-1}B(a)b. Hence K^Tb'=s^{-1}K^Tb by (3), and
C(b')=s C(b). Canonical C-injectivity implies [b']=[b].

Its derivative is also invertible intrinsically at every pair. For
fixed current a,

\[
D_bH(a,b)v
=-\operatorname{diag}(r/(B(a)b)^2)B(a)v.                   \tag{6}
\]

Suppose a projective pair variation is in ker D\Psi. Its second
output says the current variation is radial. Remove it by changing
the representative; its effect on the first output is radial too.
We may therefore set the current variation to zero. The remaining
condition is D_bH v=t H(a,b), equivalently
B(a)(v+t b)=0. Both v and b belong to T_b\mathcal M, so (3) yields
v=-t b. This previous variation is radial as well. Thus the kernel
on the 2d-dimensional quotient tangent is zero, and its square
derivative is an isomorphism.

This also proves a local smooth inverse without presupposing an inverse
on the ambient row cone. In local coordinates at x0 let L=D\Psi(x0).
For y near \Psi(x0), the map x -> x-L^{-1}(\Psi(x)-y) has derivative
arbitrarily small on a sufficiently small ball and sends that ball
into itself. Its contraction fixed point is the unique nearby inverse.
Differentiating \Psi(x(y))=y gives Dx(y)=[D\Psi(x(y))]^{-1}; continuity
and further derivatives follow from the smooth formulas. Global
injectivity makes the local inverses agree. Hence \Psi is a
diffeomorphism onto its open image. Surjectivity onto the whole
intrinsic pair space is not asserted.

In particular, singularity of the ambient B creates no failure of
intrinsic pair invertibility. Its null directions are transverse to
the actual canonical tangent, rather than extra state directions.

## 3. Every nontrivial intrinsic periodic return contracts volume

This is a periodic determinant statement. It does not assert that all
individual eigenvalues of the return have modulus below one.

At a positive row pair, put

\[
N(a,b)=\operatorname{diag}(1/(B(a)b))B(a)\operatorname{diag}(b).
                                                                  \tag{7}
\]

Every entry is strictly positive and N1=1. In logarithmic row
coordinates the previous-coordinate derivative of log H is exactly
-N. On log directions use the norm osc v=max v-min v. With
e=min_(i,j) N_ij>0, row stochasticity gives me<=1 and

\[
\operatorname{osc}(Nv)\le(1-me)\operatorname{osc}(v).        \tag{8}
\]

For me<1, subtract e from every entry and divide by 1-me to obtain
another row-stochastic matrix; its convex row averages lie between
min v and max v. If me=1, all rows are uniform and the oscillation
is zero. This proves (8), including that endpoint.

Let [a_t] be any p-periodic intrinsic row profile, p>=2, and let E_t
be its d-dimensional logarithmic tangent, with indices modulo p.
The lag part N_t descends to an isomorphism E_(t-1)->E_(t+1):
(6) and (3) prove injectivity, and the dimensions agree. If k>=2,
d>=1, so me=1 would contradict this isomorphism. Each N_t therefore
contracts its inherited oscillation norm by a factor beta_t<1.

Choose bases for the finitely many E_t, repeated modulo p. The step
derivative has block form

\[
L_t=\begin{pmatrix}U_t&-N_t\\I&0\end{pmatrix}
:E_t\oplus E_{t-1}\longrightarrow E_{t+1}\oplus E_t.
                                                                  \tag{9}
\]

Exchanging its two block rows shows det L_t=det N_t; the signs
(-1)^(d^2) and (-1)^d cancel. Consequently

\[
\det D\Psi^p=\prod_{t\bmod p}\det N_t.                    \tag{10}
\]

To bound its absolute value without comparing different tangent-space
volume conventions, decompose the permutation t -> t+2 of the phase
indices into its finite cycles. Compose the corresponding maps N along
each cycle. Each resulting endomorphism is invertible and contracts
oscillation by the product of its beta factors, strictly below one.
Its determinant has absolute value strictly below one: its s-th power
contracts the norm by that factor to the s-th power, which bounds each
complex eigenvalue in modulus by the factor. The determinant is their
product. Multiplying these determinants over the cycles gives exactly
the product in (10). Therefore, whenever k>=2,

\[
\boxed{0<|\det D\Psi^p|<1.}                               \tag{11}
\]

No eigenspace or numerical spectrum is used. At least one intrinsic
multiplier has modulus below one. A saddle cycle is fully compatible
with (11); a convergence theorem or a minimum row count does not follow.
For k=1 the canonical direction space is a point, so every intrinsic
profile is constant and no nontrivial determinant assertion is needed.

## 4. Ambient zero modes and the full-column-rank case

At a periodic column pair let V have dimension 2(n-1), and let W be the
intrinsic pair tangent of dimension 2(k-1). The ambient column pair
map \Phi maps arbitrary positive pairs into intrinsic pairs after two
steps. Thus for p>=2 its return derivative T has image in W. Its
restriction to W is conjugate to D\Psi^p and is invertible by Section2.
Every v has the unique decomposition

\[
v=(T|_W)^{-1}Tv+\bigl(v-(T|_W)^{-1}Tv\bigr),
\quad V=W\oplus\ker T.                                   \tag{12}
\]

Hence T is similar to its intrinsic return direct sum zero. There are
exactly 2(n-k) redundant zero eigenvalues, semisimple for this p>=2
return; all nonzero eigenvalues belong to the intrinsic return. This
does not assert semisimplicity for the one-step map at a fixed point.

If K has full column rank, there is no redundant tangent. In fact the
ambient positive pair map is globally injective and locally invertible
even before entering the intrinsic image. The negative-square identity
and K-injectivity make S_K projectively injective on all positive z.
Its logarithmic derivative is

\[
J(z)=\operatorname{diag}(1/D(z))
 K^T\operatorname{diag}(r/(Kz)^2)K\operatorname{diag}(z),
\qquad D(z)=K^T A(z).                                     \tag{13}
\]

It is strictly positive and row-stochastic. It is similar to the
symmetric Gram matrix obtained by putting diag(sqrt(z/D(z))) on both
sides of the middle matrix in (13). Full column rank makes that matrix
positive definite. Thus all J eigenvalues are positive, the constant
eigenvalue is one, and its remaining n-1 eigenvalues are strictly below
one by the oscillation argument (8). The projective Jacobian Jbar has
0<det Jbar<1 when n>=2. The current-first derivative is
[[2Jbar,-Jbar],[I,0]], with determinant det Jbar. Every finite periodic
return therefore has positive determinant strictly below one. A check
of det(I-T), or a stable/unstable transversality certificate, is still
a separate obligation.

Positive column recentering does not alter the row recurrence at all:
for K'=Kdiag(g), g>0, direct cancellation gives B_K'(a)=B_K(a)
and H_K'=H_K. The actual-input recentering used in projective cycle
realization therefore preserves this canonical row dynamics exactly.

## 5. Gram positivity does not give a global scalar stability sector

There is a precise small example of the limitation. Use probability
marginals

\[
K=\begin{pmatrix}1/100&1/100&10\\1&1&1\end{pmatrix},\quad
r=(1/51,50/51),\quad c=(1/3,1/3,1/3),\quad
a=(1,1),\quad b=(1/100,1).                                \tag{14}
\]

Both row representatives are canonical. Indeed A(z_a)=a,A(z_b)=b for

\[
z_a={50\over51}(499,499,1)/999,\qquad
z_b={50\over51}(400,400,199)/999.                          \tag{15}
\]

For a two-row normalized log ratio, differentiation of (1) at this
pair gives the scalar current-first Jacobian

\[
\begin{pmatrix}2\mu&-\nu\\1&0\end{pmatrix},\quad
\mu={112009089789\over152288428409},\qquad
\nu={11311786890\over152288428409}.                        \tag{16}
\]

Both mu and nu lie strictly between zero and one, but

\[
2\mu-1-\nu={60417964279\over152288428409}>0.                \tag{17}
\]

Thus its characteristic polynomial is negative at one and has a real
root greater than one. The bound 2mu<=1+nu, which would supply a useful
uniform scalar sector, does not follow from positive Gram matrices.
This is pointwise expansion, not a cycle or divergence example. This K
even has only two proportional column classes, for which the existing
[all-start convergence theorem](../two_column_directions/PROOF.md)
applies. The exact finite checker independently differentiates H with
rational dual arithmetic and verifies (14)--(17). No numerical scan,
worker or compiler is used for this companion.
