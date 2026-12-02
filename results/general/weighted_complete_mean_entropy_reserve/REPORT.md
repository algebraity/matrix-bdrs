# A whole-history column-entropy budget for the weighted complete-mean family

For every finite positive probability vector `c`, every `b>=0`, and

    H_ij=c_j+b*1_(i=j), original r=original column target=C*c,

the literal delayed storage pays at least `alpha=min(c)` times the
actual column KL at every honest step. Every positive cumulative pair
and every original positive auxiliary is covered, for ANY original
common total `C>0`. The whole actual column KL sum and the sum of
squared centered log-force increments are finite.

This strengthens the quantitative work bound for an
[already closed global convergence family](../weighted_diagonal_dominant_convergence/FORMAL_REPORT.md).
The new entropy-budget statement is analytic; its specialized Lean
verification is pending. No new kernel family or arbitrary mixed-clock
entropy comparison is asserted.

## Exact finite and actual-history conclusions

The [complete proof](../../../proofs/general/weighted_complete_mean_entropy_reserve/PROOF.md)
has five sections and229 lines. For the SAME fixed weights and actual
intermediate marginal `mu=c*rho`, put

    G=exp(E_c log rho), K=KL(c||mu)=-E_c log rho.

Its finite all-positive-prior inequality is

    A/B>=alpha+(1-alpha)*G>=G^(1-alpha).

The old and next traces retain their IDENTICAL positive raw factor.
Thus for `Q_(n+1)=S_H(Q_n^2/Q_(n-1))` and the canonical storage
from the weighted proof, every `n>=2` satisfies

    Gamma_n-Gamma_(n+1)>=alpha*K_n,
    Gamma_n>=log(1+b),
    alpha*sum_(n=2)^T K_n<=Gamma_2-log(1+b).

Here `K_n` uses the intermediate marginal at the actual bare input
`x_n=Q_n^2/Q_(n-1)`. It is not the already column-normalized output
whose columns equal the target. The first actual cost `K1` is finite
for each positive start and may be added; it is not assigned a
data-uniform bound.

Only after TWO produced outputs, `n>=3`, there is also the explicit
data-only allowance, with `B0=1+b/alpha`:

    sum_(n>=3) K_n
      <=[2*log B0+log((b+B0)/(1+b))]/alpha.

The exact mean-log-velocity increment is `E_c log R_next-E_c log R=K`.
It therefore has finite total increase. The proof also bounds the SAME
actual `rho` above and below and pays
`sum ||Pi log rho_n||^2`, equivalently the squared actual centered
velocity increments. It does not claim absolute summability of
centered velocities or componentwise raw-velocity limits.

## Fixed targets, original scales and scope

The elementary new ingredient is weighted AMGM of the positive
monomials in `(E_c y)^2-alpha*E_c(y^2)`. Their exponents sum exactly
to `2*c_i`, for arbitrary real positive weights. It refines the SAME
full-marginal square-root gap. No replicated labels or endpoint
component entropy replaces the evolving physical marginal.

The original intermediate marginal divided by `C` is exactly `mu_n`.
For equal-mass unnormalized relative entropy the cost is `C*K_n`.
Exact positive row/column gauges inherit the budget through the
existing BOTH-seed conjugacy and identical intermediate coupling.
Neither the original matrix nor its auxiliary is reset.

One label has zero entropy and centered force. At `b=0`, the model-only
tail allowance is zero, consistently with the ordinary response's
constant direction after its produced prefix.

For uniform THREE labels this pays the positive complete-mean baseline
at ALL inputs with `A/B>=(1+2G)/3>=G^(2/3)`. The entropy of a positive
partition mixture is a different function; it cannot be replaced by
this baseline's entropy. Arbitrary third-clock interactions, general
signed logmean transport and force-cell switching work remain open.

## Review and verification

Root, Agent3 and Agent4 independently read and checked the complete
proof and its actual weighted-history dependency. The
[final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json),
[public/private equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[direct dependency record](DIRECT_DEPENDENCIES.json),
[verification note](VERIFICATION.md) and
[source manifest](ANALYTIC_SOURCE_MANIFEST.json)
preserve the exact sources and receipts.

No period, solver, CAS, coefficient program, numerical radius,
interval job, trajectory or compiler run belongs to this result.
Precision and solver-variable/assertion counts are inapplicable.
Earlier analytic and formal packets and README are unchanged.
The unrestricted positive3x3/3xn/mx3 goal remains active.
