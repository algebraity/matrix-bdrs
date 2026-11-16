# An explicit full-rank balanced 3-by-3 convergence family at cross-ratio 25

Quantitative route and initial constants: Agent 1. Analytic audit,
safer final constants and full writeup: Agent 2. Recorded
**2026-11-16 01:47:56 UTC**. Status: complete analytic proof; full Lean
formalization pending. Every estimate below is exact; no numerical
experiment, floating-point result or solver verdict is used.

## Statement

For every real
\[
0<\epsilon\le10^{-10000},\qquad
M_\epsilon=\begin{pmatrix}1&1+\epsilon&1\\1&1&5\\5&5&1\end{pmatrix},
\qquad r=c=(1,1,1)/3,
\tag{1}
\]
BDRS converges from every positive original initialization to the
prescribed positive scaling. In fact every positive cumulative
direction initial pair converges. These matrices have determinant
\(24\epsilon>0\), and their largest cross-ratio is exactly 25.
Thus this is an explicit full-rank balanced-marginal three-column
class outside \(K<7+4\sqrt3\).

The exponent 10000 is a conservative proof constant. This proof
does not claim that it estimates the largest allowable perturbation.
It quantifies one instance of
[the qualitative balanced-neighborhood theorem](../balanced_near_two_columns/PROOF.md).

## 1. Normalized state and uniform perturbation estimates

Work in the final-coordinate-zero log gauge. Write
\[
G_M(x)=\pi\log S_M(e^x),\qquad
F_M(a,b)=(b,G_M(2b-a)),
\]
with previous/current state order and pair norm
\(\|(a,b)\|_\infty=\max\{\|a\|_\infty,\|b\|_\infty\}\).
The full log-Sinkhorn Jacobian has nonnegative entries and row
sums one, by its posterior-times-row-probability factorization.
Therefore the full log map is 1-Lipschitz in the maximum norm,
and normalization by its final coordinate gives
\[
\|G_M(x)-G_M(y)\|_\infty\le2\|x-y\|_\infty,
\quad
\|F_M(u)-F_M(v)\|_\infty\le6\|u-v\|_\infty.
\tag{2}
\]
These estimates hold on all finite log states, independently of
the initial pair and of the positive matrix.

Let \(M_0\) denote (1) with \(\epsilon=0\). For any
\(0\le e\le1/2\), if a matrix perturbation changes each entry
by a relative factor in \([1-e,1+e]\), then for every \(z>0\)
the row denominators change by such a factor, and the column
denominators change by a factor in
\([(1-e)/(1+e),(1+e)/(1-e)]\). Hence every component of the
two full log maps differs by at most
\[
\log\frac{1+e}{1-e}\le4e.
\]
For instance, integrate its derivative \(2/(1-e^2)\le8/3<4\)
on \([0,1/2]\). After normalization,
\[
\sup_x\|G_{M_\epsilon}(x)-G_{M_0}(x)\|_\infty\le8\epsilon.
\tag{3}
\]
The relative perturbation hypothesis is satisfied by (1).

Run the two state maps from the same arbitrary initial pair.
Induction using (2)--(3) gives, for every integer \(N\ge0\),
\[
\|F_{M_\epsilon}^N(u)-F_{M_0}^N(u)\|_\infty
\le8\epsilon\sum_{j=0}^{N-1}6^j
<\frac85\epsilon6^N
\quad(N>0).
\tag{4}
\]
This bound is uniform even over unbounded initial log states.

## 2. Uniform convergence time for the two-column base

The first two columns of \(M_0\) are equal. From the first
Sinkhorn image onward, their cumulative factors are equal, since
their prescribed column masses are equal. Group them and write
\[
t_k=\log\frac{q_1^k+q_2^k}{q_3^k}
=\log\frac{2q_1^k}{q_3^k}\qquad(k\ge1).
\]
The reduced two-column matrix has rows \((1,1),(1,5),(5,1)\),
row masses \((1,1,1)/3\), column masses \((2/3,1/3)\), and
row ratios \((1,5,1/5)\). The scalar log map \(\sigma\) has
\(0<\sigma'\le\kappa=24/25\) by the audited two-column
bound, with \(\mu=\kappa^{-1}-1=1/24\). Every image lies in
\[
I=[\log(2/5),\log10],\qquad
\operatorname{diam}(I)=D=2\log5.
\tag{5}
\]
The grouped recurrence is exact from \(k\ge2\):
\(t_{k+1}=\sigma(2t_k-t_{k-1})\). This finite-prefix index
accounts for arbitrary original initial pairs; no grouping is
assumed at time zero.

Use the inverse residual \(g=\sigma^{-1}-\mathrm{id}\), its
strongly convex potential \(V\) with minimum zero at the fixed
point \(t_*\), and energy
\(H_k=V(t_k)+(t_k-t_{k-1})^2/2\), as proved in
[the two-column theorem](../../mx2/implicit_energy_extension/PROOF.md).
At time three, (5) and the exact recurrence give
\[
|g(t_3)|=|2t_2-t_1-t_3|\le2D=4\log5,
\qquad |t_3-t_2|\le D=2\log5.
\]
The potential inequality \(V(x)\le g(x)^2/(2\mu)\) yields
\[
H_3\le194(\log5)^2<776,
\tag{6}
\]
where \(\log5<2\), for example because the first four positive
terms in the exponential series give \(e^2>5\). The exact
energy contraction therefore proves, for every \(j\ge0\),
\[
|t_{3+j}-t_*|^2
\le\frac{2H_3}{\mu}\left(\frac{24}{25}\right)^j
<37248\left(\frac{24}{25}\right)^j.
\tag{7}
\]

The integer estimate \((24/25)^{25}<1/2\) follows from
\((25/24)^{25}>1+25/24>2\). Thus for \(j\ge3000\),
the right-hand side of (7) is less than \(37248/2^{120}\),
which is less than \(10^{-30}\). Indeed \(2^{120}>10^{36}\)
follows from \(2^{10}>10^3\), while \(37248<10^5\).
Hence
\[
|t_k-t_*|<10^{-15}\qquad(k\ge3003).
\tag{8}
\]
The normalized original column log vector has its first two
coordinates \(t_k-\log2\) and last coordinate zero. Therefore,
at the safe common state time \(N=4000\), both previous and
current log directions are within \(10^{-15}\) of their base
fixed directions, for every positive initial pair.

## 3. Perturbation of the positive scaling direction

For \(0\le\epsilon\le1/2\), all entries of \(M_\epsilon\)
lie between \(1/2\) and 5. Consequently its largest cross-ratio
is at most 100. The row-overlap argument, used only for ordinary
Sinkhorn contraction here, gives global Hilbert Lipschitz constant
at most \(99/100\): every row-pair spread is at most 100, so
\[
\Theta_r=\sum_i\frac{r_i}{\sum_l r_lK^r_{li}}\ge1/100.
\]
This does not apply the BDRS convergence theorem, which needs a
stronger overlap. It gives existence and uniqueness of the
ordinary normalized Sinkhorn fixed direction by contraction on
the complete finite-dimensional oscillation-norm gauge space.

Let \(s_\epsilon,s_0\) be these last-coordinate-zero fixed
directions. Equations (3) and the ordinary Hilbert contraction give
\[
\begin{aligned}
\operatorname{osc}(s_\epsilon-s_0)
&\le\frac{99}{100}\operatorname{osc}(s_\epsilon-s_0)
+8\epsilon,\\
\|s_\epsilon-s_0\|_\infty
&\le\operatorname{osc}(s_\epsilon-s_0)\le800\epsilon.
\end{aligned}\tag{9}
\]
In the first inequality, the perturbation term uses the full
componentwise bound \(4\epsilon\), whose oscillation is at most
\(8\epsilon\); normalization does not change oscillation.

For \(N=4000\), integer arithmetic gives
\(6^{4000}<10^{3200}\), since \(6^5=7776<10^4\). Combining
(4), (8), (9), and \(\epsilon\le10^{-10000}\), the perturbed
state's maximum log error from its own fixed pair is at most
\[
10^{-15}+2\cdot10^{-6800}+800\cdot10^{-10000}<10^{-10}.
\tag{10}
\]
Every term and the common time are independent of the original
positive initial pair.

## 4. The explicit local basin contains that entire state family

Apply [the explicit local-basin theorem](../../general/explicit_local_basin/PROOF.md)
to the positive scaled matrix \(P_\epsilon\) with these uniform
marginals. The cross-ratio bound 100 supplies the projective
Jacobian spectral upper bound \(\bar\mu=99/100\). Its constants
are
\[
\rho=199/200,\quad \delta=1/20000,\quad
C=\sqrt{20400}<143,
\quad
a_0=\frac14\log\left(1+\frac{1-\sqrt\rho}{2C}\right),
\quad b_0=\frac{\sqrt{1/3}}{C}a_0.
\]
Since \(1-\sqrt\rho=(1-\rho)/(1+\sqrt\rho)>1/400\),
\[
a_0>\frac14\log(1+1/114400)>1/457604.
\]
The latter uses \(\log(1+x)>x/(1+x)\) for \(x>0\), obtained
by integrating its positive derivative difference. Also
\(\sqrt{1/3}>1/2\). Consequently
\[
b_0>1/130874744>5\cdot10^{-9}.
\tag{11}
\]

To compare with this norm, subtract the \(c\)-weighted mean from
each error log vector in (10). That projection has maximum norm
at most twice the original maximum norm, so both projected
errors \(u,v\) have \(c\)-norm less than \(2\cdot10^{-10}\),
because \(\sum_jc_j=1\). Take \(u\) as current and \(v\)
as previous, matching the local theorem's state order. Its
quadratic form is
\[
E(u,v)=\|u\|_c^2-2\langle u,Tv\rangle_c+
\langle v,Tv\rangle_c+\delta\|v\|_c^2.
\]
The fixed-point operator \(T\) has \(c\)-norm at most one.
Therefore
\[
E(u,v)\le(4+\delta)(2\cdot10^{-10})^2,
\qquad \sqrt{E(u,v)}<5\cdot10^{-10}<b_0.
\tag{12}
\]
The relation to \(P_\epsilon\) is exact: its relative cumulative
column log directions are the original cumulative logs minus
\(s_\epsilon\), up to an irrelevant scalar. Thus the projected
errors used in (12) are exactly the relative directions required
by the local theorem, not merely distances to some unrelated
matrix representative.

The perturbed state enters this invariant local basin by time
4000. The local theorem proves geometric convergence of the
state pair and, by its smooth matrix-output bridge, of the actual
BDRS matrices. This proves (1) for every positive original start,
indeed every positive cumulative-direction initial pair.

## 5. Rank, conditioning and scope

Direct expansion gives \(\det M_\epsilon=24\epsilon>0\).
For the positive perturbations in (1), every entry lies between
1 and 5, so every cross-ratio is at most 25. Rows two and three
and columns three and one attain 25 exactly. Thus the maximum
cross-ratio is exactly 25, greater than \(7+4\sqrt3\), while
both marginals stay uniform and the matrix has rank three.

The explicit rational instance \(\epsilon=10^{-10000}\) is
therefore a fully specified balanced full-rank three-by-three
matrix with analytically proved convergence from all positive
starts. No floating-point simulation at that scale is used or
would substitute for this proof.

Full Lean certification must still link the grouping prefix,
uniform scalar energy bound, finite-time perturbation estimate,
fixed-point displacement, and explicit local basin. The available
formal two-column energy and recurrence results are supporting
components; they do not alone certify this entire perturbation
theorem.
