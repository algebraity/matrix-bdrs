# Global convergence for weighted diagonal-complement kernels

The [complete analytic proof](../../../proofs/general/weighted_diagonal_complement_convergence/PROOF.md)
establishes convergence in EVERY finite nonempty dimension for

    H_ij=c_j-a*1_(i=j), c_i>0, sum c_i=1, 0<=a<min_i c_i,

at BOTH original target vectors C*c, for EVERY C>0, positive original
auxiliary and positive initial cumulative pair. The whole SAME-original
matrix sequence tends to

    Mstar_ij=C*c_i*H_ij/(1-a),

with positive factors C*c_i/(1-a) and ones, and BOTH margins C*c.
The rank-one endpoint is included. Every a>0 has full ordinary rank,
derived from an explicit inverse.

The new argument proves a universal bound for EVERY chosen coordinate
ratio and shows that all but one coordinates of every produced profile
lie within a factor4/3. A common small pair then synchronizes permanently.
Merging that equal pair preserves the SAME parameter a and adds its two
target weights. Dimension induction, an honest compact history tail and
a derived local basin give whole-time convergence. No period bound,
periodicity assumption, supplied entry or work budget is used.

Exact positive row/column gauges retain the original initialization and
both prescribed margins. The result also covers

    K=J-diag(beta_i), 0<beta_i<1,
    c_i=(1/beta_i)/sum_j(1/beta_j),

at BOTH matching targets C*c, with exact limit
C*c_i*Kij*c_j/(1-a), a=1/sum_j(1/beta_j). Uniform weights give every
strictly positive J-alpha I,0<=alpha<1, in every finite dimension.
Arbitrary other target vectors for these kernels are not asserted.

All THREE full independent Agent2, Agent3 and Agent4 mathematics,
actual-history, induction and SAME-original reviews passed on the
unchanged eight-section338-line proof. Exact source and receipt hashes
are frozen in ANALYTIC_SOURCE_MANIFEST.json and ANALYTIC_FINAL_GATES.json.
This is separate from the completed nonnegative-diagonal weighted family;
all its frozen sources remain unchanged.

Specialized Lean formalization is PENDING a complete actual-API route
and its independent reviews. General positive3x3/3xn/mx3 convergence
remains open. No numerical, solver, interval, orbit, coefficient program,
new compiler experiment or README change is part of this result.
