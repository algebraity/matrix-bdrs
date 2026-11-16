# Open failure sets persist after every positive row-count lift

Agent 2. Recorded **2026-11-16 03:05 UTC**. Full analytic
parameter-persistence application of the previously audited exact
and interval certificates. The complete robustness chain is not
yet Lean-certified. No new numerical orbit is a premise.

For every integer \(m\ge24\), fix the rational row-split input
\((M_m,r_m,c_0,v_0)\) from
[the explicit row-lift family](../row_splitting_lift/PROOF.md).
Then there is an open neighborhood \(\mathcal U_m\) of \(M_m\)
in the full space of positive \(m\times6\) matrices such that
every actual matrix \(M\in\mathcal U_m\), with the **same fixed**
positive marginals \(r_m,c_0\), admits a positive original
initialization \(v(M)\) for which the BDRS matrices do not
converge. Their six phase subsequences approach six distinct
positive matrices.

Every neighborhood of \(M_m\) contains such a failing positive
rational matrix whose \(m\) rows are pairwise nonproportional.
Thus these larger-row failures need not be merely duplicates of
24 row directions, although the explicit certified rational lift
itself has exactly 24 directions. No explicit neighborhood radius
or concrete perturbed rational entries are supplied here.

## 1. The normalized state map is exactly the same at the lifted base

Use logarithms of cumulative column directions, normalized by
subtracting one reference coordinate, so each direction has five
free real coordinates. Write the previous/current state as
\((u,v)\in\mathbb R^5\times\mathbb R^5\). For fixed marginals
the smooth projective state map is
\[
\mathcal F_M(u,v)=
\left(v,\ \pi\log S_{M,r_m,c_0}(e^{2v-u})\right).
\tag{1}
\]
Positive entries and positive marginals make every denominator
strictly positive. Thus (1) is smooth jointly in all \(6m\)
matrix entries and the ten state coordinates.

Exact row coalescence gives, for every positive input \(z\),
\[
S_{M_m,r_m,c_0}(z)=S_{M_0,r_0,c_0}(z).
\tag{2}
\]
Consequently \(\mathcal F_{M_m}\) equals the original
24-row state map identically on its entire state space. All
derivatives in the state variables, the six-period map, and its
monodromy at the frozen orbit are therefore exactly equal.
This conclusion uses a functional identity, not a comparison of
approximate eigenvalues after changing dimensions.

## 2. The same stable/transversality certificate applies

The [original open-failure proof](../../24x6/open_matrix_failure/PROOF.md)
establishes the following properties of that ten-dimensional
monodromy, using exact modular nonsingularity and 120-digit
directed interval certificates:

- \(I-A\) and \(A\) are invertible.
- There is a five-dimensional stable subspace \(E^s\), a
  five-dimensional unstable complement, and adapted norms in which
  the stable map and unstable inverse are strict contractions.
- Projection from \(E^s\) onto the five **current-direction**
  coordinates is an isomorphism.

In the current-first coordinates used by the certificate,
\(E^s=\{(x,Hx):x\in\mathbb R^5\}\). The directed bounds
are \(\|G\|_\infty<1/20\) and
\(\|U^{-12}\|_\infty<1/2\); the explicit invariant-complement
and adapted-norm arguments are in that proof. In the
previous/current order of (1), swap the two blocks, so
\(E^s=\{(Hx,x)\}\) and the current projection remains the identity.
The exact certificate reports
\(\det(I-A)=21996\) and \(\det A=46798\pmod{65521}\).

By (2), these are literally the same matrices and bounds at
every lifted base. They need no new interval eigenvalue computation.
The fixed positive lifted row masses change the smooth parameter
family away from the base, which the parameterized theorem permits.

## 3. Vary all actual matrix entries and realize a valid start

Apply the self-contained
[cycle-persistence and transversality theorem](../../general/cycle_persistence_transversality/PROOF.md)
with parameter \(M\in\mathbb R^{m\times6}\) and the marginals
\(r_m,c_0\) fixed. The nondegenerate six-period point continues
smoothly. The hyperbolic stable chart depends smoothly on the
parameter, and its current-coordinate projection is surjective
at the base. The ordinary parameter implicit-function theorem
therefore gives a chart point on the original **current direction
zero** slice for every sufficiently close actual matrix.

That point is \((u(M),0)\). Its previous direction realizes the
positive original auxiliary start
\(v(M)=e^{-u(M)}\), in the fixed reference gauge. The original
input matrix is this same \(M\); no further column rescaling
changes the parameter after the slice is imposed. The ten-state
trajectory approaches the continued six-cycle geometrically
along its stable manifold.

The matrix-output formula is smooth in its positive input and
in \(M\). At the lifted base its six phases are distinct by
the exact row-lift theorem. There are finitely many phase pairs,
so continuity, after decreasing the parameter neighborhood,
keeps all six limiting matrices distinct. Thus their phase
subsequences have distinct limits and the full matrix sequence
does not converge. This proves the open-neighborhood statement.
It does not claim an attracting cycle or that every nearby start
fails, and a generic realized start approaches rather than starts
exactly on the continued cycle.

## 4. Remove all proportional-row coincidences

The row-lift center is rational. Within any sufficiently small
positive rational box about it lying in \(\mathcal U_m\),
perturb only the first entry of each row by rational amounts.
Choose these amounts successively so that all ratios
\(M_{i0}/M_{i1}\) are distinct. At each stage only finitely
many rational values are excluded, while the allowed open
interval contains infinitely many rational choices. Every
row remains positive, and all entries remain rational.

If two positive rows were proportional, their first-to-second
entry ratios would agree. Hence the resulting matrix has
exactly \(m\) distinct proportional row classes. It lies in
\(\mathcal U_m\), so the fixed-marginal failure theorem applies.
This argument is existential, not a concrete newly certified
rational perturbation or an explicit radius. It shows that the
larger-row failure sets have full-dimensional open parts rather
than being confined to the duplicated-row locus.

For \(m=30,42,44,48\), the theorem therefore gives both the
explicit exact row-splitting six-cycle and analytically certified
nearby failures with all rows in distinct directions. It supplies
no example with fewer than 24 rows and does not settle the
18-by-6 target or any uniform-row-marginal version of it.
