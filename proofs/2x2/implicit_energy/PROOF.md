# Global convergence of the scalar BDRS recurrence

Author: Agent 2. Initial proof recorded by 2026-11-16 00:19:03 UTC;
the rational alternative slope bound was added 2026-11-16 00:24:25 UTC.
Earlier idea times were not recorded; see the retrospective entries in
[the Agent 2 provenance ledger](../../../results/general/provenance/AGENT2.md).
Status: complete mathematical proof, awaiting Lean verification.
This document uses exact real arithmetic and no numerical experiment or outside theorem
specific to BDRS.

## 1. General scalar theorem

Let \(J=(\ell,u)\) be a nonempty bounded open interval. Suppose
\(\sigma:\mathbb R\to J\) is a continuously differentiable bijection and, for a
fixed real constant \(\kappa\),

\[
0<\sigma'(z)\le\kappa<1\qquad(z\in\mathbb R).
\]

For arbitrary real \(t_0,t_1\), define

\[
t_{n+1}=\sigma(2t_n-t_{n-1})\qquad(n\ge1).
\]

Then there is a unique real fixed point \(s=\sigma(s)\), and \(t_n\to s\).
The statement holds for every initial pair, without a reachability condition.

### Fixed point and inverse residual

The boundedness of \(\sigma\) implies that \(\sigma(z)-z\) has opposite signs
for sufficiently negative and sufficiently positive \(z\). It is continuous and
strictly decreasing, since its derivative is at most \(\kappa-1<0\).
The intermediate value theorem therefore gives exactly one zero \(s\).
Necessarily \(s\in J\).

Define, only on \(J\),

\[
g(x)=\sigma^{-1}(x)-x,\qquad \mu=\kappa^{-1}-1>0,
\qquad V(x)=\int_s^x g(w)\,dw.
\]

The inverse function theorem applies because \(\sigma'>0\), and gives

\[
g'(x)=\frac{1}{\sigma'(\sigma^{-1}(x))}-1\ge\mu.
\]

In particular \(g(s)=0\), \(g\) is strictly increasing, and \(V\) is
\(\mu\)-strongly convex. Every integral here has endpoints strictly inside
\(J\), so its integrand is continuous on the closed interval of integration;
no endpoint extension or improper integral is being asserted.

For any \(x,y\in J\), integration of the derivative bound gives

\[
V(x)\ge V(y)+g(y)(x-y)+\frac\mu2(x-y)^2.                 \tag{1}
\]

For completeness, if \(x\ge y\), then
\(g(w)\ge g(y)+\mu(w-y)\) for \(w\in[y,x]\); integrate. If
\(x<y\), then \(g(w)\le g(y)+\mu(w-y)\) for \(w\in[x,y]\);
reverse the integral to obtain the same formula.

Putting \(y=s\) in (1) proves

\[
V(x)\ge\frac\mu2(x-s)^2\ge0.                            \tag{2}
\]

Putting \(x=s\), \(y=x\) in (1), and completing the square, proves

\[
V(x)\le g(x)(x-s)-\frac\mu2(x-s)^2
      \le\frac{g(x)^2}{2\mu}.                            \tag{3}
\]

### Exact energy inequality

Every \(t_n\) with \(n\ge2\) lies in \(J\). For \(n\ge3\), let

\[
v_n=t_n-t_{n-1},\qquad H_n=V(t_n)+\frac12v_n^2.
\]

The recurrence can be inverted at its new point:

\[
g(t_{n+1})=2t_n-t_{n-1}-t_{n+1}=v_n-v_{n+1}.             \tag{4}
\]

Using (1) with \(x=t_n\), \(y=t_{n+1}\) yields

\[
V(t_{n+1})-V(t_n)
\le g(t_{n+1})v_{n+1}-\frac\mu2v_{n+1}^2.
\]

The elementary identity

\[
\frac12(v_{n+1}^2-v_n^2)
=-g(t_{n+1})v_{n+1}-\frac12g(t_{n+1})^2
\]

follows directly from (4). Adding gives the one-step dissipation estimate

\[
H_n-H_{n+1}\ge\frac12g(t_{n+1})^2+\frac\mu2v_{n+1}^2.
                                                               \tag{5}
\]

By (3), the right hand side is at least \(\mu H_{n+1}\). Consequently

\[
0\le H_{n+1}\le\frac{1}{1+\mu}H_n=\kappa H_n.
                                                               \tag{6}
\]

Induction and (2) now give, for every integer \(j\ge0\),

\[
H_{3+j}\le\kappa^j H_3,
\qquad |t_{3+j}-s|^2\le\frac{2H_3}{\mu}\kappa^j.         \tag{7}
\]

Since \(0<\kappa<1\), the right hand side tends to zero. This proves
convergence. The proof explicitly handles iterates near the finite endpoints:
the potential and energy are evaluated only at points in \(J\), and (7)
holds without a pre-existing closed trapping interval.

## 2. Exact application to every positive 2 by 2 matrix

Let

\[
M=\begin{pmatrix}1&1\\1&E\end{pmatrix},\quad E>0,
\quad r=(a,1-a),\quad c=(b,1-b),\quad 0<a,b<1.
\]

Set

\[
A=a+(1-a)E>0,\quad B=1-a+aE>0,\quad \beta=\frac b{1-b}>0,
\quad C=AB-E=a(1-a)(E-1)^2.
\]

For \(q=(q_1,q_2)>0\), set \(z=q_1/q_2\). The row denominators
of \(M q\) are \(q_2(z+1)\) and \(q_2(z+E)\). Hence direct
addition in the two components of \(M^T(r/(M q))\) gives

\[
\frac{S(q)_1}{S(q)_2}
=\frac b{1-b}
\frac{a/(z+1)+E(1-a)/(z+E)}{a/(z+1)+(1-a)/(z+E)}
=\beta\frac{A z+E}{z+B}.                                \tag{8}
\]

For \(t=\log(q_1/q_2)\), define

\[
\sigma(t)=\log\beta+\log(Ae^t+E)-\log(e^t+B).
\]

Then the projective BDRS recurrence is exactly

\[
t_{n+1}=\sigma(2t_n-t_{n-1}).                             \tag{9}
\]

### Nondegenerate case \(E\ne1\)

Here \(C>0\). Differentiation gives, writing \(X=e^t>0\),

\[
\sigma'(t)=\frac{CX}{(X+B)(AX+E)}>0.                      \tag{10}
\]

Since

\[
\frac{(X+B)(AX+E)}X=AX+E+AB+\frac{BE}X
\ge AB+E+2\sqrt{ABE}=(\sqrt{AB}+\sqrt E)^2,
\]

the bound

\[
0<\sigma'(t)\le
\kappa:=\frac{\sqrt{AB}-\sqrt E}{\sqrt{AB}+\sqrt E}<1       \tag{11}
\]

holds for every \(t\); the value is attained when
\(X=\sqrt{BE/A}\). Positivity of \(\kappa\) follows from \(AB>E\).
The elementary inequality used above is
\((\sqrt{AX}-\sqrt{BE/X})^2\ge0\).

A simpler sufficient bound, avoiding square roots, is also available:

\[
0<\sigma'(t)\le\widetilde\kappa:=\frac{AB-E}{AB+E}<1.
                                                               \tag{11a}
\]

Indeed \((X+B)(AX+E)=AX^2+(AB+E)X+BE\ge(AB+E)X\), and
all quantities are positive. The scalar theorem may use either constant.
For the simpler choice, the strong-convexity constant is exactly
\(\widetilde\mu=2E/(AB-E)>0\). Thus a formalization of (11a), without
the sharper maximization in (11), suffices for the claimed universal
convergence result and its geometric energy estimate with
\(\widetilde\kappa\).

The increasing fractional-linear map in (8) has endpoint limits
\(\beta E/B\) as \(z\downarrow0\) and \(\beta A\) as
\(z\uparrow\infty\). Thus \(\sigma\) maps \(\mathbb R\)
bijectively onto

\[
J=\left(\log\frac{\beta E}{B},\;\log(\beta A)\right).
\]

One may avoid any abstract surjectivity claim by the explicit inverse: for
\(x\in J\),

\[
\sigma^{-1}(x)
=\log\frac{B e^x-\beta E}{\beta A-e^x}.                  \tag{12}
\]

Both numerator and denominator in (12) are positive, and direct substitution
proves the two inverse identities. All the hypotheses of the general scalar
theorem therefore hold. Consequently every positive projective orbit
converges, for every \(E>0\), \(E\ne1\), and all positive marginals.
The energy error bound (7) is global; \(\kappa\) may be arbitrarily close to
one, but is strictly smaller for each fixed positive matrix.

### Degenerate case \(E=1\)

Then \(A=B=1\) and (8) is the constant \(\beta\). Thus
\(t_n=\log\beta\) for every \(n\ge2\), so convergence holds
without taking an inverse or dividing by \(\kappa=0\).

### Original matrix iteration

Every positive matrix
\(N=\left(\begin{smallmatrix}n_{11}&n_{12}\\n_{21}&n_{22}\end{smallmatrix}\right)\)
has a factorization \(N=D_L M D_R\) with positive diagonal factors and
\(E=n_{11}n_{22}/(n_{12}n_{21})>0\). For example, take
\(D_L=\operatorname{diag}(n_{11},n_{21})\) and
\(D_R=\operatorname{diag}(1,n_{12}/n_{11})\).

Positive left diagonal factors cancel in the first row update, while right
diagonal factors are incorporated in the initial cumulative column scaling.
The recurrence therefore starts with an arbitrary positive pair and has the
same normalized \(M\) thereafter. The general reduction R1 in
[the projective reduction proof](../../general/projective_reduction/PROOF.md)
then turns projective convergence into entrywise convergence of the BDRS
matrix to its unique scaling with the prescribed row and column sums.

If the positive marginals have a common total mass \(m\ne1\), replace both
by their quotients by \(m\). Their common scalar cancels out in the
Sinkhorn map \(S\), and the produced matrices are multiplied by \(m\).
Thus the conclusion holds for arbitrary equal positive marginal totals.

## 3. Scope of the conclusion

This settles the full first target: every positive 2 by 2 input matrix, every
positive pair of equal-total marginals, and every positive initialization
converges. It also excludes nonconstant periodic projective orbits of every
period in that case. It does not by itself prove convergence for general
matrix sizes: in more than one projective dimension,
\(S_{\log}^{-1}-\mathrm{id}\) has not here been shown to be a gradient of
a convex potential in a fixed Euclidean metric.

The result must be recorded as mathematically proved but not yet certified
until the inverse, potential, dissipation inequality, and projective reduction
have all received matching Lean verification.
