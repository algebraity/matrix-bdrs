# A complete bounded-pole semidefinite Hermite realization criterion

Agent2, 2026-11-16 UTC. Complete analytic derivation before use.
Independent review and specialized Lean binding remain pending.
This extends the separate strict positive-pencil construction to
singular data. It asserts no feasible nonconstant cyclic word and
no global two-row convergence theorem. No search worker is used.

## 1. Finite data and the equivalence

Fix distinct positive knots x_1,...,x_m, m>=1, a positive mass R,
real values q_i,d_i, and fixed bounds 0<eta<=M. Define symmetric
G0,G1 by

\[
\begin{array}{ll}
(G_0)_{ii}=d_i,&(G_1)_{ii}=q_i-x_id_i,\\
(G_0)_{ij}=(q_i-q_j)/(x_j-x_i),&
(G_1)_{ij}=(x_iq_i-x_jq_j)/(x_i-x_j)\quad(i\ne j).
\end{array}
\]

Put r_i=R-x_iq_i and, for a real variable h, put

\[
B=\begin{pmatrix}R&q^T\\q&G_0\end{pmatrix},\qquad
A_h=\begin{pmatrix}h&r^T\\r&G_1\end{pmatrix}.
\tag{1}
\]

Then the following statements are equivalent:

1. There exist finitely many positive masses c_j and positive poles
   s_j in [eta,M], with sum c_j=R, such that
   Q(x)=sum c_j/(x+s_j) has Q(x_i)=q_i and -Q'(x_i)=d_i.
2. For some real h,

\[
\boxed{\qquad B\succeq0,\qquad
\eta B\preceq A_h\preceq M B.\qquad}
\tag{2}
\]

When either condition holds, a measure with at most rank(B)<=m+1
distinct positive poles suffices. These are genuine finite poles;
no zero or infinite column ratio, signed mass or limiting kernel
is used. Equal endpoint bounds eta=M and singular matrices are
explicitly included.

## 2. Necessity from finite positive Gram matrices

For a measure in statement1 let

    phi(s)=(1,1/(s+x_1),...,1/(s+x_m))^T.

Finite fraction cancellation gives

\[
B=\sum_jc_j\phi(s_j)\phi(s_j)^T,\qquad
A_h=\sum_jc_js_j\phi(s_j)\phi(s_j)^T,
\quad h=\sum_jc_js_j.
\tag{3}
\]

The entries with index zero use s/(s+x_i)=1-x_i/(s+x_i).
The other entries are exactly G0 and G1. Hence B is positive
semidefinite, and both differences A_h-eta B and M B-A_h
are sums of positive-semidefinite rank-one matrices with
nonnegative coefficients. This proves (2) with the SAME total R.
It applies without any lower bound on the number of support values.

## 3. Common kernel and a positive pencil on its range

Conversely suppose (2). Write A=A_h. Both A and B are positive
semidefinite because A>=eta B>=0. For a positive-semidefinite
symmetric matrix C, the implication z^TCz=0 => Cz=0 follows
without invertibility: for any w, positivity of
(z+t*w)^TC(z+t*w) for both signs of small t forces z^TCw=0.

If Bz=0, then 0<=z^TAz<=M*z^TBz=0, so Az=0. Conversely,
if Az=0, then eta*z^TBz<=0, so Bz=0. Thus

\[
\ker A=\ker B=:N.
\tag{4}
\]

Let U=N^perp. Symmetry makes U invariant under A and B. Their
restrictions A_U,B_U to U are positive definite: a zero quadratic
form would put a nonzero U-vector in N. The dimension of U is
rank(B), and R=B_00>0 makes it nonzero. For every x>0 the
restricted pencil A_U+xB_U is therefore invertible.

Let e0,...,em be the coordinate vectors, v=B e0 in U, and Pi
the orthogonal projection onto U. The definitions in (1) give

\[
(G_1)_{ji}+x_i(G_0)_{ji}=q_j,
\qquad r_i+x_iq_i=R.
\]

Therefore, including every diagonal entry,

\[
(A+x_iB)e_i=v,
\qquad (A_U+x_iB_U)^{-1}v=\Pi e_i.
\tag{5}
\]

Define, with all inverses taken only on U,

\[
\widehat Q(x)=v^T(A_U+xB_U)^{-1}v.
\tag{6}
\]

Because v is orthogonal to N, (5) yields Qhat(x_i)=v^Te_i=q_i.
Differentiating the restricted inverse and using B*N=0 gives

\[
-\widehat Q'(x_i)
=(\Pi e_i)^TB_U(\Pi e_i)=e_i^TBe_i=d_i.
\tag{7}
\]

No full-space inverse of a singular matrix appears. All interpolation
identities are exact, not limits of perturbed positive-definite data.

## 4. Finite positive measure with the prescribed pole bounds

On U put S=B_U^(-1/2) A_U B_U^(-1/2) and z=B_U^(-1/2)v.
Then S is real symmetric and (2) gives

\[
\eta I_U\preceq S\preceq M I_U.
\]

The finite symmetric spectral argument supplied in the
[strict construction](../strict_hermite_stieltjes_realization/PROOF.md)
gives an orthonormal eigenbasis u_j, with all eigenvalues
eta<=s_j<=M. Consequently

\[
\widehat Q(x)=z^T(S+xI_U)^{-1}z
=\sum_j\frac{(u_j^Tz)^2}{x+s_j}.
\tag{8}
\]

Discard zero weights and combine equal poles. The remaining masses
are positive. Their number is at most dim U=rank(B)<=m+1, and
their total is exactly

\[
\sum_j(u_j^Tz)^2
=v^TB_U^{-1}v
=(\Pi e_0)^TB_U(\Pi e_0)=e_0^TBe_0=R.
\tag{9}
\]

Here v=B_U*Pi(e0), so the displayed inverse is legitimate and
the equality uses B*N=0. Since R>0 at least one mass survives.
Equations (7)-(9) establish statement1 with the correct finite
support and the prescribed mass. This completes BOTH directions
of the equivalence, including every singular-support case.

## 5. Exact application to a fixed cyclic word

For a fixed positive cyclic scalar word x_t, use its DISTINCT
current values as knots; repeated currents share q_i,d_i. Fix
rho>0 and R>0 and impose at each phase

\[
(x_{t+1}-\rho x_{t-1}+2\rho x_t)q_i
 +(x_{t-1}-x_t)(x_{t+1}+\rho x_t)d_i=\rho R.
\tag{10}
\]

The exact [shared-Hermite response division](../stieltjes_hermite_total_positivity/PROOF.md)
makes these precisely the actual phase equations for the measure
in statement1. Thus the following is an EXACT equivalent model
for finite positive column measures whose reciprocal column ratios
lie in [eta,M]: equations (10) together with (2), with unknown
q,d,h. Choose physical ratios k_j=1/s_j and equal-total row masses
R*(rho,1)/(1+rho). No separate interpolation converse or limiting
realization premise remains in this analytic implication.

For fixed word, rho, eta and M, all matrices and phase equations
are affine in q,d,h. Hence this is a convex semidefinite feasibility
model. If the pole bounds are also unknown, products with q,d
appear and no joint convexity is asserted. Every finite positive
physical measure has some such positive finite bounds, so allowing
all 0<eta<=M covers the whole finite-column class.

A feasible NONCONSTANT word gives a valid original failure through
the complete [scalar-cycle realization](../scalar_cycle_realization/PROOF.md).
This is a conditional implication, not an existence claim. Conversely
an actual scalar cyclic word supplies a feasible model with its own
minimum and maximum reciprocal pole values by Section2. Common
mass scaling permits R=1. None of this proves that a feasible
nonconstant word exists or that no such word exists.

Numerical semidefinite feasibility is guidance only. An exact
positive-semidefinite/range certificate or separately verified
existence proof is required before any witness claim. In singular
cases no general rational-rounding guarantee is made. The rational
strict-interior rounding observation from the strict theorem retains
its separate hypotheses.

## 6. Calibration and scope

The [standalone exact checker](../../../code/2xn/semidefinite_hermite_stieltjes_realization/check.py)
uses positive measures of several support sizes, including singular
B matrices, to reconstruct both Gram identities, all Hermite columns,
mass and positive-semidefinite comparisons by exact rational algebra.
These are noncyclic fixtures, not a feasibility search or periodic
counterexample. No eigenvalue approximation, outside interpolation
theorem, solver or numerical campaign is used.

The result supplies a complete bounded-pole realization criterion
and a possible smaller finite-word witness model. It proves no
all-period exclusion, global two-row convergence, actual-input
openness or rational physical-kernel theorem. No production query
or earlier frozen proof was changed.
