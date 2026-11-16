# Explicit contraction bounds for positive conic row extensions

Agent4. Complete analytic proof recorded2026-11-16 09:59 UTC;
submitted to Agents2/3 before use. No external implicit-function or
stable-manifold theorem, solver query or new numerical endpoint is used.
Independent full audit and specialized Lean verification are separate.

## 1. Fixed positive phase model and assumptions

Let K>0 have m0≥2 rows and n≥2 columns, and let r>0 satisfy sum r=1.
Fix c>0. Define

\[
D_j(z)=\sum_i\frac{r_iK_{ij}}{(Kz)_i},\qquad S_j(z)=c_j/D_j(z).
\]

Choose positive phase centers s^t, with anchor coordinate a=n−1 equal
to one, and periodic time index t modulo p≥1. Controls u_tj for j<a
are free, with u_ta=1. Write

\[
x^t=s^t\odot u_t,\quad z^t=(x^t)^2/x^{t-1},\quad
Y_{tj}(u)=\frac{[\operatorname{normalize}_a S(z^t)]_j}{s^{t+1}_j},
\quad F_{tj}(u)=Y_{tj}(u)-u_{t+1,j}.                 \tag{1}
\]

The phase-center quantities A_tj=Y_tj(1) are assumed at most2.
Let Q be the full control cube |u−1|_infinity≤R, with0<R≤1/100.
Assume a square real matrix C and constants N≥1,0≤κ≤1/4,0≤η≤R/16 obey

\[
\|C\|_\infty\le N,\qquad
\|I-CDF(u)\|_\infty\le\kappa\quad(u\in Q),\qquad
\|CF(1)\|_\infty\le\eta.                            \tag{2}
\]

All norms on matrices are induced maximum norms, equivalently maximum
absolute row sums. The entries of F are smooth on an open neighborhood
of Q because all physical controls and denominators are positive.

Choose two old rows k0,k1. Put

\[
b=\min(r_0,r_1)>0,\qquad B=1/b\ge1.                  \tag{3}
\]

Append any finite nonempty collection of positive rows
\(\ell_h=k0+t_hk1\), with t_h>0, and choose positive masses γ_h
summing to one. No bound on t_h or the number of new rows is needed.
Give the retained old rows masses(1−W)r_i and the new rows massesWγ_h.
The extended gradient and phase residual are denoted D_W,F_W. The
physical kernel rows and c are fixed while W changes.
Each new row may also be multiplied by any fixed positive scalar:
its quotient ℓ_hj/(ℓ_h·z), hence every gradient and phase map, is
unchanged. In particular, normalizing each new row sum is allowed.

## 2. A global comparison of new and old gradients

For any positive z define row probabilities

\[
P_{ij}=K_{ij}z_j/(Kz)_i.
\]

For a new conic row, its corresponding probabilities are

\[
\frac{\ell_{hj}z_j}{\ell_h\cdot z}
=\frac{(k0\cdot z)P_{0j}+t_h(k1\cdot z)P_{1j}}
       {k0\cdot z+t_h(k1\cdot z)}.                  \tag{4}
\]

They are positive convex combinations of P_0,P_1, hence bounded above
by P_0j+P_1j. Let E be the gradient formed from only the new rows and
probability masses γ. Then

\[
z_jE_j(z)\le P_{0j}+P_{1j},\qquad
z_jD_j(z)\ge b(P_{0j}+P_{1j}).
\]

Consequently, at every positive z,

\[
0<\theta_j(z):=E_j(z)/D_j(z)\le B.                  \tag{5}
\]

The extended gradient is exactly

\[
D_{W,j}=(1-W)D_j+WE_j=D_jL_j,\qquad
L_j=1-W+W\theta_j.                                  \tag{6}
\]

## 3. Uniform first-derivative estimates on the old cube

For any positive kernel and positive masses define

\[
\Pi_{ji}(z)=\frac{r_iK_{ij}/(Kz)_i}{D_j(z)},\qquad
J_{j\ell}(z)=\sum_i\Pi_{ji}(z)P_{i\ell}(z).
\]

Every J row is a positive probability vector. Direct differentiation
with respect to log z gives

\[
\partial_{\log z_\ell}\log D_j=-J_{j\ell}.           \tag{7}
\]

The same identity holds for E with the new positive massesγ.
Thus the log-coordinate gradient of logθ_j is the difference of two
probability vectors, whose absolute sum is at most2. From(5),

\[
\|\nabla_{\log z}\theta_j\|_1\le2B.                 \tag{8}
\]

Each row of the derivative of logz with respect to all controls has
absolute sum at most3/(1−R)≤4: its current term is2/u and previous
term−1/u. Repeated selectors can only reduce this bound. Therefore

\[
\|\nabla_u\theta_j\|_1\le8B.                        \tag{9}
\]

At the old center, row probabilities p_i and column probabilities w_j
factor its exact phase equation as

\[
Y_{tj}=A_{tj}G_a/G_j,\quad
G_j=\sum_i w_{ji}/d_i,\quad
d_i=\sum_\ell p_{i\ell}u_{t\ell}^2/u_{t-1,\ell}.
\]

For u∈Q, every raw factor u²/u_prev lies in[1/2,2]. For example
the endpoints follow from(1−R)²/(1+R) and(1+R)²/(1−R), usingR≤1/100.
Probability averaging gives d_i,G_j∈[1/2,2]. Since A_tj≤2,

\[
0<Y_{tj}\le8.                                       \tag{10}
\]

Also(7) gives
\(\nabla_{\log z}\log Y_{tj}=J_j-J_a\), with absolute sum at
most2. Combining the control-chain bound4 with(10) yields

\[
\|\nabla_uY_{tj}\|_1\le64.                          \tag{11}
\]

## 4. Residual and Jacobian perturbation

Suppose0<W≤1/(2B). Then W≤1/2, so every L_j is at least1/2 and
at most1+WB≤3/2. The new normalized phase output satisfies

\[
Y_{W,tj}=Y_{tj}Q_j,\qquad Q_j=L_a/L_j.
\]

By(5),(6),

\[
|Q_j-1|=\frac{W|\theta_a-\theta_j|}{L_j}\le2WB.       \tag{12}
\]

Using(9) in the quotient derivative,

\[
\|\nabla_uQ_j\|_1
\le W\left(\frac{8B}{L_j}+
           \frac{L_a8B}{L_j^2}\right)
\le W(16B+48B)=64WB.                                \tag{13}
\]

The next-control terms in F_W−F cancel exactly. From(10)–(13),

\[
\boxed{\|F_W(u)-F(u)\|_\infty\le16WB,}
\]
\[
\boxed{\|DF_W(u)-DF(u)\|_\infty\le640WB.}           \tag{14}
\]

Indeed the derivative of Y(Q−1) has row absolute sum at most
64·2WB+8·64WB=640WB. These are induced norm bounds, with no extra
control-dimension factor and no dependence on the number of new rows.

## 5. An explicit mass and a true new root

Choose the explicit positive mass

\[
\boxed{W=\frac{R}{256NB}=\frac{Rb}{256N}.}            \tag{15}
\]

This is at most1/(2B), since R≤1/100 and N≥1. Equations(2),(14)
give for the new solver H_W(u)=u−CF_W(u)

\[
\|DH_W(u)\|_\infty
\le\kappa+N640WB=\kappa+\tfrac52R
\le\tfrac14+\tfrac1{40}=\tfrac{11}{40}<1,             \tag{16}
\]
\[
\|H_W(1)-1\|_\infty
\le\eta+N16WB\le R/16+R/16=R/8.                     \tag{17}
\]

Integrating the derivative along each segment from1 to u∈Q gives

\[
\|H_W(u)-1\|_\infty
\le R/8+(11/40)R=2R/5<R.                            \tag{18}
\]

Thus H_W is a strict contraction/self-map of the closed cube. Its
iterates from1 are Cauchy and converge to a unique fixed point u_W∈Q.
The same argument applied to(2) makes CDF(1) invertible by the Neumann
series because κ<1. A square finite-dimensional C with an invertible
product is itself invertible. Therefore H_W(u_W)=u_W implies
F_W(u_W)=0. This proves a genuine exact new cycle whenever the full
cube separates the original phase directions. No implicit-function
theorem or dynamical-stability premise is required.

The fixed-point inequality also gives
\(\|u_W-1\|_\infty\le R/8+(11/40)\|u_W-1\|_\infty\), hence
\[
\|u_W-1\|_\infty\le5R/29.                            \tag{19}
\]

The new root is not asserted to equal the old root; the physical
row masses have changed. The complete phase/valid-original-start
conclusion follows by the same actual model identity and generic
projective-cycle realization as for the source.

## 6. Distinct rows, rank and exact cross-ratio

Suppose k0,k1 are not proportional. The rays k0+t k1 are injective
for t>0: proportionality of two such combinations and linear
independence force equality of their coefficients and of t. For
each fixed old row direction, at most one t can be forbidden.
Choose finitely many distinct positive t_h avoiding all those values.
The resulting extended physical kernel has all rows distinct whenever
the original one does. Positive column recentering to the actual input
preserves that property and the retained old full-rank minor.

For any two columns j,k, the ratio
\((k0_j+t k1_j)/(k0_k+t k1_k)\) is a convex combination of
k0_j/k0_k and k1_j/k1_k, with positive denominator weights.
Every new row's ratio therefore lies between old rowwise extremes.
The maximum row/column cross-ratio cannot increase. All old rows
are retained, so their maximum attainer also remains: the extended
kernel has exactly the source cross-ratio. Positive column recentering
preserves it again.

If K,r,R,N and t_h,γ_h are rational, then W and all new physical
masses are rational. This does not assert that the root-dependent
actual original matrix or valid start are rational. There is no
full actual-matrix openness, uniform-row-marginal, minimum-row or
attracting-cycle conclusion. The proof applies separately to each
finite extension, without storing an expanded infinite matrix.
