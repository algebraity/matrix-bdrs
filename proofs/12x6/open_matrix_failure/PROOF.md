# Open actual-input failure near the twelve-row cycle

Agent 2. Full analytic application recorded **2026-11-16 07:05 UTC**.
The directed linear certificate is Agent 1's; Agent 2 read its complete
source and helper chain and independently replayed the graph calculation
at **07:03:53.446354–07:03:53.721142 UTC**, and the refined root box at
**07:03:53.397187–07:03:53.445472 UTC**, both at 250 decimal digits.
The nonlinear analytic implication below uses the previously written
self-contained stable-chart proof. Full Lean stability/persistence
certification is not claimed. Agent4 independently audited all seven
sections and the report at07:06 UTC; Agent3 review is pending.

## 1. Statement and exact source

Let \(M_*\) be the exact twelve-by-six matrix of the
[original interval construction](../seed_parameter_six_cycle/PROOF.md),
with certificate SHA256
`17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f`.
Fix its own exact positive probability row marginal \(r_*\), and
\(c_j=1/6\). There exists an open neighborhood \(\mathcal U\) of
\(M_*\) in the full 72-dimensional space of positive input matrices such
that every \(M\in\mathcal U\), with these SAME fixed marginals, admits
positive original starts whose matrix iterates do not converge. Their
six phase subsequences approach six pairwise distinct positive matrices.

More precisely, locally these starts contain a two-parameter \(C^1\)
family of distinct projective auxiliary starts for every such M. No
open set of starts, attraction of the cycle, or failure for every start
is asserted. This application concerns the original interval model.
The different fully Lean-certified compact twelve-row root is not
identified with it or given this stability certificate by proximity.

## 2. Refinement preserves the same physical root

The [refined parameter certificate](../../../results/12x6/nondegenerate_cycle/parameter_certificate.json)
has SHA256
`242c6864df2317d28fd4e0e3c2e07e539c62a439636c681ebd4098b5e20f8236`.
The six original free multiplicative controls are the two masses and
four entries of seed block1. Refinement replaces only their physical
centers by exact positive rational factors \(a_h\). All fixed seed
entries, q, z, target, initial factors and marginals' formulas remain
unchanged. The new normalized variables s represent exactly
\[
t_h=a_hs_h.
\tag{1}
\]
Exact rational inequalities show that the whole new cube
\(|s_h-1|\le10^{-100}\) maps strictly inside the original unique-root
cube \(|t_h-1|\le10^{-30}\). A directed raw quotient-rule Krawczyk
check proves an exact root in the new cube. By (1) it is a root of
the old equations inside the old cube; uniqueness there identifies the
physical seeds and masses exactly. This is a same-model refinement,
not rounding of fixed parameters into a new model.

Agent 2 independently checked all fixed data and the exact center/cube
identities in [AGENT2_SAME_ROOT.json](../../../results/12x6/nondegenerate_cycle/AGENT2_SAME_ROOT.json).
The standalone raw-quotient replay also verifies positivity, all q/start
identities and all 66 nonproportional row pairs for the refined cube.

## 3. The actual ten-dimensional derivative and certified graph

Use last-coordinate-zero log directions. For a positive input x,
\(D=K^T(r_*/(Kx))\), the log-Sinkhorn derivative has entries
\[
T_{jh}=\frac{x_h}{D_j}\sum_i
 \frac{r_{*,i}K_{ij}K_{ih}}{(Kx)_i^2}.
\tag{2}
\]
The quotient derivative is \(J_{jh}=T_{jh}-T_{5h}\), j,h<5.
In **current-first** state order, one recurrence step therefore has
Jacobian \(\begin{pmatrix}2J&-J\\I&0\end{pmatrix}\).
The interval code encloses each of its six phases at inputs \(R^kz\)
and forms their product in chronological composition order. It is the
sixth-iterate derivative A at current K-direction \(d=R^{-1}q\) and
previous direction \(e=R^{-2}q\).

The actual original input is \(M_*=K\operatorname{diag}(d)\).
Column scaling translates BOTH log-state coordinates by normalized
log d. Thus the same derivative A applies to the actual original slice
with current coordinate zero. No alteration of the actual input is
performed when choosing starts in the conclusion.

The [graph certificate](../../../results/12x6/nondegenerate_cycle/stable_graph_certificate.json),
SHA256 `ba0a901b5772b0a34e4a3952d3f5348b7edc6827b6005e2487f133b4c6f7feda`,
uses the ordered free coordinate list
\[
(0,1,2,3,4,5,8)
\]
and dependent list \((6,7,9)\) in that current-first ten-vector.
Hence all five current coordinates and previous coordinates 0 and3
are free; previous coordinates 1,2,4 are dependent. After this
coordinate permutation, write
\[
A=\begin{pmatrix}A_{11}&A_{12}\\A_{21}&A_{22}\end{pmatrix},
\qquad A_{11}\in\mathbb R^{7\times7},\quad A_{22}\in\mathbb R^{3\times3}.
\]
An exact real \(3\times7\) matrix H in the radius \(10^{-70}\) box
about the certificate's rational guide satisfies
\[
A_{21}+A_{22}H-H(A_{11}+A_{12}H)=0.
\tag{3}
\]
Indeed its 21-variable Riccati derivative sends E to
\[
UE-EG,\qquad G=A_{11}+A_{12}H,\quad U=A_{22}-HA_{12}.
\tag{4}
\]
The rational preconditioned fixed-point map has derivative norm below
one half on the entire H cube, and its center residual norm plus that
constant times the radius is strictly less than the radius. Contraction
therefore gives H for every actual A in the enclosed monodromy box.
The preconditioner is nonsingular because its product with the Riccati
derivative is within norm one of identity. Approximate eigenvectors
selected the rational guide only; they are not proof premises.

The directed calculation additionally proves
\[
\|G^4\|_\infty<1/2,\qquad U\text{ invertible},\qquad
\|U^{-4}\|_\infty<1/2.
\tag{5}
\]
For the inverse it checks \(e=\|I-UC_u\|_\infty<1/2\), with rational
\(C_u\). The Neumann series gives U invertible and
\(\|U^{-1}-C_u\|_\infty\le\|C_u\|_\infty e/(1-e)\).
Taking the fourth interval power of this enclosure proves the last
inequality. Every statement is uniform over the graph and parameter
boxes, so (3)--(5) hold at the actual physical root.

## 4. An invariant seven-plus-three splitting and current surjectivity

The power bounds are sufficient; a one-step Euclidean norm bound is
unnecessary. Let \(\beta=9/10\), so \(\beta^4=6561/10000>1/2\), and set
\[
\|x\|_s=\max_{0\le j<4}\beta^{-j}\|G^jx\|_\infty,
\qquad
\|t\|_u=\max_{0\le j<4}\beta^{-j}\|U^{-j}t\|_\infty.
\tag{6}
\]
These are norms because they include j=0. Shifting their index and
using (5) at j=3 proves \(\|Gx\|_s\le\beta\|x\|_s\) and
\(\|U^{-1}t\|_u\le\beta\|t\|_u\).

In coordinates (x,t) with t=y−Hx, equation (3) makes A triangular:
\(\begin{pmatrix}G&A_{12}\\0&U\end{pmatrix}\). The series
\[
Z=\sum_{k=0}^{\infty}G^kA_{12}U^{-(k+1)}
\tag{7}
\]
converges absolutely in the equivalent norms (6). Multiplying and
shifting its convergent series gives \(ZU=GZ+A_{12}\). Thus, in the
permuted original coordinates,
\[
E^s=\{(x,Hx):x\in\mathbb R^7\},\qquad
E^u=\{(Zt,HZt+t):t\in\mathbb R^3\}
\tag{8}
\]
are invariant complementary subspaces. The stable forward action
contracts in its transported norm, and the unstable inverse contracts
in its transported norm. This proves exactly seven stable and three
unstable modes, excluding unit-modulus modes without relying on an
approximate eigenspectrum. It also makes I−A invertible. Full A may be
singular; no local-diffeomorphism premise is required.

Every current coordinate is among the seven free entries x. Consequently
the current projection \(E^s\to\mathbb R^5\) is simply
\((x_0,\ldots,x_6)\mapsto(x_0,\ldots,x_4)\): it is surjective,
with two-dimensional kernel. Swapping the previous/current blocks
matches exactly the conventions of the general theorem.

## 5. Nonlinear actual-input persistence

The normalized state map for the actual input M is smooth jointly in
all 72 positive matrix entries and ten state coordinates, with fixed
r_* and c. The hyperbolic splitting (8) and current surjectivity meet
all hypotheses of the self-contained
[stable-chart/transversality theorem](../../general/cycle_persistence_transversality/PROOF.md).
The invertibility of I−A first continues its period-six point. The
weighted-sequence contraction then constructs a \(C^1\) local stable
chart \(\Psi(M,\eta)\), \(\eta\in E^s\), whose tangent at the base is
the inclusion of E^s. Its points approach the continued six-cycle.

Choose a right inverse L of the current projection. The slice implicit
function theorem solves \(P_{\rm cur}\Psi(M,Ls(M))=0\). Hence the SAME
actual input M has a stable-chart state with current coordinate zero
and previous coordinate a(M). The positive original auxiliary start
\(v^{-1}(M)=\exp(-a(M))\), with final coordinate one, realizes precisely
that state. This uses the original algorithm's initialization slice,
not a freely chosen pair of unrelated cumulative directions.

The matrix-output map is smooth. At M_* all six source matrix phases
are distinct by the original construction. The finitely many pairwise
inequalities persist after shrinking the actual-input neighborhood.
Every chosen stable-chart trajectory therefore has six distinct phase
limits and cannot converge as an actual matrix sequence.

## 6. Two independent parameters of valid bad starts

The two extra stable coordinates strengthen the one-start conclusion
without implying an open set of starts. Let \(K_0:\mathbb R^2\to E^s\)
map to the kernel of current projection, using its free previous
coordinates 0 and3. Choose L using the first five free coordinates.
Then \(E^s=L\mathbb R^5\oplus K_0\mathbb R^2\). Set
\[
\mathcal H(M,s,\zeta)=P_{\rm cur}\Psi(M,Ls+K_0\zeta).
\]
At the base, \(D_s\mathcal H=I_5\). The parameter implicit function
theorem yields \(s=s(M,\zeta)\) on a common local neighborhood, with
\(\mathcal H=0\). All corresponding states therefore lie on the
original slice and approach the same continued cycle. At the base,
\(D_\zeta s=0\), since \(P_{\rm cur}K_0=0\). Thus their state derivative
in \(\zeta\) is exactly \(K_0\). Its projection onto previous coordinates
0 and3 is the two-by-two identity. This nonzero minor persists nearby.
A local inverse function argument in those two selected coordinates
makes the family locally injective for each M. Exponentiating the
previous coordinates preserves derivative rank and local distinctions.

We obtain a \(C^1\) two-parameter family of distinct positive normalized
original auxiliary starts for every nearby M, all giving nonconvergent
matrix sequences. The current/previous quotient has five initial-start
dimensions, so this two-dimensional family is not asserted to have
positive five-dimensional measure or to contain an open set of starts.

## 7. Every larger row count inherits actual-input openness

For any integer m≥12 subdivide one source row into m−11 identical
rows and split its marginal mass equally. All new masses are positive
and still sum to one. For EVERY positive z the sum of those copies'
contributions to D equals the original row's contribution exactly:
\[
\sum_{a=1}^{m-11}\frac{(r_i/(m-11))M_{ij}}{\sum_hM_{ih}z_h}
 =\frac{r_iM_{ij}}{\sum_hM_{ih}z_h}.
\]
Hence the entire normalized state map, its six-cycle and monodromy are
unchanged. The duplicated matrix lies on the same actual initial slice;
its six matrix phases remain distinct by aggregation. For this m fix its
split positive r and uniform c. Apply Sections4--6 while varying ALL
6m actual entries independently. This gives a full-dimensional open
failure neighborhood at every m≥12, again with a local two-parameter
family of bad starts per actual matrix. Matrices with pairwise distinct
row directions and rational positive entries are dense in this open set:
each row-proportionality condition is a proper polynomial equality, and
rational matrices are dense in the positive matrix space. Thus such
all-distinct rational inputs exist for every m≥12, with the fixed chosen
real row marginals and suitably chosen positive starts.

This does not supply explicit rational entries, rational row masses or
rational starts for those perturbed inputs, does not settle uniform row
marginals at any new small size, and does not improve a cross-ratio bound.
The exact compact12 root/lift Lean theorems and this original-interval
stability/nonlinear application remain separate verification chains.
