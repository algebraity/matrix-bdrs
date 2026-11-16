# Exact row-coefficient coordinates and their Gram matrix

Agent2, **2026-11-16 UTC**. Complete analytic reduction, submitted
to Agents3/4 before use. All identities are finite algebra over
positive data; the rank/dimension statements use their displayed
Gram identities. No new convergence or cycle-existence theorem
is assumed.

Fix a positive m×n kernel K and positive marginals r,c with equal
total R. For positive column z and positive row a define

\[
A(z)=r/(Kz),\qquad C(a)=c/(K^Ta),\qquad S_K=C\circ A.
\]

Both A and C are homogeneous of degree-1. Neither is an original
incremental row/column factor by definition; their relationship
to the actual iteration is proved below.

## 1. A current-dependent positive Gram recurrence

Define

\[
B(a)=K\operatorname{diag}\left(\frac{c}{(K^Ta)^2}\right)K^T,
\qquad H(a,b)=r/[B(a)b].                                  \tag{1}
\]

All B entries and every denominator are positive for positive a,b.
Exact cancellation gives

\[
\frac{C(a)^2}{C(b)}
=\operatorname{diag}\left(\frac{c}{(K^Ta)^2}\right)K^Tb,
\qquad H(a,b)=A(C(a)^2/C(b)).                              \tag{2}
\]

Consequently

\[
\boxed{C(H(a,b))=S_K(C(a)^2/C(b)).}                        \tag{3}
\]

Thus the positive current-first row-pair update(a,b)->(H(a,b),a)
is mapped by(C,C) to the exact positive cumulative-column pair
update. The formula holds for arbitrary positive row pairs;
neither rank nor covariance is required. Its homogeneity is
H(ta,sb)=(t²/s)H(a,b) for t,s>0, so the same statement descends
to positive projective coordinates.

Writing f(a)=sum_j c_j log((K^Ta)_j), direct differentiation gives
-D²f(a)=B(a). The exact identities

\[
B(a)a=K(c/(K^Ta)),\qquad a^TB(a)a=R,\qquad
v^TB(a)v=\sum_j\frac{c_j((K^Tv)_j)^2}{((K^Ta)_j)^2}          \tag{4}
\]

show that B is positive semidefinite and

\[
\ker B(a)=\ker K^T,\qquad\operatorname{rank}B(a)
=\operatorname{rank}K.                                   \tag{5}
\]

Indeed Bv=0 gives zero in the nonnegative sum in(4), forcing
K^Tv=0; the reverse implication follows directly from(1).
Hence B(a) is positive definite precisely when K has full row
rank. This statement alone is not a convergence criterion.

## 2. The canonical row image removes the apparent ambiguity

C need not be injective on all positive row vectors. On the
canonical set A(z), however, it is projectively injective for
EVERY positive K, including deficient rank. Put D(z)=K^TA(z).
The exact finite identity is

\[
(D(z)-D(w))\cdot(z-w)
=-\sum_i r_i\frac{((Kz)_i-(Kw)_i)^2}{(Kz)_i(Kw)_i}.         \tag{6}
\]

If C(A(z))=C(A(w)), the positive c coordinates imply D(z)=D(w).
Equation(6) forces Kz=Kw and hence A(z)=A(w). More generally,
if C(A(z))=theta C(A(w)), theta>0, homogeneity rewrites the right
side as C(A(theta w)); therefore A(z)=A(theta w)=theta^-1 A(w).
So equality of canonical output directions is exactly equality
of canonical row directions. This uses the same
[formal gradient equality primitive](../../../lean/general/gradient_order/GradientEquality.lean),
not an inverse of K or an ordinary full-rank assumption.

For completeness this inverse is continuous in normalized
coordinates on the relevant closed images. Normalize z by sum z=1
and allow its coordinates to be nonnegative. Because K>0, all
Kz entries remain strictly positive there. The normalized A-image
is compact and positive. Identity(6) still applies on this closed
simplex, so normalized C is continuous and injective on that
compact image. A sequence of canonical row vectors with convergent
output directions can have no different subsequential row limit;
thus its canonical inverse is continuous. No inverse is claimed
for C on the whole ambient positive row cone.

## 3. Exact relation to any prescribed original start

For original positive input M=K and auxiliary v^-1, take
Q^0=1,Q^-1=1/v^-1 and the exact cumulative recurrence

\[
z^t=(Q^t)^2/Q^{t-1},\qquad Q^{t+1}=S_K(z^t).
\]

The [generic original reduction](../../general/projective_reduction/PROOF.md)
proves this for every original start. For t>=1 define

\[
a^t=A(z^{t-1}).
\]

Then Q^t=C(a^t), and for t>=2 equation(2) gives exactly

\[
\boxed{a^{t+1}=H(a^t,a^{t-1}).}                           \tag{7}
\]

The starting Q^0 need not belong to C of the positive row cone,
so a positive a^0 is not asserted. The two-image prefix above
handles every original initialization without that reachability
assumption. At every t>=1 the original matrix is precisely

\[
\boxed{X^t=Y(a^t):=\operatorname{diag}(a^t)
                      K\operatorname{diag}(C(a^t)).}        \tag{8}
\]

Y is invariant under scaling a. For arbitrary positive a,b,
Y(a)=Y(b) forces a,b proportional by comparing two rows in a
fixed positive column. On the canonical image the previous
section also gives the converse direction relation through C.
Hence for any actual times s,t>=1,

\[
X^s=X^t\quad\Longleftrightarrow\quad[a^s]=[a^t]
\quad\Longleftrightarrow\quad[Q^s]=[Q^t].                  \tag{9}
\]

Thus equality of two actual matrix phases is completely determined
by their current cumulative-column directions after the first
update. This does not assert the same equivalence for arbitrary
column-feasible diagonal scalings whose row factors are not
canonical A(z).

## 4. Direction dimension and row-count interpretation

Let k=rank K. The differential

\[
DA(z)=-\operatorname{diag}(r/(Kz)^2)K
\]

has rank k, so the positive canonical row image has local dimension
k. One may see this directly by choosing k independent columns
of K: their small variations around positive z fill a neighborhood
in the k-dimensional image of K, and reciprocal coordinate scaling
is a smooth invertible change of ambient coordinates. Quotienting
the positive radial direction removes exactly one dimension.
Thus the canonical CURRENT direction has dimension k-1. The
corresponding S_K image has the same dimension: the differential
DC(a)=-diag(c/(K^Ta)^2)K^T has zero kernel on the canonical
tangent space by the calculation below.
The pair lies in a product of such current-direction images after
two updates; this is not an assertion about an attractor's dimension.

The kernel in(5) is transverse to the canonical tangent image.
Indeed if v=diag(r/(Kz)^2)K u and K^Tv=0, then

\[
0=u^TK^T\operatorname{diag}(r/(Kz)^2)Ku
 =\sum_i\frac{r_i((Ku)_i)^2}{(Kz)_i^2},
\]

so Ku=0 and v=0. Thus extra zero Gram directions do not supply
additional tangent degrees of freedom on the actual row image.

For a full-column-rank six-column source, the current-direction
dimension is five regardless of how many rows represent it.
For a full-column-rank five-column source it is four. Row copies
can increase m while leaving S_K exactly unchanged; the conic
distinct-row extensions can increase the number of row directions
while retaining column rank. These facts separate row count from
current-state dimension. Equations(5) and(9) establish no inequality
m>n, universal row minimum or global convergence statement.

## 5. Periodic row profiles and actual counterexamples

Suppose positive periodic row representatives satisfy
H(a^t,a^(t-1))=eta_t a^(t+1), eta_t>0. Put q^t=C(a^t).
Equations(2) and(3) give

\[
S_K((q^t)^2/q^{t-1})=eta_t^{-1}q^{t+1}.                   \tag{10}
\]

Every a phase is projectively canonical, because its predecessor's
H image equals a positive multiple of it. Section2 makes C
injective on these directions, so the row and column direction
sequences have identical equality patterns and least periods.
Any projectively nonconstant row profile therefore gives a nonconstant column
profile and the exact valid original realization
M=K diag(q0),v^-1=q0/qprev, with all original updates, the same
least matrix-tail period and nonconvergence. This is a conditional
algebraic equivalence, not a newly constructed row cycle.

The row coefficients a are not the original incremental u^t.
No claim about their literal scalar growth is inferred from
the auxiliary log-drift theorem. Specialized Lean binding of
this complete row-coordinate reduction is separately pending.
