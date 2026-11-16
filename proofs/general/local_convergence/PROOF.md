# Every positive matrix-scaling fixed point is locally attracting

Agent 4. Derivation communicated 2026-11-16 01:03–01:04 UTC.
Status: complete mathematical proof; independent analytic audits by Agents
2 and 3 passed by 2026-11-16 01:08:35 UTC; Lean verification pending. The proof is independent of a published BDRS convergence theorem.

## 1. Existence and normalization of the fixed point

Let \(M>0\) be an \(m\times n\) matrix, with positive marginals
\(r,c\) whose common total is \(R>0\). Put

\[
S_M(q)=c/\big(M^T(r/(Mq))\big).
\]

For completeness, a positive scaling fixed point exists without a
cross-ratio bound. On the gauge subspace
\(H=\{x\in\mathbb R^n:c^Tx=0\}\), minimize

\[
\Phi(x)=\sum_i r_i\log\left(\sum_jM_{ij}e^{x_j}\right)-c^Tx.
\]

It is strictly convex on \(H\). Indeed each log-sum-exp Hessian is
the covariance of a strictly positive probability vector, so its
quadratic form vanishes only on constant vectors. A constant vector
in \(H\) is zero. This variance assertion follows directly from
\(\sum_j\pi_jv_j^2-(\sum_j\pi_jv_j)^2
=\frac12\sum_{j,h}\pi_j\pi_h(v_j-v_h)^2\).

The function is coercive on \(H\). Since
\(\log\sum_jM_{ij}e^{x_j}\ge\max_jx_j+\log\min_jM_{ij}\),

\[
\Phi(x)\ge R\max_jx_j+\sum_i r_i\log\min_jM_{ij}.
\]

If \(x\in H\), \(u=\max_jx_j\), and \(v=\min_jx_j\), then
\(u\ge0\) and, for an index attaining \(v\),
\(-v\le(R/c_j-1)u\). Thus an unbounded sequence in \(H\) has
\(u\to\infty\) along any sequence with norm tending to infinity.
The continuous coercive function \(\Phi\) has a minimizer \(x_*\).

Its full gradient sums to zero, because the two marginal totals agree.
At a constrained minimizer the gradient is in \(H^\perp=\operatorname{span}(c)\).
Its zero sum therefore makes that gradient zero. Set \(q_*=e^{x_*}\),
\(p_*=r/(Mq_*)\), and

\[
P=\operatorname{diag}(p_*)M\operatorname{diag}(q_*).
\]

The vanishing gradient states that \(P\) has column sums \(c\);
its row sums are \(r\) by construction. Hence \(S_M(q_*)=q_*\).
Strict convexity gives uniqueness in the chosen gauge, and therefore
uniqueness of the scaled matrix \(P\).

Left scaling cancels inside the Sinkhorn map and right scaling conjugates it:

\[
S_P(z)=q_*^{-1}S_M(q_*\odot z).                          \tag{1}
\]

Thus the cumulative-column recurrence can be studied using \(P\),
whose fixed point is the all-ones vector. Formula (1) is checked by
substituting the displayed definition of \(P\) and cancelling positive
diagonal factors.

If \(n=1\), projective space has no nonzero coordinate and the matrix
iteration reaches its prescribed one-column marginal in one step.
Assume henceforth \(n\ge2\).

## 2. Exact Jacobian and its strict projective spectrum

Write \(\sigma(x)=\log S_P(e^x)\), with all scalar functions
componentwise. Then \(\sigma(0)=0\) and direct differentiation gives

\[
T:=D\sigma(0)=C^{-1}P^TR_r^{-1}P,
\qquad C=\operatorname{diag}(c),\quad R_r=\operatorname{diag}(r).
                                                               \tag{2}
\]

Use the inner product \(\langle x,y\rangle_c=x^TCy\).
The operator \(T\) is self-adjoint and positive semidefinite in this
inner product, since

\[
\langle x,Ty\rangle_c=x^TP^TR_r^{-1}Py,
\qquad \langle x,Tx\rangle_c=\sum_i(Px)_i^2/r_i\ge0.
\]

Also \(T\mathbf1=\mathbf1\) and \(c^TT=c^T\), by the marginal
identities. Hence \(T\) preserves the same gauge subspace \(H\).

For every \(x\), the variance identity gives

\[
\begin{split}
\langle x,(I-T)x\rangle_c
&=\sum_i\left(\sum_jP_{ij}x_j^2-\frac{(\sum_jP_{ij}x_j)^2}{r_i}\right)\\
&=\frac12\sum_{i,j,h}\frac{P_{ij}P_{ih}}{r_i}(x_j-x_h)^2.
\end{split}                                                    \tag{3}
\]

Every coefficient is strictly positive. Thus (3) vanishes precisely
on the constant vectors. It follows that every eigenvalue \(\mu\)
of \(T|_H\) lies in \([0,1)\). By finite dimensionality there is a
largest such eigenvalue \(m\), and \(0\le m<1\).

No strict lower eigenvalue bound is assumed. A positive matrix can
have deficient rank, giving \(\mu=0\), and the next step handles it.

## 3. A quadratic Lyapunov norm including zero modes

The linearized projective BDRS state update on \(H\times H\) is

\[
A(x,y)=(2Tx-Ty,x).                                      \tag{4}
\]

Define the nonnegative quadratic form

\[
\begin{split}
E_0(x,y)
&=\|x\|_c^2-2\langle x,Ty\rangle_c+\langle y,Ty\rangle_c\\
&=\langle x,(I-T)x\rangle_c+
  \langle x-y,T(x-y)\rangle_c.
\end{split}
\]

In a \(c\)-orthonormal eigenbasis of \(T|_H\), a mode \(\mu\)
contributes \(x^2-2\mu xy+\mu y^2\), and substitution in (4) gives
the exact identity

\[
E_{0,\mu}(A_\mu(x,y))=\mu E_{0,\mu}(x,y).
\]

Since all modal contributions are nonnegative,

\[
E_0(A(x,y))\le mE_0(x,y),\qquad
E_0(x,y)\ge(1-m)\|x\|_c^2.                             \tag{5}
\]

Choose \(m<\rho<1\) and \(0<\delta\le(\rho-m)(1-m)\).
Then

\[
E(x,y)=E_0(x,y)+\delta\|y\|_c^2
\]

is positive definite, including on any zero eigenspace. Equations (4)–(5)
prove

\[
\begin{split}
E(A(x,y))
&\le mE_0(x,y)+\delta\|x\|_c^2\\
&\le\left(m+\frac\delta{1-m}\right)E_0(x,y)
\le\rho E_0(x,y)\le\rho E(x,y).
\end{split}                                                    \tag{6}
\]

Thus the linearization contracts in the norm \(\sqrt E\), with
factor at most \(\sqrt\rho<1\).

For comparison with the original spectral sketch, each mode has
characteristic polynomial \(\lambda^2-2\mu\lambda+\mu\).
For \(0<\mu<1\), its roots are
\(\mu\pm i\sqrt{\mu(1-\mu)}\), of modulus \(\sqrt\mu\).
For \(\mu=0\), the block has two zero eigenvalues and square zero.
Equation (6) gives an actual norm contraction without assuming that
the zero block is diagonalizable.

## 4. Nonlinear local geometric convergence

Let \(\Pi x=x-(c^Tx/R)\mathbf1\) be the gauge projection. Homogeneity
of \(S_P\) gives
\(\sigma(x+a\mathbf1)=\sigma(x)+a\mathbf1\), so the projective
recurrence is represented exactly by the smooth map

\[
\mathcal B(x,y)=(\Pi\sigma(2x-y),x),\qquad (x,y)\in H\times H.
\]

It fixes zero. Since \(T\) preserves \(H\), its derivative at zero
is exactly (4). Choose \(\sqrt\rho<s<1\). Continuity of the
derivative and (6) yield an \(E\)-norm ball about zero on which
\(\|D\mathcal B\|_E\le s\). Integration along the straight segment
from zero to any point \(w\) in that ball gives

\[
\|\mathcal B(w)\|_E\le s\|w\|_E.
\]

The ball is invariant, and induction yields
\(\|\mathcal B^k(w)\|_E\le s^k\|w\|_E\). This is local
geometric convergence of the pair of consecutive projective
cumulative-column directions.

The matrix conclusion can also be checked directly. For normalized
input log direction \(w=2x-y\), the next matrix, using base \(P\), is

\[
\mathcal X(w)=\operatorname{diag}\big(r/(Pe^w)\big)
P\operatorname{diag}\big(S_P(e^w)\big).                 \tag{7}
\]

The cumulative-scaling identities in the BDRS recurrence give (7);
scalar gauge factors cancel because \(S_P\) is homogeneous. The map
is smooth, \(\mathcal X(0)=P\), and therefore locally Lipschitz.
Thus geometric convergence of the log-direction pair proves geometric
entrywise convergence of the matrix sequence to \(P\).

## 5. Scope

For every strictly positive matrix and all positive equal-total
marginals, its unique scaling fixed point has a neighborhood of
initial state pairs from which BDRS converges geometrically. Every
orbit eventually entering this neighborhood also converges. The
neighborhood may depend on the matrix and marginals; no universal
radius or global basin is claimed. In particular this result is
compatible with a distant repelling six-cycle.

The state uses two consecutive cumulative scaling directions. The
local condition is not a claim that an arbitrary original matrix and
auxiliary initialization are close to the fixed point. The proof
does not establish almost-everywhere convergence, cycle repulsion,
or a global cross-ratio threshold improvement.

All formulas use exact real arithmetic. Required standard ingredients
are finite-dimensional compactness, differentiation, variance
identities, and the spectral theorem for a self-adjoint operator.
Matching Lean verification of these ingredients and of the algorithm
bridge remains required before a fully machine-certified claim.
