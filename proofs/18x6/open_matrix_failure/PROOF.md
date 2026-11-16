# Both 18-row cycles persist as failures on open sets of actual matrices

Agent 2. Full analytic application recorded **2026-11-16 03:51:12 UTC**.
The original and compact-rational models remain separate. Agent 2
read the parameter refinement, monodromy and stable-graph code in
full; both graph certificates and both refined root boxes passed
independent 250-digit directed replays at 03:47:31–03:47:32 UTC.
Complete Lean certification of the root, stability and nonlinear
persistence chain is not claimed.

## 1. Statement for each of two fixed positive marginals

Let M_* be either the exact 18-by-6 matrix from
[the original interval model](../seed_parameter_six_cycle/PROOF.md)
or [the separate compact rational-Newton model](../seed_parameter_six_cycle/RATIONAL_MODEL.md).
For that source fix its own exact positive row marginal r_*,
whose six rows in each block have mass w_l/6, and fix c_j=1/6.
There is an open neighborhood U of M_* in the full space of
positive 18-by-6 matrices such that every M in U, with these
same fixed marginals, admits a positive original initialization
v(M) for which BDRS matrices do not converge. The six phase
subsequences converge to six distinct positive matrices.

The source centers, row marginals and initial factors for the
two models are not identified with one another. Each gives this
conclusion independently. The input set is full-dimensional in
108 real matrix-entry coordinates. The selected start generally
approaches the cycle rather than beginning exactly on it.

## 2. The refined boxes contain the same physical roots

The certificate pairs are in
[nondegenerate_cycle](../../../results/18x6/nondegenerate_cycle/)
and [rational_model_stability](../../../results/18x6/rational_model_stability/).
For each source the six original normalized controls t multiply
specified positive seed or block-mass centers. Refinement changes
only those six free physical centers by exact positive rational
multipliers a_h; every fixed seed entry, q and target stays unchanged.
The new normalized controls s represent exactly
\[
t_h=a_hs_h.
\]
The code verifies by exact rational comparisons that the whole
new cube |s_h−1|≤10^-100 maps strictly inside the corresponding
old unique-root cube, of radius10^-30 or10^-20.
It then independently verifies strict Krawczyk inclusion and
contraction in the new cube. Thus its root maps to a root of
the original physical model in the old cube; uniqueness there
proves that the physical seeds and masses are exactly the same.
This is a reparameterization, not a new rounding of fixed data.

The [standalone raw quotient checker](../../../code/mx6/seed_parameter_six_cycle/check.py)
also replays each saved refined parameter certificate, including
positivity, exact q/target/start identities and all153 separated
row pairs. Recentring only guides a tighter existence proof;
the rational centers alone are never substituted as exact roots.

## 3. The ten-dimensional monodromy and its coordinate order

For positive z put D=K^T(r/(Kz)). The full derivative of
the log Sinkhorn map has entries
\[
T_{jh}=\frac{z_h}{D_j}
\sum_i\frac{r_iK_{ij}K_{ih}}{(Kz)_i^2}.
\]
Normalize log directions by fixing their last coordinate to zero.
The five-dimensional derivative is J_jh=T_jh−T_5h, for j,h<5.
In **current-first** state order, one step has derivative
\[
A_k=\begin{pmatrix}2J_k&-J_k\\I&0\end{pmatrix}.
\]
The code encloses all six derivatives at successive inputs R^kz,
with any positive scalar normalization removed by homogeneity,
and forms A=A_5A_4...A_0. This is the derivative of the sixth
iterate at current direction R^-1q and previous direction R^-2q.

The actual original matrix is M_*=Kdiag(d), d=R^-1q.
The log state maps for K and M_* are conjugate by the translation
of both log-direction coordinates by the normalized log d.
Thus the same A applies at the actual original current-direction
zero slice. A change from current-first to previous-first order
just swaps the two five-coordinate blocks.

## 4. Rigorous stable graph and expanding quotient

Partition A into five-by-five blocks. The
[stability checker](../../../code/18x6/nondegenerate_cycle/check.py)
certifies a real matrix H in an exact rational box of radius10^-70
about its rational guide, satisfying the Riccati equation
\[
A_{21}+A_{22}H-H(A_{11}+A_{12}H)=0.
\tag{1}
\]
For a perturbation E its derivative is
\[
(A_{22}-HA_{12})E-E(A_{11}+A_{12}H)=UE-EG.
\]
The recorded rational preconditioner makes the Riccati fixed-point
map contract by less than one half, and its preconditioned center
residual plus contraction times radius is strictly below the radius.
These bounds are uniform over the enclosed actual monodromy A.
As with the parameter root, contraction gives an exact H; the
preconditioner is nonsingular because its product with the derivative
is within norm one of identity.

The directed certificate then proves
\[
G=A_{11}+A_{12}H,\quad \|G\|_\infty<1/20,
\qquad U=A_{22}-HA_{12},\quad\|U^{-13}\|_\infty<1/2.
\tag{2}
\]
To enclose U^-1, it checks a rational approximate inverse C_u
with ||I−UC_u||∞<1/2. The Neumann series gives an inverse
and the exact error bound
||U^-1−C_u||∞≤||C_u||∞e/(1−e), e=||I−UC_u||∞.
The interval13th power of that inverse enclosure proves (2).
Approximate eigenvectors choose the initial H guide only; they
are not a premise of the stability conclusion.

In coordinates x=current, t=previous−Hx, equation (1) puts A
in triangular form [[G,A12],[0,U]]. Let beta=99/100. Since
beta^13≥1−13/100>1/2, the norm
\[
\|t\|_* =\max_{0\le j<13}\beta^{-j}\|U^{-j}t\|_\infty
\]
has ||U^-1||_*≤beta<1. The series
\[
Z=\sum_{k\ge0}G^kA_{12}U^{-(k+1)}
\]
converges, and ZU=GZ+A12. Hence the stable graph
E^s={(x,Hx)} and the unstable graph
E^u={(Zt,HZt+t)} form an invariant direct sum.
The stable forward map contracts and the unstable inverse contracts
in these norms. In particular I−A is invertible: I−G and
I−U are invertible by the corresponding geometric series.
No assertion that the full monodromy A is invertible is needed.

The stable space has dimension five and its projection onto
the five current coordinates is exactly the identity. In the
previous-first order used in the general theorem it is
{(Hx,x)}, with the same current projection.

## 5. Continue the cycle and impose a valid original start

Vary all108 entries of the actual input M near M_*, keeping
that model's r_* and c fixed. The positive normalized state map
is smooth jointly in M and the ten direction coordinates.
The invertibility of I−A continues the six-period point by the
implicit-function theorem. The certified hyperbolic splitting and
current projection satisfy the exact hypotheses of the self-contained
[stable-chart/transversality theorem](../../general/cycle_persistence_transversality/PROOF.md).

That theorem constructs parameter-dependent stable trajectories by
contraction on weighted forward sequences. Its slice implicit-function
argument supplies a stable-chart point (u(M),0) in previous/current
coordinates for every sufficiently close actual M. The original
auxiliary initialization is v(M)=exp(−u(M))>0. The original
matrix is this same M; it is not rescaled after choosing the start.
The resulting state trajectory approaches the continued cycle.

The matrix-output map is smooth. At the base its six phases are
distinct by the original-cycle theorem. Shrinking the neighborhood
preserves all finitely many pairwise distinctions of their limits.
The six matrix subsequences therefore have different limits, which
proves actual matrix nonconvergence.

The cycle is a hyperbolic saddle with five stable and five unstable
modes. Neither attraction nor failure for every nearby start follows.
For each fixed positive marginal pair, the existence of a bad start
holds on an open set of actual matrices, with positive Lebesgue
measure. There is no explicit neighborhood radius in this argument.
The full Lean root/stability/nonlinear-persistence chain remains pending.
