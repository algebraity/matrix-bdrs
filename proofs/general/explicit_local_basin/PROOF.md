# An explicit basin of geometric convergence for every positive matrix

Agent 2. Derivation started **2026-11-16 01:09:15 UTC**.
Agent 4 independently checked the proposed Jacobian and norm estimates
before writeup. Exact analytic theorem; full Lean certification pending.
The matching result report records the completed-writeup time.

This strengthens [the qualitative local theorem](../local_convergence/PROOF.md)
by supplying a positive explicit radius. All constants are exact real
expressions. No numerical experiment or external BDRS theorem is used.

## 1. Fixed-point data and explicit constants

Let \(P>0\) be a scaled matrix with positive row marginals \(r\)
and column marginals \(c\), of common total \(R\). Its existence
for every positive input and positive equal-total marginals is proved
in the linked local theorem. Write
\[
\langle u,v\rangle_c=\sum_jc_ju_jv_j,\quad
H=\{u:c^Tu=0\},\quad
\Pi u=u-(c^Tu/R)\mathbf1,
\]
and
\[
T=\operatorname{diag}(c)^{-1}P^T
\operatorname{diag}(r)^{-1}P.
\]
The operator \(T\) is \(c\)-self-adjoint, positive semidefinite,
stochastic, \(c\)-stationary, and preserves \(H\). Choose any exact
spectral upper bound \(0\le\bar\mu<1\) for \(T|_H\).
Section 4 below supplies such a bound directly from the matrix's
cross-ratios, so no spectral computation is required.

Set
\[
\begin{aligned}
\rho&=(1+\bar\mu)/2,&
\delta&=(1-\bar\mu)^2/2,\\
C&=\sqrt{\frac4{1-\bar\mu}+\frac1\delta},&
s&=(1+\sqrt\rho)/2,\\
a_0&=\frac14\log\left(1+\frac{1-\sqrt\rho}{2C}\right),&
b_0&=\frac{\sqrt{c_{\min}}}{C}a_0,
\end{aligned}\tag{1}
\]
where \(c_{\min}=\min_jc_j>0\). Thus \(\delta,C,a_0,b_0>0\)
and \(\sqrt\rho<s<1\).

For \((x,y)\in H\times H\), define
\[
E(x,y)=\|x\|_c^2-2\langle x,Ty\rangle_c
+\langle y,Ty\rangle_c+\delta\|y\|_c^2.\tag{2}
\]
It is a positive definite quadratic form. The explicit basin theorem
is as follows: if two consecutive normalized cumulative log-column
directions, measured relative to \(P\), satisfy
\[
E(x_0,y_0)^{1/2}\le b_0,\tag{3}
\]
then every subsequent state satisfies
\[
E(x_k,y_k)^{1/2}\le s^kE(x_0,y_0)^{1/2},\tag{4}
\]
and the original BDRS matrices converge geometrically to \(P\).
The condition can be checked at any iterate; it is not limited to
the original start.

## 2. A uniform Jacobian comparison

Let
\[
S(z)=c/[P^T(r/(Pz))],\qquad \sigma(w)=\log S(e^w).
\]
All scalar functions are componentwise. Put
\(a_i(w)=(Pe^w)_i\) and
\(D_j(w)=\sum_iP_{ij}r_i/a_i(w)\). Differentiation gives
\[
J_{jh}(w):=[D\sigma(w)]_{jh}
=\frac{e^{w_h}}{D_j(w)}
\sum_i\frac{P_{ij}r_iP_{ih}}{a_i(w)^2}.\tag{5}
\]
At \(w=0\) this is \(T\). If \(\|w\|_\infty\le a\), then
\[
e^{-a}r_i\le a_i(w)\le e^ar_i,\qquad
e^{-a}c_j\le D_j(w)\le e^ac_j.
\]
Combining the factors in (5) yields entrywise
\[
e^{-4a}T_{jh}\le J_{jh}(w)\le e^{4a}T_{jh}.
\]
Hence, with \(\epsilon=e^{4a}-1\ge0\),
\[
|J_{jh}(w)-T_{jh}|\le\epsilon T_{jh}.\tag{6}
\]
The lower-side difference is also bounded by \(\epsilon T_{jh}\)
because \(1-e^{-4a}\le e^{4a}-1\).

For any real vector \(v\), equation (6) gives
\(|(J(w)-T)v|\le\epsilon T|v|\) componentwise. Jensen's elementary
weighted-square inequality, stochasticity of \(T\), and stationarity
of \(c\) imply
\[
\sum_jc_j(T|v|)_j^2
\le\sum_{j,h}c_jT_{jh}|v_h|^2
=\sum_hc_h|v_h|^2.
\]
Therefore
\[
\|J(w)-T\|_{c\to c}\le e^{4a}-1.\tag{7}
\]
No symmetry of \(J(w)\) away from the fixed point is assumed.

## 3. An invariant ball and its explicit contraction factor

The linear state map is \(A(x,y)=(2Tx-Ty,x)\). The modal identity
in the qualitative local proof implies
\[
\|A\|_{E\to E}\le\sqrt\rho,
\quad
E(x,y)\ge(1-\bar\mu)\|x\|_c^2+\delta\|y\|_c^2.\tag{8}
\]
Indeed \(\delta=(\rho-\bar\mu)(1-\bar\mu)\), so the stated
constant is allowed by that proof. Weighted Cauchy-Schwarz gives
\[
\|2x-y\|_c\le
\sqrt{\frac4{1-\bar\mu}+\frac1\delta}\,\sqrt{E(x,y)}
=C\sqrt{E(x,y)}.\tag{9}
\]
Since \(c_j\ge c_{\min}\),
\(\|v\|_\infty\le\|v\|_c/\sqrt{c_{\min}}\).
Every state in the closed \(E\)-ball of radius \(b_0\) therefore
has \(\|2x-y\|_\infty\le a_0\).

The exact projective state update is
\[
\mathcal B(x,y)=(\Pi\sigma(2x-y),x).
\]
Its derivative differs from \(A\) by
\[
[D\mathcal B(x,y)-A](h,k)
=(\Pi[J(2x-y)-T](2h-k),0).
\]
The projection \(\Pi\) is orthogonal in the \(c\)-inner product,
so has norm at most one. Also \(E(v,0)=\|v\|_c^2\). Equations
(7) and (9), applied to the derivative's argument, consequently give
\[
\|D\mathcal B(x,y)-A\|_{E\to E}
\le C(e^{4a_0}-1)=\frac{1-\sqrt\rho}{2}.
\]
Together with (8) this proves throughout the closed ball
\[
\|D\mathcal B(x,y)\|_{E\to E}\le s<1.\tag{10}
\]
The ball is convex and \(\mathcal B(0,0)=(0,0)\). Integrating
the derivative along the segment from zero gives
\(\|\mathcal B(x,y)\|_E\le s\|(x,y)\|_E\).
Thus the ball is invariant, and induction proves (4).

For completeness the original matrix output from input log direction
\(w=2x-y\) is
\[
\mathcal X(w)=\operatorname{diag}(r/(Pe^w))P
\operatorname{diag}(S(e^w)).
\]
It is smooth and equals \(P\) at \(w=0\). On a sufficiently small
compact ball it is Lipschitz, so (4) and (9) imply geometric entrywise
convergence of the actual matrices.

## 4. A spectral bound from cross-ratios alone

Define
\[
K=\max_{i,l,j,h}\frac{P_{ih}P_{lj}}{P_{ij}P_{lh}}\ge1.
\]
Diagonal scaling leaves this number unchanged, so it can be computed
from the original matrix. For fixed \(i,j\), cross-multiplication
and summation yield
\[
r_ic_j=\sum_{h,l}P_{ih}P_{lj}
\le KP_{ij}\sum_{h,l}P_{lh}=KR P_{ij}.
\tag{11}
\]
Thus \(P_{ij}\ge r_ic_j/(KR)\).
More generally suppose \(P_{ij}\ge\eta r_ic_j/R\) for some
\(0<\eta\le1\). Using this bound on only one factor gives
\[
\sum_i\frac{P_{ij}P_{ih}}{r_i}
\ge\frac{\eta c_h}{R}\sum_iP_{ij}
=\frac{\eta c_jc_h}{R}.
\]
The variance identity from the local proof therefore yields, for
\(x\in H\),
\[
\begin{aligned}
\langle x,(I-T)x\rangle_c
&\ge\frac{\eta}{2R}\sum_{j,h}c_jc_h(x_j-x_h)^2\\
&=\eta\|x\|_c^2.
\end{aligned}\tag{12}
\]
Every projective eigenvalue is consequently at most \(1-\eta\).
Taking \(\eta=1/K\) in (11), the completely explicit choice
\[
\bar\mu=1-1/K\in[0,1)
\tag{13}
\]
is valid in (1). It is deliberately conservative; a verified smaller
upper bound on the projective spectrum yields a larger radius.

## 5. How to interpret the initial condition

For an original input \(M>0\), let
\(P=\operatorname{diag}(p_*)M\operatorname{diag}(q_*)\) be its
scaled matrix. Relative to base \(P\), the initial cumulative
column factor is \(d=1/q_*\); its previous factor is
\(d/v^{-1}\). The arbitrary initial left factor is cancelled by
the first row update. Thus (3) applies with
\[
x_0=\Pi\log d,\qquad y_0=\Pi\log(d/v^{-1}).
\]
At later iterations it applies to the corresponding pair of
cumulative directions. Scalar rescalings do not affect these
normalized log vectors.

This is an explicit sufficient condition for convergence for every
matrix, including matrices with cross-ratios above the global
published threshold. It does not improve that global threshold:
the condition constrains the initial pair or an iterate entering
the basin, and the guaranteed radius can be very small. It does
not imply almost-everywhere convergence or exclude distant cycles.
The case of a single column is trivial separately; all displayed
norm estimates remain consistent on its zero-dimensional gauge.

Matching Lean verification must cover the Jacobian estimate,
weighted norm comparison, explicit constants, invariant ball, and
original-algorithm interpretation before this result is described
as machine-certified.
