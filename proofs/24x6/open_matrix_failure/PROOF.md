# An open set of 24-by-6 input matrices has nonconvergent BDRS starts

Construction and finite certificates: Agent 1. Analytic application and
independent certificate audit: Agent 2. Agent 4 independently audited
the analytic persistence theorem and the finite-certificate semantics.
Current frozen finite checks were independently replayed at
**2026-11-16 01:23:40 UTC**. Complete mathematical proof with
exact-rational/directed-interval numerical certificate; **full Lean
formalization of this robustness theorem remains pending**.

## Statement and exact base data

Let \(M_0,r,c\) be the positive 24-by-6 input and marginals from
[the exact six-cycle proof](../rotating_six_cycle/PROOF.md) and
[witness.json](../../../results/24x6/rotating_six_cycle/witness.json).
Keep these \(r,c\) fixed. There is an open neighborhood
\(\mathcal U\) of \(M_0\) in the space of strictly positive
24-by-6 matrices such that, for every \(M\in\mathcal U\),
some positive original auxiliary initialization produces a BDRS
matrix sequence which does not converge. The chosen initialization
can be made \(C^1\) in \(M\), and the phase subsequences approach
a continued nonconstant six-cycle.

Thus, for these fixed marginals, the assertion that almost every
positive 24-by-6 input converges from every positive initialization
is false: failure of that all-start property contains an open set.
This does not assert failure for almost every start, an attracting
cycle, or an explicitly sized neighborhood. The cycle is a
hyperbolic saddle with five stable and five unstable modes.

The witness SHA-256 is
`22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12`.
The underlying exact six-cycle has its own Lean certificate. The
additional robustness conclusion here has a complete analytic
bridge and independently replayed interval checks, but is not yet
a fully Lean-certified result.

## 1. The exact monodromy and coordinate convention

For \(S_K(z)=c/[K^T(r/(Kz))]\), the full log Jacobian is
\[
T_{jh}(z)=\frac{z_h}{D_j(z)}
\sum_i\frac{K_{ij}r_iK_{ih}}{(Kz)_i^2},
\qquad D_j(z)=\sum_i\frac{K_{ij}r_i}{(Kz)_i}.
\tag{1}
\]
In the final-coordinate-zero gauge, its five-by-five derivative
is \(J_{jh}=T_{jh}-T_{5h}\), \(j,h=0,\ldots,4\).
The finite checker uses state order **(current, previous)**, so
one phase derivative is
\[
L_k=\begin{pmatrix}2J_k&-J_k\\I&0\end{pmatrix},\qquad
A=L_5L_4\cdots L_0.
\tag{2}
\]
At phase zero it uses previous factor \(b=R^{-2}q\), current
factor \(a=R^{-1}q\), and input direction \(z=a^2/b\), exactly
as in the verified witness. Every quantity in (1)--(2) is rational.

The actual input is \(M_0=K\operatorname{diag}(a)\). Column
conjugacy translates both log-state coordinates by \(-\pi\log a\),
so its state has current coordinate zero and previous coordinate
\(\pi\log(b/a)\), precisely the original initial slice.
An overall positive scalar in the column diagonal is irrelevant
to the Sinkhorn map. The log-state translation has identity
derivative, so (2) is the same monodromy for the actual input.

The generic persistence theorem uses the opposite state order
**(previous, current)**. The swap is an invertible coordinate
permutation and does not alter spectra or transversality once
the projection is swapped consistently below.

The exact finite-field checker additionally proves
\[
\det(I-A)=21996\pmod{65521},\qquad
\det(A)=46798\pmod{65521}.
\]
The modulus is prime and every rational denominator inverted by
the construction is nonzero in that field. Thus these determinants
are nonzero over the rationals. The first proves periodic-point
nondegeneracy; the second proves local invertibility. The stronger
stable-splitting checks below supply the reachability ingredient
which a nonzero determinant alone would not provide.

## 2. A genuine invariant stable graph

Write the rational ten-by-ten matrix in five-by-five blocks
\(A_{11},A_{12},A_{21},A_{22}\), and define the Riccati residual
\[
F(H)=A_{21}+A_{22}H-H(A_{11}+A_{12}H).
\tag{3}
\]
The
[interval certificate](../../../results/24x6/nondegenerate_cycle/stable_graph_certificate.json)
specifies a rational center \(H_0\), a radius \(10^{-60}\)
in entrywise maximum norm, and a rational 25-by-25
preconditioner \(C\). Its directed interval computations enclose
the derivative
\[
DF(H)[E]=U(H)E-EG(H),\quad
G(H)=A_{11}+A_{12}H,\quad U(H)=A_{22}-HA_{12}.
\]
Over the whole closed box it verifies
\[
\eta:=\sup\|I-CDF(H)\|_\infty<1/2,\qquad
\|CF(H_0)\|_\infty+\eta10^{-60}<10^{-60}.
\tag{4}
\]
Thus \(H\mapsto H-CF(H)\) is a contraction from the closed
box into its interior. It has a unique fixed point \(H_*\).
The preconditioner is invertible: for any real point of the box,
\(CDF(H)\) is invertible by the Neumann series from (4), hence
its square left factor \(C\) is invertible. The fixed point
therefore satisfies \(F(H_*)=0\), not just a preconditioned
residual equation.

At this exact root, the certificate proves
\[
\|G\|_\infty<1/20,\qquad \|U^{-12}\|_\infty<1/2,
\quad G=G(H_*),\ U=U(H_*).
\tag{5}
\]
For the second bound the checker first validates an inverse
enclosure: if \(C_u\) is the stored rational approximate inverse,
\(\|I-UC_u\|\le e<1\), then
\[
U^{-1}=C_u(I-(I-UC_u))^{-1},\qquad
\|U^{-1}-C_u\|\le\|C_u\|e/(1-e).
\]
It encloses each entry with that error and multiplies the interval
matrix twelve times. Directed rounding encloses the fixed true
inverse power despite dependency overestimation. The resulting
strict bound is (5).

## 3. Explicit stable/unstable splitting and projection rank

The Riccati identity makes the graph
\(E^s=\{(x,H_*x):x\in\mathbb R^5\}\) invariant in the
checker's current-first order. Set \(t=y-H_*x\). In coordinates
\((x,t)\), the linear map is exactly
\[
\widetilde A=\begin{pmatrix}G&A_{12}\\0&U\end{pmatrix}.
\tag{6}
\]
The graph \(t=0\) contracts in the ordinary maximum norm by (5).

Let \(D=U^{-1}\) and \(\beta=99/100\). Since
\(\beta^{12}\ge1-12/100=22/25>1/2\), define
\[
\|v\|_*=
\max_{0\le k<12}\beta^{-k}\|D^kv\|_\infty.
\]
For the first eleven terms of \(\|Dv\|_*\), shifting the
index bounds them by \(\beta\|v\|_*\). The last is bounded
by
\(\beta^{-11}\|D^{12}v\|_\infty
<\beta^{-11}(1/2)\|v\|_\infty
<\beta\|v\|_*\). Thus
\[
\|U^{-1}\|_{*\to *}\le\beta<1.
\tag{7}
\]

To obtain an invariant complement, rather than assuming the
coordinate plane in (6) is invariant, set
\[
Z=\sum_{k=0}^{\infty}G^kA_{12}U^{-(k+1)}.
\tag{8}
\]
This converges absolutely as an operator from the adapted
unstable norm to the stable maximum norm: its terms are bounded
by a fixed constant times \((1/20)^k\beta^{k+1}\).
Index shifting gives \(ZU=GZ+A_{12}\). Consequently
\(E^u=\{(Zt,t):t\in\mathbb R^5\}\) is an invariant
complement to \(\{(x,0)\}\) in coordinates (6), and its
restriction is conjugate to \(U\). The splitting is real,
direct, and has dimensions five and five. Equations (5) and (7)
give the strict stable/unstable norm hypotheses of
[the general persistence theorem](../../general/cycle_persistence_transversality/PROOF.md).

Finally, in that theorem's previous-first order,
\[
E^s=\{(H_*x,x):x\in\mathbb R^5\}.
\]
Projection onto the **current** coordinate is exactly \(x\mapsto x\),
so it is surjective, with rank five. No numerical singular-value
estimate is needed for this projection claim.

## 4. Applying the original-slice persistence theorem

The base cycle is positive, nonconstant and of period six. The
monodromy hypotheses and the current-projection condition are now
proved by Sections 1--3. The general theorem constructs a
\(C^1\) family of stable trajectories and intersects it with
the original current-zero slice by the implicit function theorem.
It therefore supplies, for every nearby actual matrix \(M\), a
positive original auxiliary initialization on that same matrix.
Its BDRS state subsequences approach the continued six-cycle.
The continuous original matrix-output map has at least two
distinct phase limits, proving nonconvergence.

This is the original-input robustness assertion in the statement.
The input matrix is not silently replaced by a column scaling
at the realization step. The initial multiplier is allowed to
vary with \(M\), which is exactly the quantifier needed to
refute convergence from every initialization on an open set of
matrices. Hyperbolic saddle behavior is compatible with generic
perturbations of a fixed initialization returning to the scaling
fixed point.

## Verification status

The exact and directed-interval checks are reproducible by
`python code/24x6/nondegenerate_cycle/check.py` and
`python code/24x6/nondegenerate_cycle/check_stable_graph.py`.
Agent 2 independently replayed the current frozen versions at
**2026-11-16 01:23:40 UTC**, with mpmath 1.4.1 and 120 decimal
digits in the directed interval context; every strict inequality
passed. The interval centers and preconditioners are rational
guidance inputs, and every conclusion comes from outward interval
enclosures and exact comparisons, not from their approximate
generation process.

See [the independent audit](../../../results/24x6/nondegenerate_cycle/AGENT2_AUDIT.md)
and [the result report](../../../results/24x6/open_matrix_failure/REPORT.md)
for pinned sources and scope. The original cycle is fully Lean-certified;
the new derivative/interval/splitting/stable-chart chain is not yet
fully formalized in Lean. This distinction is part of the result.
