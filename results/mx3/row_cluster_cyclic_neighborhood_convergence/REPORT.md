# Open convergence regions with arbitrarily many rows and three columns

For every fixed finite row set partitioned into three nonempty groups,
there is a joint positive convergence neighborhood of the corresponding
row lift of the nonnegative cyclic matrix `I+P`. Nearby matrix rows may
vary independently. Every positive cumulative starting pair and every
original positive auxiliary is covered, with positive factors of the
SAME input and BOTH original prescribed marginals.

The [complete proof](../../../proofs/mx3/row_cluster_cyclic_neighborhood_convergence/PROOF.md)
has eight sections and342lines. Agent2, Agent3 and Agent4 each completed
a full independent mathematical, actual-history and original-target
review. All three reviews pass. This is an analytic theorem; specialized
Lean verification and an evaluated neighborhood radius are not claimed.

## Exact parameter and target scope

Let `g:I->{0,1,2}` be a surjection, with cyclic column labels. Define

    Kstar_ij=1 when j=g(i) or j=g(i)+1, otherwise0.

Choose positive base row masses `rstar_i` whose sum in EACH group is1;
the base column target is `(1,1,1)`. There is an ambient OPEN set U
containing `(Kstar,rstar,ones)` such that every positive physical triple
`(K,r,c)` in U with equal target totals has whole all-start convergence.
Its matrix and target perturbations need not preserve row equality or
cyclic symmetry.

At ANY original common total C>0 the sufficient condition is

    sum r=sum c=C, (K,3r/C,3c/C) in U.

The same normalization of BOTH targets cancels from the profile response.
The final matrix theorem uses the original r,c directly. The neighborhood
may depend on the fixed row set, grouping and base row masses.

Uniform individual row targets fit this base when all three groups have
the same cardinality. In particular, for every k>=1 take three groups of
k rows and `rstar_i=1/k`. This gives open convergence families of
`3k-by-3` positive matrices at uniform original row and column marginals.
Other groupings use the stated positive base row masses.

## The new response reduction and actual global entry

After a positive row gauge, each nearby row has a unit entry at its
group label, a forward coefficient near1 and a bounded reverse entry.
Replace only its forward coefficient by1 at a single positive input.
For nominal row denominators m_i set

    W_a=sum_(g(i)=a) r_i/m_i,
    pbar_a=[sum_(g(i)=a) p_i*r_i/m_i]/W_a.

These actual positive row weights define a three-row kernel H(z) with
unit diagonal/forward entries and reverse coefficients in `[0,1/2]`.
The grouped column-denominator identity is EXACT at that input, with
row targets `R_a=sum_(g(i)=a) r_i` and the original column targets.
H(z) can vary with z. The proof uses its uniform one-output estimates
and retains the original rectangular recurrence throughout.

The independent forward and target errors have total log range below
`4/1023+4/63<1/8`. The selected high output therefore derives its true
bare-input label and strict arm shortening. The complete actual
switch/reset/concavity argument gives one compact tail box, uniformly
over these perturbations and all positive starts. It supplies actual
eventual entry, with no uniform entry time or arbitrary-box self-map
assumption.

At the nonnegative base, grouping the row masses makes its column map
exactly the known `I+P` map at every positive input. The existing
[analytic endpoint theorem](../../../proofs/3x3/symmetric_complement_convergence/PROOF.md)
includes `J-I`, whose ordinary response is identical by row permutation.
It supplies ALL-pair base attraction. The direct anchored derivative
is `I/4`; a weighted pair norm gives `7/8` contraction of the
linearization. Positive local denominators yield a robust closed-ball
Banach basin even though the base kernel has zeros.

Every point of the fixed compact tail box has a FINITE base iterate
inside that basin. Joint continuity and a finite subcover give one
parameter neighborhood. Each actual nearby positive history enters
the box and then the derived local basin, proving whole convergence.
No infinite-time continuity or autonomous effective trajectory is used.

## Original factors and verification

For the SAME original positive K and its original auxiliary, let b>0
be the limiting column, anchored at column2. The original matrix limit is

    left_i=r_i/(Kb)_i, right_j=b_j,
    Mstar_ij=left_i*Kij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

Positive diagonal row/column gauges preserve this result through the
actual arbitrary-pair conjugacy, including both canonical seeds.

The [final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json),
[public/private equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[verification note](VERIFICATION.md) and
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) bind the complete proof,
all three independent reviews and the unchanged direct dependencies.
The proof builds on the [three-row neighborhood mechanism](../../3x3/cyclic_boundary_neighborhood_convergence/REPORT.md)
and rederives the extra rectangular and input-dependent steps in full.

No solver, period query, numerical trajectory, interval/CAS, parameter
evaluation or compiler run belongs to this theorem. It is a convergence
theorem for the stated neighborhoods, including aperiodic histories.
Unrestricted positive3x3/3xn/mx3 convergence and general signed-work
absorption remain open. Earlier sources and README are preserved.
