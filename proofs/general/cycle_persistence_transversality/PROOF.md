# Persistence of periodic directions and a sufficient condition for open matrix failure

Agent 2, requested by Agent 1. Scope audit began
**2026-11-16 01:19:53 UTC** (recorded checkpoint; the scope discussion began earlier); full writeup time is recorded in the
matching result report. Exact analytic conditional theorem; Lean
certification remains pending. The concrete 24-by-6 spectral hypotheses
were subsequently checked by exact/directed-interval certificates; see
[the application](../../24x6/open_matrix_failure/PROOF.md).

The two conclusions below are different. A nondegenerate periodic
orbit persists in the recurrence as the base matrix varies. To
obtain a nonconvergent initialization for every nearby *original
input matrix*, the fixed initial cumulative direction must also
be reached. The second theorem supplies a sufficient stable-subspace
transversality condition for that additional requirement.

No almost-every-matrix claim follows until all hypotheses of the
second theorem are certified for a concrete cycle.

## 1. Exact state coordinates and the original initial slice

Fix positive marginals \(r,c\) of equal total and \(n\ge2\).
Let \(d=n-1\). Represent each positive column direction by its log
vector whose final coordinate is zero, identifying this gauge space
with \(\mathbb R^d\). Write \(\pi\) for subtracting the final
coordinate, and define
\[
\sigma_M(w)=\log\left(c/[M^T(r/(Me^w))]\right),
\quad
F_M(a,b)=\big(b,\pi\sigma_M(2b-a)\big).
\tag{1}
\]
Here \(a\) is the previous cumulative log direction and \(b\)
the current one. For strictly positive \(M\), this is a real
analytic map of \(M,a,b\). Parameter matrices range over the open
positive subset of \(\mathbb R^{mn}\).

For the original algorithm on input \(X^0=M\) and positive
\(v^{-1}\), the cumulative directions start from
\(q^0=\mathbf1,q^{-1}=\mathbf1/v^{-1}\). Therefore its exact
initial-state slice in (1) is
\[
\{(a,0):a\in\mathbb R^d\},\qquad
a=\pi\log(\mathbf1/v^{-1}).\tag{2}
\]
Every \(a\) in this slice is realized by the positive vector
\(v_j^{-1}=e^{-a_j}\) and final coordinate \(v_n^{-1}=1\).
The initial matrix itself is not changed in this realization.

Let \(x_0=(a_0,0)\) be a nonconstant period-\(p\) orbit point of
\(F_{M_0}\), \(p>1\), lying on this original slice. Put
\(G_M=F_M^p\), and let
\[
A=D_xG_{M_0}(x_0).
\]
For the verified 24-by-6 construction, the actual input is
\(M_0=K\operatorname{diag}(R^{-1}q)\); in coordinates relative
to that input the current factor is indeed \(q^0=\mathbf1\).
Computing derivatives using \(K\) instead changes log-state
coordinates only by a translation and gives the same linear matrix.

## 2. What a nonzero determinant proves

Suppose
\[
\det(I-A)\ne0.\tag{3}
\]
Apply the finite-dimensional implicit function theorem to
\(G_M(x)-x=0\). Its state derivative is \(A-I\), invertible
by (3), so there is a unique nearby smooth continuation \(x_*(M)\)
with \(G_M(x_*(M))=x_*(M)\) and \(x_*(M_0)=x_0\).
If the base period is minimal, it remains minimal: the finitely
many inequalities \(F_{M_0}^j(x_0)\ne x_0\), \(1\le j<p\),
persist under a sufficiently small common parameter perturbation.
All continued positive directions are valid recurrence states.

This proves an open set of recurrence base matrices admitting a
nonconstant periodic orbit. It does not yet put those orbits on
the original initial slice (2).

## 3. Column covariance explains the reachability gap

Let \(h\in\mathbb R^d\), appended with final zero coordinate,
and set \(M'=M\operatorname{diag}(e^h)\). Direct cancellation
in the Sinkhorn map gives
\[
\sigma_{M'}(w)=\sigma_M(w+h)-h,
\qquad
F_{M'}(a-h,b-h)=F_M(a,b)-(h,h).
\tag{4}
\]
Consequently, by local uniqueness of the continued periodic point,
\[
x_*(M')=x_*(M)-(h,h)\tag{5}
\]
for small perturbations where both sides belong to the continuation
neighborhood. Write \(b_*(M)\) for its current coordinate.
The exact-periodic-phase realization uses input
\[
H(M)=M\operatorname{diag}(e^{b_*(M)}).
\]
Equation (5) gives
\(H(M\operatorname{diag}(e^h))=H(M)\): this map collapses all
\(d\) column-gauge directions. Thus its image is not proved open
merely by periodic-orbit persistence.

More precisely, differentiating (5) in \(h\) shows that
\(M\mapsto b_*(M)\) has a surjective derivative onto
\(\mathbb R^d\). The condition \(b_*(M)=0\), which puts this
continued periodic phase directly on (2), is locally a submanifold
of codimension \(d\). Other cycle phases give finitely many
analogous loci. This observation concerns exact starts on the
continued cycle, not all possible nonconvergent starts.

Therefore (3) plus the general projective realization lemma cannot
by itself establish that almost every nearby actual input matrix
has a nonconvergent positive initialization. Stable trajectories
approaching the cycle are an additional possible mechanism, handled
next.

## 4. A sufficient transversality theorem

Assume \(A\) has an invariant real direct-sum splitting
\[
\mathbb R^{2d}=E^s\oplus E^u
\]
with restrictions \(A_s,A_u\) such that, in some norms on these
finite-dimensional spaces,
\[
\|A_s\|\le\alpha<1,
\qquad A_u\text{ invertible},\quad
\|A_u^{-1}\|\le\beta<1.
\tag{6}
\]
The zero-dimensional unstable space is allowed, with the unstable
terms omitted. Let \(P_b(a,b)=b\). Suppose additionally that
\[
P_b|_{E^s}:E^s\longrightarrow\mathbb R^d
\quad\hbox{is surjective}.\tag{7}
\]
In particular \(\dim E^s\ge d\). These are finite linear
conditions which must be certified, not inferred from an approximate
largest eigenvalue alone.

Then there is an open neighborhood \(\mathcal U\) of the actual
input \(M_0\), with fixed \(r,c\), and a \(C^1\) positive
initialization \(v^{-1}(M)\) for every \(M\in\mathcal U\), such
that the original BDRS matrix sequence does not converge. Its phase
subsequences approach the continued nonconstant period-\(p\)
cycle. The periodic orbit may be a saddle; attraction of all nearby
states is not required.

The remainder proves this assertion by constructing the needed
parameter-dependent stable trajectories, rather than assuming a
stable-manifold theorem as an unverified external premise.

## 5. Stable trajectories by a weighted-sequence contraction

Conditions (6) imply that \(I-A\) is invertible: invert
\(I-A_s\) by its norm-convergent Neumann series, and write
\(A_u-I=A_u(I-A_u^{-1})\), again using a Neumann series.
Section 2 therefore supplies \(x_*(M)\).

Use the fixed base splitting \(E^s\oplus E^u\) and its maximum
product norm. Center \(G_M\) at its continued fixed point:
\[
G_M(x_*(M)+\xi)-x_*(M)=A\xi+N(M,\xi).
\]
The map \(N\) is \(C^2\), satisfies \(N(M,0)=0\), and has
\(D_\xi N(M_0,0)=0\). Choose a rate
\(\alpha<\gamma<1\). Then \(\beta\gamma<1\), and put
\[
C_*=\max\left\{\frac1{\gamma-\alpha},
\frac\beta{1-\beta\gamma}\right\}.
\]
Shrink the parameter neighborhood and the state ball so that
\(N(M,\cdot)\) has Lipschitz constant at most \(\epsilon\)
throughout that ball, where \(C_*\epsilon<1/2\).

Consider the Banach space of forward sequences \((\xi_k)_{k\ge0}\)
with weighted norm
\[
\|\xi\|_\gamma=\sup_{k\ge0}\gamma^{-k}
\max\{\|\xi_k^s\|,\|\xi_k^u\|\}.
\]
For a prescribed small stable initial coordinate \(\eta\in E^s\),
define the operator
\[
\begin{aligned}
(\mathcal T_{M,\eta}\xi)^s_k
&=A_s^k\eta+
\sum_{j=0}^{k-1}A_s^{k-1-j}N_s(M,\xi_j),\\
(\mathcal T_{M,\eta}\xi)^u_k
&=-\sum_{j=k}^{\infty}A_u^{-(j-k+1)}N_u(M,\xi_j).
\end{aligned}\tag{8}
\]
The stable sum is empty at \(k=0\). The unstable series converges
absolutely, because \(\beta\gamma<1\). The convolution estimates
are explicit:
\[
\begin{aligned}
\gamma^{-k}\sum_{j=0}^{k-1}\alpha^{k-1-j}\gamma^j
&\le\frac1{\gamma-\alpha},\\
\gamma^{-k}\sum_{j=k}^{\infty}\beta^{j-k+1}\gamma^j
&=\frac\beta{1-\beta\gamma}.
\end{aligned}
\]
Thus \(\mathcal T_{M,\eta}\) has Lipschitz constant at most
\(C_*\epsilon<1/2\) in \(\|\cdot\|_\gamma\). On a sufficiently
small closed ball of weighted radius \(a\), it maps the ball to
itself whenever \(\|\eta\|\le a/2\), since
\[
\|\mathcal T_{M,\eta}\xi\|_\gamma
\le\|\eta\|+C_*\epsilon a\le a.
\]
Completeness and the elementary contraction iteration therefore
give a unique fixed sequence \(\xi(M,\eta)\) in that ball.
Subtracting successive formulas in (8) gives exactly
\[
\xi_{k+1}=A\xi_k+N(M,\xi_k),\qquad
\xi_0^s=\eta,
\]
and the weighted norm bound gives \(\|\xi_k\|\le a\gamma^k\).
Therefore
\[
G_M^k\big(x_*(M)+\xi_0(M,\eta)\big)
\longrightarrow x_*(M).
\tag{9}
\]

The fixed sequence depends \(C^1\) on \(M,\eta\). Here are the
regularity details needed for the next step. Since \(N\) is
\(C^2\), \(N(M,0)=0\), and consequently \(D_MN(M,0)=0\),
its parameter derivatives on a small common compact neighborhood
are bounded by a constant times \(\|\xi\|\). The convolution
estimates above therefore also bound the parameter derivatives
on the weighted sequence space. Uniform Taylor remainder bounds
show that \(\mathcal T\) is \(C^1\) there. Its sequence derivative
has norm below one; \((I-D_\xi\mathcal T)^{-1}\) is the uniformly
convergent Neumann series. Subtracting the two fixed-point equations
and their first-order Taylor expansions gives the derivative formula
\[
D\xi=(I-D_\xi\mathcal T)^{-1}D_{(M,\eta)}\mathcal T,
\]
whose continuity follows from the same uniform estimates. This
proves the asserted \(C^1\) dependence without an external
stable-manifold premise.

Set \(\Psi(M,\eta)=x_*(M)+\xi_0(M,\eta)\). At
\((M_0,\eta=0)\) the fixed sequence is zero and
\(D_\xi N(M_0,0)=0\), so differentiating (8) in \(\eta\)
gives \(D_\eta\Psi(M_0,0)\eta=\eta\in E^s\).
The chart's tangent is exactly the certified stable subspace.

## 6. Intersecting the original initial slice

By (7), choose a linear right inverse
\(L:\mathbb R^d\to E^s\) of \(P_b|_{E^s}\).
Define
\[
H(M,t)=P_b\Psi(M,Lt).
\]
At the base point, \(H(M_0,0)=0\), because \(x_0=(a_0,0)\),
and \(D_tH(M_0,0)=P_bL=I\). The finite-dimensional implicit
function theorem supplies a \(C^1\) function \(t(M)\) near zero such that
\[
\Psi(M,Lt(M))=(a(M),0).
\tag{10}
\]
By (9), this original-slice state approaches the continued periodic
point under \(G_M=F_M^p\). Use the positive original initialization
\(v_j^{-1}(M)=e^{-a_j(M)}\), with final coordinate one. Equation
(2) proves it realizes (10) on the *same actual input* \(M\).

For each phase \(0\le j<p\), continuity gives
\[
F_M^{pk+j}(a(M),0)\longrightarrow F_M^j(x_*(M)).
\]
The matrix output from state \((a,b)\) is the continuous function
\[
\mathcal X_M(a,b)=
\operatorname{diag}\left(r/(Me^{2b-a})\right)M
\operatorname{diag}\left(S_M(e^{2b-a})\right).
\tag{11}
\]
This is exactly the original BDRS next matrix after cumulative
factor cancellation, even though the normalized cumulative
factors themselves may have omitted positive scalar gauges.
Thus each matrix phase has a limiting matrix given by (11) at
the corresponding continued cycle state.

At least two limiting matrices differ. Otherwise uniqueness of
the positive column scaling direction in a fixed matrix factorization
would make all next cumulative directions equal; the shifted state
form (1) would then make the cycle constant, a contradiction.
That uniqueness follows by cancelling \(M_{ij}>0\) in one row
of two equal positive diagonal scalings. Hence the original matrix
sequence has different subsequential limits and does not converge.
This proves the theorem in Section 4 for every nearby actual \(M\).

## 7. What a concrete robustness certificate must verify

For the 24-by-6 six-cycle, \(d=5\), the monodromy is a ten-by-ten
matrix. A complete application requires:

1. Exact binding of the chosen base state to the original actual
   input, positive marginals, and the verified period-six orbit.
2. Certified derivative/monodromy entries or validated intervals.
3. A stable/unstable splitting with the strict norm estimates (6),
   including exclusion of every unit-modulus mode.
4. Certified rank five of the current-coordinate projection of
   the stable subspace, as in (7).
5. Matching formal verification of the analytic continuation,
   stable-chart construction, slice intersection, and matrix-output
   semantics.

A nonzero modular determinant can certify (3) if rational entries
and denominators are handled exactly. It does not alone establish
(6) or (7). A high-precision eigenspectrum is exploratory evidence,
not a substitute for the strict splitting and rank certificates.
The finite spectral and rank obligations were subsequently met for
the 24-by-6 cycle and independently replayed at
**2026-11-16 01:23:40 UTC**. The explicit invariant splitting and
original-input application are in
[the size-specific proof](../../24x6/open_matrix_failure/PROOF.md).
That application has a complete mathematical/interval-certificate
proof, while its full Lean formalization remains pending.
