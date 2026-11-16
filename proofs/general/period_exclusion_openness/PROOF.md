# Absence of a fixed nonconstant periodic direction orbit is open

Agent4. Recorded **2026-11-16 03:56 UTC**. Complete analytic
compactness proof using the internally proved uniform small-periodic-
orbit gap. Agent2's full independent audit passed **04:02 UTC**.
Full Lean coverage remains pending.
No external theorem is imported.

Fix finite positive dimensions m,n and an integer p≥4. Let the
parameter space consist of strictly positive K,r,c, with both
marginal totals one, and its relative Euclidean topology.
Write
\[
S_{K,r,c}(z)=c/[K^T(r/(Kz))],\qquad
N(q)=q/q_{n-1}.
\]
A projective p-periodic direction orbit is a positive p-tuple
\((q^0,\ldots,q^{p-1})\), normalized by N, satisfying
\[
q^{k+1}=N S_{K,r,c}((q^k)^2/q^{k-1})
\quad(k\bmod p).
\tag{1}
\]
The least projective period may divide p. Nonconstant means that
some two phase directions differ.

**Claim.** The set of parameters admitting a nonconstant
p-periodic direction orbit is relatively closed. Consequently
the set admitting none is relatively open.

This is a statement about direction orbits. It does not assert
closedness of bad original initializations, original matrix-input
failure sets, nonperiodic failure or full global convergence.

## 1. Uniform compact bounds on every phase near a positive parameter

Choose any positive base parameter. In a sufficiently small
neighborhood choose constants
\(0<a\le K_{ij}\le b\) and
\(0<\gamma\le c_j\le\Gamma\), uniformly over parameters.
For positive z, let D=K^T(r/(Kz)). For any columns j,h,
\[
\frac{D_h}{D_j}
=\sum_i\frac{r_iK_{ij}/(Kz)_i}{D_j}\frac{K_{ih}}{K_{ij}}.
\]
The weights are positive and sum to one. Therefore
\[
\frac ab\le\frac{D_h}{D_j}\le\frac ba,
\qquad
L:=\frac\gamma\Gamma\frac ab
\le\frac{S(z)_j}{S(z)_h}
\le\frac\Gamma\gamma\frac ba=:U.
\tag{2}
\]
These bounds do not depend on z or on the detailed positive r.
Each phase of a periodic orbit is an output direction of S,
so normalized phases all lie in
\[
\mathcal Q=\{q:q_{n-1}=1,\quad L\le q_j\le U\}.
\]
This is a fixed compact subset of the strictly positive orthant.
Their extrapolated inputs remain positive in a compact range
as well. The normalized map in (1) is continuous jointly in
the parameters and positive phase vectors.

## 2. The uniform amplitude gap prevents collapse to a constant orbit

For positive vectors let
\[
d_H(q,v)=\max_j\log(q_j/v_j)-\min_j\log(q_j/v_j),
\quad D(q^0,\ldots,q^{p-1})=\max_{k,l}d_H(q^k,q^l).
\]
This D is continuous on \(\mathcal Q^p\). The internally
proved [small-periodic-orbit theorem](../small_periodic_orbits/PROOF.md)
excludes any nonconstant p-periodic orbit with
\[
D\le\delta_p:=64/(27p^3)>0.
\tag{3}
\]
The bound is independent of dimensions, positive entries,
marginals and rank. Thus every nonconstant orbit in (1) has
D>delta_p. That uniformity is essential: compactness alone
would otherwise allow nonconstant cycles to collapse to a
constant fixed point in the limit.

## 3. Closedness by a finite-dimensional subsequence

Suppose a sequence of positive parameter tuples admitting such
nonconstant orbits tends to a positive base parameter. For all
large sequence indices, (2) confines every normalized p-tuple
to the same compact \(\mathcal Q^p\). Extract a convergent
subsequence, with positive limiting phase vectors in that set.
Continuity of the finite equations (1) proves that those limiting
vectors form a p-periodic direction orbit at the base parameter.
By (3) and continuity of D, their limiting diameter is at
least delta_p>0. Thus they are nonconstant. The parameter set
is sequentially closed, hence closed in this finite-dimensional
metric parameter space. Its complement is open, as claimed.

The qualification on least period matters. For a general composite
p, a sequence of least-period-p orbits could have a smaller
nonconstant limiting period. The theorem permits that smaller
divisor. For p=4,5,6, the universal period-two and period-three
exclusions remove all nontrivial proper divisors (and p=5 is
prime), so the result also applies to exact least periods4,5,6.
No claim of this stronger exact-period closedness is made for
every composite p.

## 4. Closed phase patterns may be imposed as well

The same proof works if the normalized p-tuples are additionally
required to belong to a closed pattern set. For example, for
a fixed column permutation R of order p, the rotating pattern
\[
q^k=N(R^kq^0)
\tag{4}
\]
is closed within the positive compact set, because its defining
maps are continuous. The limit in Section3 preserves (4).
Thus rotating-p-orbit absence is relatively open within any
fixed positive symmetry family where (1) holds. This conclusion
can remain useful when the base excludes only that pattern,
rather than every possible p-cycle.

For example, the all-direction
[four-column reflection exclusion](../../4columns/dihedral_rotating_exclusion/PROOF.md)
now supplies open neighborhoods, relative to the positive
rotation-covariant family, with no rotating four-cycle. Nearby
kernels need not retain reflection symmetry. The separate
[application](../../4columns/dihedral_rotating_exclusion/ROBUSTNESS.md)
records this precisely.

No explicit parameter-neighborhood radius follows from this
compactness argument. The small-periodic gap has independent
analytic audits; Agent2 also audited this compactness application.
The complete Lean chain remains a separate formalization obligation.
An intersection of these open sets
over unbounded p need not be open, so no all-period or global
convergence openness is silently inferred.
