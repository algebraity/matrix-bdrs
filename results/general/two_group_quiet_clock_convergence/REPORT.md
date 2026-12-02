# Convergence from quiet changes within two fixed row groups

For every positive matrix, at ANY ordinary rank, a sufficiently quiet
finite block of within-group row-response changes forces whole original
BDRS convergence, when the original rows are partitioned into at most
two fixed groups. The complete proof has passed three independent full
mathematical and original-history reviews. Specialized Lean is pending.

This is a conditional theorem. The needed quiet block or information
average is not proved automatic, and the five-direction lower bound
remains OPEN.

Fix one row anchor l_G in each group G and keep the actual bare inputs
z_n=Q_n^2/Q_(n-1). Define

    ell_P(z)=(log[(K_i dot z)/(K_lG dot z)])_(G,i!=l_G),
    delta_P,n=||ell_P(z_(n+1))-ell_P(z_n)||_2.

There exist an integer H>=1 and eta>0, depending only on the fixed model
and partition, such that any actual H-step block after both cumulative
profiles are produced outputs, with every delta_P<=eta, forces whole
convergence. The constants are qualitative. In particular, vanishing
increments or even a zero subsequential average of their squares suffice.
Within-group ratio limits need not be supplied as an extra premise.

The proof uses exact compression on entire limiting forward orbits,
a derived original fixed point and open local basin, and a compact
finite-block argument. It covers all positive original starts, arbitrary
finite column count, unequal positive target shapes with any common total,
and aperiodic histories. The limiting matrix has positive scaling factors
of the SAME original input and BOTH prescribed margins.

The result also connects the clock defect to actual conditional
information. At bare input z write a=r/(Kz), p=z*(K^T a), and let
A_G^j(z) be the row distribution within group G given column j.
The actual group-column mass is p_G,j(z), summing to R_G=sum_G r_i.
The NEXT-weight quantity

    I_P(z,w)=sum_G sum_j p_G,j(w)*KL(A_G^j(w)||A_G^j(z))

obeys I_P(z,w)>=b_P*delta_P(z,w)^2 for a model-only b_P>0 when
a group has at least two rows. Explicit posterior floors and a softmax
Hessian bound prove this without a column-marginal floor. This quantity
is a part of the SAME full actual conditional information under the
KL chain rule, and supplies no additional independent entropy reserve.

Any remaining failure must have strictly positive lower averages of
both delta_P^2 and I_P. For THREE rows this applies to each of the three
pair-and-singleton partitions. For FOUR rows it applies to all SEVEN
two-group partitions: four triples with a singleton, and three pairs
of disjoint pairs. A common model-only H,eta can be chosen for this
finite list. Each partition must be excited somewhere in every H-block;
the exciting times need not coincide. In a pair-and-pair partition,
the two internal conditional distributions are binary.

The [complete seven-section,253-line proof](../../../proofs/general/two_group_quiet_clock_convergence/PROOF.md)
contains every compression, domain, basin, time-index and information
argument. The [final mathematical gates](FINAL_MATH_GATES.json),
[source equivalence record](PUBLIC_SOURCE_EQUIVALENCE.json),
[verification note](VERIFICATION.md) and
[manifest](ANALYTIC_SOURCE_MANIFEST.json) retain exact reviewed bytes.
It strengthens the premise of the
[asymptotic-group theorem](../row_clock_convergence_reductions/REPORT.md)
and extends the quiet-block mechanism beyond the four-row rank-three
null-vector case. Earlier frozen sources and README are unchanged.

Author and publication records give separate UTC times. No solver,
compiler, interval, numerical or mathematical program was run. Period,
variables/assertions, solver version and arithmetic precision are
inapplicable to this exact real proof. The universal at-most-four-row
convergence theorem and the two-group forced-energy estimate remain open.
