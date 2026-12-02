# Analytic verification and exact scope

The [canonical source](../../../proofs/general/rank_free_force_radial_transport_correction/PROOF.md)
is byte-identical to the complete before-use source
`848825a01136e2d9aff9a5587a00ecb512f26fd4503aea5f26674510e837c7ed`.
It has four sections and 169 lines. [Root](ROOT_ANALYTIC_AUDIT.json),
[Agent2](AGENT2_ANALYTIC_AUDIT.json) and
[Agent4](AGENT4_ANALYTIC_AUDIT.json) each completed a full independent
mathematical, actual-history and scope review. Their copied receipts
retain their original bytes and source provenance.

The direct input is the published
[rank-free actual work identity](../../../proofs/general/proximal_quiet_entry/EXACT_LOGMEAN_WORK.md),
with the [rank-free Fenchel construction](../../../proofs/general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md).
The first physical marginal is `p_2`. Both earlier marginal and output
bindings are present for every work index `n>=3`. No nonexistent initial
marginal, inverse of `grad Psi`, fabricated component predecessor or
replacement component target is used.

Semidefinite Cauchy proves minimality of `A=ff^T/J` among nonnegative
symmetric masses with `Ag=f`. The case `p=c` is defined explicitly;
neither continuity nor strict definiteness of `A` is assumed. The same
polarization proves its exact work law with unchanged losses
`Jeff(c,p_next)/2 + D_Psi(p_next,p_current)`, including the original
next-column weighting of the conditional KL.

The actual velocity relation and `(M_next-A_next)g_next=0` remove
every acceleration cross term from the correction. This proves the
displayed bounded endpoint equality directly, rather than inferring it
from PSD matrices or bounded total energy. The correction is nonnegative
and bounded by `B^2/4`; its endpoint difference has that same bound.
This is a signed cumulative estimate, not termwise absolute summability.

Only the stated component has been paid. The remaining rank-one mass
work retains actual power and entropy bindings. Replacing them by free
scalar sequences would be invalid. No sign, strict absorption, general
convergence, new family or invariant terminal is inferred. No existing
entropy loss is counted twice. Specialized formal verification is pending;
no code, mathematical evaluation, solver or compiler was used. Earlier
frozen packets and README remain unchanged.
