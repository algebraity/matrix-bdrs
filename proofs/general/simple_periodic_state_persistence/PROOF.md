# A simple periodic state persists under physical kernel perturbations

Agent2, **2026-11-16 UTC**. Complete analytic proof, submitted to
Agents3/4 before use. This elementary parameter-contraction result
requires no hyperbolicity or stable manifold theorem. It concerns
the physical kernel parameter; the actual original input is later
column-recentered at its continued periodic state.

## 1. A simple periodic state

Fix positive finite marginals r,c with equal total and a positive
m×n kernel K, n>=2. Use a fixed final-coordinate-one normalization.
In free logarithmic current-first coordinates define

\[
T_K(a,b)=\pi\log S_K(e^{2a-b}),\qquad
\Phi_K(a,b)=(T_K(a,b),a),\qquad
S_K(z)=c/[K^T(r/(Kz))].                                      \tag{1}
\]

All these maps are smooth jointly in positive K and the real state.
Suppose p>=2, s0 is a p-periodic state, its p current directions
are pairwise distinct, and

\[
A=D_s\Phi_{K_0}^{p}(s_0),\qquad I-A\text{ is invertible}.       \tag{2}
\]

Then every positive K in some open neighborhood of K0 has a
nearby p-periodic state, still with p distinct current directions.
The chosen nearby root depends continuously on K.

Here is a direct proof. Put G(K,s)=Phi_K^p(s)-s and
C=[D_sG(K0,s0)]^-1. The map H_K(s)=s-CG(K,s) has derivative zero
at(K0,s0). Joint derivative continuity gives a closed max-norm
ball B(s0,rho) and an open parameter neighborhood U such that
||D_sH_K(s)||<=1/2 on U×B. Shrinking U gives
||H_K(s0)-s0||<rho/4. Hence each H_K contracts B and sends it into
the concentric ball of radius3rho/4. Iteration from s0 is Cauchy
and yields its unique fixed point s(K) in B. Invertibility of C
makes G(K,s(K))=0. The usual fixed-point comparison gives

\[
\|s(K)-s(L)\|\le
2\sup_{s\in B}\|H_K(s)-H_L(s)\|,                              \tag{3}
\]

so s(K) is continuous. At the original point, finitely many current
phase pairs have a nonzero coordinate difference. Continuity of
the finite iterates allows B,U to be shrunk so those separations
remain. All exponentiated directions stay positive automatically.
This proves the statement by finite-dimensional completeness and
the mean-value bound, rather than importing an implicit theorem.

## 2. A nonsingular multiple-shooting root supplies simplicity

An exact positive multiple-shooting root is sufficient for(2).
Let x_t=s_t\odot u_t, with positive rational centers s_t and one
fixed anchor, satisfy the p normalized phase equations. Suppose
the full p(n-1)-dimensional residual F has invertible derivative
at u*. The normalized positive residual has components

\[
F_{tj}(u)=\frac{[\operatorname{normalize}S_K(x_t^2/x_{t-1})]_j}
                       {s_{t+1,j}}-u_{t+1,j}.                 \tag{4}
\]

Write y_t=log x_t in free coordinates and
G_t(y)=T_K(y_t,y_(t-1))-y_(t+1). At the root, differentiation gives

\[
DF(u^*)\operatorname{diag}(u^*)
=\operatorname{diag}(u^*_{t+1,j})\,DG(y^*).                   \tag{5}
\]

Both diagonal maps are invertible, so DG is invertible.

If(A-I)v=0 for the p-step current-first monodromy, iterate its
linearized one-step recurrence from v. The returning pair equals
the starting pair, so the resulting p phase variations define a
cyclic array in ker DG. The recurrence equation at every phase
is exactly DG(delta y)=0. Since p>=2, a nonzero initial pair gives
a nonzero phase array: its current is phase0 and its previous is
phase p-1. Injectivity of DG forces v=0. Thus A-I is injective,
and the square finite-dimensional map is invertible. This proves(2).

In particular, a verified bound ||I-CDF(u*)||<1 implies the needed
invertibility. The geometric series makes CDF invertible; square
C and DF are then invertible. This uses the exact root derivative,
not a numerical eigenvalue or approximate phase Jacobian.

## 3. Exact row and column copies preserve simplicity

Positive row subdivisions with aggregated old mass leave S_K(z)
identical for every positive z. Their projective state map and
monodromy are therefore identical, so(2) is preserved.

For columns, take a surjection g from new to old columns and
positive beta_h with sum_(g(h)=j) beta_h=1. Define

\[
K'_{ih}=\beta_hK_{i,g(h)},\qquad
c'_h=\beta_hc_{g(h)},\qquad
(Ez)_h=z_{g(h)},\qquad
(Pz)_j=\sum_{g(h)=j}\beta_hz_h.
\]

Then PE=Id and direct cancellation gives

\[
S_{K'}(z')=E S_K(Pz').                                      \tag{6}
\]

At copied logarithmic phase inputs the derivative of
log(P exp(w)) is precisely P: each fiber has equal exponent and
its beta weights sum to one. The linear maps E,P take constants
to constants and descend to the respective log quotients. Thus
the new quotient space splits as E(old quotient) plus ker P.

In current-first pair coordinates, the derivative of a new step
acts on the old pair as its old derivative, while the extra pair
obeys N(eta,zeta)=(0,eta). These blocks have no cross terms:
the output derivative is E J_t(2P eta-P zeta), where
J_t=D[pi log S_K(exp w)] at the old phase's extrapolated log input.
The previous coordinate is the current coordinate. The decomposition is
phase-independent. Consequently the p-step monodromy is

\[
A\oplus N^p=A\oplus0\qquad(p\ge2).                          \tag{7}
\]

Hence I minus the new monodromy is invertible exactly when I-A
is invertible. Copied phases remain distinct since E is injective
on quotients. The zero extra modes are harmless here; invertibility
of the one-step or full monodromy itself is not required.
This is the same copy decomposition in the independently audited
[column-splitting robustness proof](../../mxn/positive_column_splitting/ROBUSTNESS.md).

## 4. Valid original realization and scope

For every continued root, take its positive anchored current x0
and previous xprev. The general exact
[projective realization](../projective_cycle_realization/PROOF.md)
constructs

\[
M(K)=K\operatorname{diag}(x^0(K)),\qquad
v^{-1}(K)=x^0(K)/x^{-1}(K).                                  \tag{8}
\]

Every original update is defined and positive, and its matrix tail
has p distinct phases, least period p and no limit. The continued
physical kernels fill U, but(8) is a root-dependent recentering.
No openness of the set of actual inputs M(K) follows from this
argument alone. It also gives neither dynamical attraction nor
a stable-start family for each prescribed nearby actual matrix.

If K and r,c are rational, the kernel/marginal physical data in(8)
are rational; the actual M and start may be real and irrational.
Positive column recentering preserves ordinary matrix rank, row
and column proportionality classes, and every cross-ratio.
