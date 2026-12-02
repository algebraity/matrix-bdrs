# Global convergence for 1*c^T+bI at matching margins

The [complete analytic proof](../../../proofs/general/weighted_diagonal_dominant_convergence/PROOF.md)
establishes convergence in every finite dimension for

    H_ij=c_j+b*1_(i=j), c_i>0, sum c_i=1, b>=0,

at BOTH original target vectors C*c, for every C>0 and every positive
original auxiliary. Every positive cumulative pair is covered. The
SAME original matrix tends to

    Mstar_ij=C*c_i*H_ij/(1+b),

with explicit positive factors and BOTH original margins C*c. For
nonuniform c the kernel is generally nonsymmetric; for b>0 it has
full ordinary rank. The rank-one and singleton endpoints are included.

The proof uses the literal transpose H^T and actual row factor
c*wtilde. The current marginal mu and its fixed-target ratio
rho=mu/c remain distinct. A complete weighted finite inequality pays
the exact delayed-trace loss after the IDENTICAL raw factor WZ
cancels. The resulting storage has lower bound log(1+b); the actual
two-output prefix supplies a positive compact tail. Its unique zero
loss then gives all-time convergence without a supplied work, entry,
velocity, local-basin or future-tail premise.

Exact positive row/column gauges preserve the SAME-original conclusion.
The proof also derives the symmetric heterogeneous-diagonal case

    K=J+diag(beta_i), beta_i>0,
    c_i=(1/beta_i)/sum_j(1/beta_j), b=1/sum_j(1/beta_j),

at its matching original margins C*c. Its exact limit is
C*c_i*Kij*c_j/(1+b). Arbitrary other target vectors for that K are
not asserted. The earlier uniform J+bI theorem follows with c_i=1/N
and weighted b equal to the earlier parameter divided by N.

All three complete independent Root, Agent3 and Agent4 mathematical,
actual-history and original-input reviews have passed. Source hashes
and those full receipts are frozen in ANALYTIC_SOURCE_MANIFEST.json
and ANALYTIC_FINAL_GATES.json. The earlier16-file uniform core stays
byte-identical. No numerical, symbolic coefficient, interval, solver,
control, orbit or compiler experiment was used for this result.

Specialized Lean certification is PENDING. General positive3x3/3xn/mx3,
interior chiral circulants and arbitrary independent targets remain
open beyond their separately established classes. No nonconvergence
example is claimed.
