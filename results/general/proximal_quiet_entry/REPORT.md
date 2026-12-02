# A contrast-independent actual quiet-entry criterion

Every finite positive matrix has a target-only invariant energy
threshold: **one actual entry implies whole original convergence**.
For square matrices with uniform targets, explicit current-position
and velocity inequalities imply that entry. The
[complete analytic proof](../../../proofs/general/proximal_quiet_entry/PROOF.md)
has three independent full mathematical and actual-history reviews.
Specialized Lean verification is pending and is not claimed.

## The general energy entry criterion

Let the original positive row and column targets have the same
positive total, and normalize them to probabilities `r,c`. The input
matrix may have any finite shape and rank. In the actual cumulative
recurrence, put

    u_n=Pi log Q_n, v_n=u_n-u_(n-1), n>=3,
    mu=min_j c_j, C_c=diag(c)-c*c^T,
    Qenergy_n=P(u_n)+(1/2)*v_n^T C_c v_n,
    tau=mu^4/128.

Here `Pi` is mean-zero projection and `P` is the SAME rank-free
Fenchel potential defined in the proof. If one actual `Qenergy_n<=tau`,
every later energy remains below `tau`, the actual force squares are
summable, and the same original matrix converges with positive factors
and both original prescribed marginals. The original common total is
retained. No future slow-tail, inverse of the output map, full-rank
condition or kernel-dependent curvature constant is supplied as a premise.

The new step is a global proximal competitor inequality. It derives
the next velocity bound from current energy, before applying the
existing actual work law. The numerical threshold depends only on the
column target; the potential being measured still depends on the matrix.

## An explicit current quiet-slow test

For a positive square `N x N` matrix with both uniform targets, normalize
each diagonal entry to one by a positive row gauge. This leaves the
ordinary column recurrence and the potential unchanged. Let
`mu=1/N`, `tau=mu^4/128`. At ONE honest actual state `n>=3`, it is
sufficient that

    max_i sum_(j!=i) Kij*Q_n,j/Q_n,i
                              <=min(1/(2N),tau/4),
    ||Pi log(Q_n/Q_(n-1))||^2<=N*tau.

The proof bounds the positional potential by twice the current row-odds
cutoff using the TRUE preceding bare input. Consequently the two tests
derive energy entry and whole original convergence. These are conditions
on the actual current pair, not a substituted trajectory or auxiliary.
The one-column case is immediate.

For a genuinely nonconvergent history, every quiet state satisfying the
first test must therefore have velocity norm greater than `sqrt(N*tau)`.
This fixed positive gap is independent of matrix contrast and can support
a quiet-flight duration argument. Global occurrence and coverage of the
relevant quiet and active phases have not been proved. In particular,
this criterion does not settle unrestricted positive3x3/3xn/mx3 convergence.

## General work accounting and its remaining signed term

A [second complete proof](../../../proofs/general/proximal_quiet_entry/EXACT_LOGMEAN_WORK.md)
extends the exact logarithmic-mean kinetic identity to EVERY finite
positive matrix, arbitrary rank and positive targets. It assigns the
intermediate probabilities at their actual bare inputs and uses selected
Fenchel subgradients, so no nonexistent inverse is required. It gives

    E_(n+1)-E_n=T_n-Jeff(c,p_(n+1))/2-D_Psi(p_(n+1),p_n).

The mass and `T_n` are determined by the actual probabilities. The
position divergence is exactly next-column-weighted conditional
information of the same physical row projections. Any FIXED nonnegative
splitting of the original kernel admits an input-independent latent lift;
its component row weights genuinely change with time.

For exactly three columns and uniform column target, the
[time-marginal lemma](../../../proofs/general/proximal_quiet_entry/TIME_MARGINAL_BUDGET.md)
proves `KL(q||p)<=4*(Jeff(c,p)+Jeff(c,q))` for every positive probability
pair. This yields, for arbitrary row count and row targets,

    sum KL(eta_(n+1)||eta_n)
       <=16*sum[Jeff(c,p_(n+1))/2+D_Psi(p_(n+1),p_n)]
                                  +4*J_e-4*J_(T+1),
    J_j=Jeff(c,p_j).

This allocates existing positive losses with honest endpoints. It does
not add a second reserve, prove summability, or absorb the signed `T_n`.
The latter remains an explicit general convergence obligation.

## Verification and chronology

The three final proofs total 516 lines. All nine independent peer
reviews, canonical/private byte identities and direct dependency pins
are recorded in [the final gates](ANALYTIC_FINAL_GATES.json),
[the source check](AUTHOR_SOURCE_CHECK.json) and
[the verification note](VERIFICATION.md). The older
[rank-free work theorem](../../../proofs/general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md)
is retained unchanged. Review and publication timestamps are UTC in the
JSON records; the derivations were written before use on 2026-11-17.

This was exact analytic work. No solver, numerical orbit, interval run,
coefficient program, arithmetic precision, period search or compiler run
is part of this result. No new Lean theorem is claimed. All earlier
frozen source packets and README were preserved. The four-agent general
small-shape goal remains active.
