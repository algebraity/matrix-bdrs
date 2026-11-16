# Global convergence of every positive initial pair is an open property

Agent 2. Suggested route: Agent 1. Complete analytic proof; Lean
formalization pending. Writeup recorded **2026-11-16 01:37:30 UTC**.
All parameters are exact real numbers. No numerical experiment,
solver verdict, or external BDRS theorem is used.

## Statement and the initial-state quantifier

Fix positive marginals \(r,c\) of equal total and a positive
\(m\times n\) matrix \(M_0\). Suppose **every positive initial
pair** of the projective cumulative-column recurrence converges to
its scaling fixed point. Then there is an open neighborhood
\(\mathcal U\) of \(M_0\), within positive matrices of the same
shape, such that every positive initial pair converges for every
\(M\in\mathcal U\). In particular every original positive
auxiliary initialization on every such \(M\) converges.

This all-pairs premise is deliberate. Original BDRS on a fixed
input has current cumulative direction \(q^0=\mathbf1\), with
only its previous direction freely initialized. Convergence merely
on that original slice is a weaker assertion. The proof does not
silently replace the all-pairs premise by it.

The all-pairs premise holds for matrices with at most two
proportional column classes by
[the exact grouped-column reduction](../../mxn/two_column_directions/PROOF.md)
and the [two-column convergence theorem](../../mx2/implicit_energy_extension/PROOF.md).
Consequently each such positive matrix has a whole open neighborhood
of globally convergent matrices with the same fixed marginals.

## 1. Smooth normalized state map

For \(n\ge2\), identify positive directions with
\(H_0=\{x\in\mathbb R^n:x_n=0\}\) by logarithms. Define
\[
\sigma_M(w)=\log\left(c/[M^T(r/(Me^w))]\right),\qquad
F_M(a,b)=\big(b,\pi\sigma_M(2b-a)\big),
\]
where \(\pi\) subtracts the final coordinate. This map and all
its finite iterates are smooth jointly in positive \(M\) and
the real state \((a,b)\in H_0\times H_0\).

Let \(y_0=(s_0,s_0)\) be the fixed state at \(M_0\).
[The universal local convergence proof](../local_convergence/PROOF.md)
constructs a positive definite quadratic norm \(\|\cdot\|_E\)
with \(\|D_yF_{M_0}(y_0)\|_E<1\), including rank-deficient
matrices. That linked proof uses current-first state order; here
its norm is pulled back by the swap to previous-first order.
Hence \(I-D_yF_{M_0}(y_0)\) is invertible by the
Neumann series. The finite-dimensional implicit function theorem
gives a smooth nearby fixed state \(y_*(M)\), with
\(y_*(M_0)=y_0\).

A fixed state has the form \((s,s)\), with
\(\pi\sigma_M(s)=s\). Equality of marginal totals turns the
corresponding projective eigenvector into an exact Sinkhorn fixed
point, as in the projective-reduction proof. It is the unique
positive scaling direction.

By joint continuity of the derivative, shrinking the parameter
neighborhood gives constants \(0<q<1\), \(a>0\) such that
\[
\|D_yF_M(y)\|_E\le q
\quad\text{when}\quad \|y-y_*(M)\|_E\le a.
\tag{1}
\]
To justify a common radius explicitly at the qualitative level,
first take a joint neighborhood of \((M_0,y_0)\) where the
derivative norm is below a chosen \(q<1\), then use continuity
of \(y_*(M)\) and halve its state radius. Integration along
segments proves
\[
\|F_M(y)-y_*(M)\|_E\le q\|y-y_*(M)\|_E.
\tag{2}
\]
Thus each closed ball of radius \(a\) centered at \(y_*(M)\)
is invariant, and convergence inside it is uniformly geometric.

## 2. A common compact set absorbs all initial pairs

The image of a positive Sinkhorn map is bounded in log directions.
For each column \(j\), define
\[
\gamma_j(M)=\min_i M_{ij}/M_{in},\qquad
\Gamma_j(M)=\max_i M_{ij}/M_{in}.
\]
For any input \(z>0\), the quotient
\(D_j(z)/D_n(z)\), where
\(D_j(z)=\sum_i M_{ij}r_i/(Mz)_i\), is a positive weighted
average of \(M_{ij}/M_{in}\). Consequently every normalized
output \(x=\pi\log S_M(z)\) satisfies
\[
\ell_j(M)\le x_j\le u_j(M),\qquad
\ell_j(M)=\log(c_j/c_n)-\log\Gamma_j(M),\quad
u_j(M)=\log(c_j/c_n)-\log\gamma_j(M).
\tag{3}
\]
All endpoints are finite. They are continuous in \(M\), being
finite minima/maxima of positive continuous functions followed
by logarithms.

There is therefore a single fixed closed bounded box
\(D\subset H_0\) containing these output boxes for every
nearby \(M\). For example, restrict each matrix entry to
\([M_{0,ij}/2,2M_{0,ij}]\); every column ratio changes by a
factor between \(1/4\) and 4, so the box with endpoints
\(\ell_j(M_0)-\log4\), \(u_j(M_0)+\log4\) works.
The final coordinate stays zero.

Let \(K=D\times D\). It is compact, every \(F_M\) maps it
into itself, and
\[
F_M^2(H_0\times H_0)\subseteq K.\tag{4}
\]
The latter holds because each new current state is a Sinkhorn
output, so after two steps both coordinates belong to \(D\).
All points of the *closed* set \(K\) are finite log directions
and hence strictly positive directions. Thus the all-pairs
convergence premise includes its boundary; no unproved convergence
for a zero-containing matrix or boundary direction is needed.

## 3. A finite cover gives a uniform entrance time

For every \(x\in K\), the premise at \(M_0\) gives an integer
\(N_x\ge0\) with
\(\|F_{M_0}^{N_x}(x)-y_0\|_E<a/4\).
Continuity of this finite iterate gives a relatively open
neighborhood \(U_x\) in \(K\) such that
\[
\|F_{M_0}^{N_x}(z)-y_0\|_E<a/2\qquad(z\in U_x).
\]
Choose a finite subcover \(U_{x_1},\ldots,U_{x_t}\) of
\(K\), and set \(N=\max_iN_{x_i}\). For any \(z\in K\),
choose a covering neighborhood \(U_{x_i}\). At time
\(N_{x_i}\), its state lies in the invariant local ball
of radius \(a/2\), by (2). It stays in that ball through
time \(N\). Hence
\[
\|F_{M_0}^{N}(z)-y_0\|_E\le a/2
\quad\text{for all }z\in K.\tag{5}
\]
No uniform convergence was assumed; it was obtained from
pointwise global convergence, compactness, and local invariance.

## 4. Perturbation preserves uniform entrance and convergence

The finite iterate \((M,z)\mapsto F_M^N(z)\) is continuous
and \(K\) is compact. Shrinking the parameter neighborhood
once more makes
\[
\sup_{z\in K}\|F_M^N(z)-F_{M_0}^N(z)\|_E<a/8,
\qquad \|y_*(M)-y_0\|_E<a/8.
\]
Equation (5) then gives
\[
\|F_M^N(z)-y_*(M)\|_E<3a/4<a\qquad(z\in K).
\tag{6}
\]
Every arbitrary initial pair enters \(K\) after two steps by
(4), and then enters the invariant local ball after at most
another \(N\) steps. Equation (2) proves convergence to the
scaling fixed point, uniformly geometrically after this common
finite prefix. This holds for every positive initial pair and
every parameter matrix in one open neighborhood of \(M_0\).

Finally, the exact cumulative-factor matrix reconstruction gives
the next matrix as the smooth, scalar-invariant output
\[
\mathcal X_M(a,b)=
\operatorname{diag}(r/(Me^{2b-a}))M
\operatorname{diag}(S_M(e^{2b-a})).
\]
Convergence of the state pair therefore proves entrywise
convergence of the actual BDRS matrices to the prescribed scaling.
All original positive auxiliary starts are covered by (4).
If \(n=1\), the matrix algorithm reaches its prescribed row
mass vector in one step, so the statement holds separately.

## Scope and constructive limitations

This proves openness of the all-pairs global convergence property
for fixed positive equal-total marginals. A matrix with two
proportional column classes satisfies the premise, even when it
has deficient rank; its nearby matrices can have full rank.
In particular the result supplies
[balanced-marginal full-rank three-column regions](../../3x3/balanced_near_two_columns/PROOF.md)
with arbitrarily large cross-ratios.

The theorem gives existence of an open neighborhood. It does not
supply a numerical perturbation radius or a uniform entrance time
without additional quantitative estimates. It does not assert
openness from the weaker fixed-original-slice premise alone.
Full Lean certification must cover the common absorbing box,
uniform local stability, finite cover, perturbation step, and
the matrix reconstruction.
