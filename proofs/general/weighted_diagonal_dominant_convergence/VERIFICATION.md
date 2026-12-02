# Weighted diagonal-dominant convergence: semantic verification

The frozen specialized source is identified by
[`LEAN_SOURCE_MANIFEST.json`](../../../results/general/weighted_diagonal_dominant_convergence/LEAN_SOURCE_MANIFEST.json),
SHA `b1c251027c1e561726ef6180e0852e785e7c42f99f31a9d76761cdef050e2f17`.
It contains 17 new bodies, 1,915 lines, the complete 28-module custom
dependency closure, 34 actual import edges and 45 named printed tops.
All 41 frozen source/input/driver files and 1,009 prior reference entries
with overlap remain unchanged. This verification note is separate from
the frozen analytic report and does not alter that historical packet.

The final statements accept any nonempty finite label type, arbitrary
positive real probability weights `c`, `b >= 0`, common original total
`C > 0`, and every positive original auxiliary. The literal original
kernel is `H i j = c j + b * delta i j`; both original targets are
`C * c`. No scalar-limit, work, energy, entry, compactness, velocity,
inverse, future-tail or rank assumption appears in the original top.
Singletons and `b = 0` are included by the same proof.

The principal actual-history and original statements are
[`weighted_history_profile_converges`](../../../lean/general/weighted_diagonal_dominant_convergence/WeightedConvergence.lean),
[`weighted_all_pairs_attracted`](../../../lean/general/weighted_diagonal_dominant_convergence/WeightedAllPairs.lean),
and [`weighted_original_limit` / `weighted_original_converges`](../../../lean/general/weighted_diagonal_dominant_convergence/WeightedOriginal.lean).
The original limit is exactly `C*c_i*H_ij/(1+b)`. Its positive factors
are `C*c_i/(1+b)` and ones, and both prescribed original margins are
proved. The intermediate history theorem's positive recurrence is
constructed by the final original client through the existing actual
`original_has_recurrence` and `R1_original`; it is not a supplied
dynamical premise in the final theorem.

The finite sum and derivative layers match the mathematics as follows:

| Sources | Actual content |
| --- | --- |
| `WeightedParameters`, `WeightedFiniteSums` | Fixed target-weight means, literal positive kernel, full-pair variance, arbitrary-position Gram Cauchy and strict log-Jensen equality. |
| `WeightedResponse` | Actual reciprocal row factors, transpose column denominator, exact common-`C` cancellation, probability marginal `mu=c*rho`, and `mean_c rho=1`. |
| `WeightedSqrtResponse` | The literal all-real square-root response derivative, exact completed-square comparison, positive derivative, strict monotonicity and both endpoint orders of its squared-gap bound. |
| `WeightedFiniteTrace`, `WeightedFiniteLoss`, `WeightedContinuity` | Complete finite loss, nonnegativity, its unique zero `(ones,ones)`, and continuity at positive pairs. No global continuity of zero-safe logarithms is assumed. |
| `WeightedHistory`, `WeightedStorageLower`, `WeightedTrace` | Canonical previous row reciprocals, literal positive delayed trace, sharp `log(1+b)` lower bound and the full exact signed drift. |
| `WeightedCompact`, `WeightedConvergence` | A derived positive tail after two produced outputs, vanishing actual loss, compact unique-cluster completion, and whole-history profile convergence. |
| `WeightedAllPairs`, `WeightedOriginal` | Exact positive-history realization of every real anchored pair, followed by the same original input, total and auxiliary reconstruction with both margins. |
| `WeightedGauge`, `WeightedSymmetricClients`, `WeightedRank` | Whole-cone exact gauges, heterogeneous and uniform parameter clients, positive factors, both original margins and derived full ordinary rank. |

The actual row factor is `C*c_i/(H*x)_i`. The unweighted reciprocal
row vector alone is never substituted for that factor. The matrix is
generally nonsymmetric, and the literal transpose in its column
denominator is retained. Every mean and entropy uses the fixed target
weights `c`, including the exact entropy `-mean_c(log rho)`.

Code uses `bare n = Q(n+1)^2/Q n`. Its `p n`, `z n`, and `Gamma n`
are the paper's indices `n+2`. The first compact bound for `p` holds
for all `n >= 0`; the compact bound for `z` is applied only to `z(n+1)`,
after both participating outputs have been produced. The trace proof
retains exactly the same positive `W*Z` in its old and next traces:

    Gamma(n+1) - Gamma(n) = -finiteLoss(p(n), z(n)).

Together with the derived lower bound this gives loss tending to zero.
Strict log-Jensen equality and the actual monotone square-root response
prove that this loss has only the zero `(ones,ones)`. The auxiliary
pair is handled by local continuity at its positive compact cluster
points; no autonomous auxiliary state-map premise is introduced.

The gauge theorem uses `Hprime = diag(d)*H*diag(e)` on the entire
positive cone and the exact recurrence conjugacy `U_n=e*Q_n`. Every
original start has the honest transformed seeds `e/v,e`. It converges
to the same numerical limit matrix, with positive factors
`C*c_i/((1+b)*d_i)` and `1/e_j` of that same original `Hprime`.
The heterogeneous symmetric client uses `c_i` proportional to
`1/beta_i`, and the uniform client uses weighted parameter
`b_uniform/card(I)`. Their target restrictions are explicit. Full
ordinary rank for positive parameters follows from an explicit inverse;
it is not used to assert convergence of other full-rank kernels.

All three full mathematical and installed-API route gates closed before
any new Lean code. The frozen route's spelling
`Real.strictConcaveOn_log_Ioi` is a namespace typo: the installed
declaration is the global `strictConcaveOn_log_Ioi`, with exactly the
reviewed signature and positive domain. Actual Lean uses that declaration;
the parent acknowledged the spelling correction before use. Splitting
the finite trace and continuity modules and the additional root-owned
storage helper follow the already reviewed proof; neither changes its
mathematical scope or adds a final premise.

Every new body has passed incremental kernel checks. The author's
unchanged canonical whole-28 build from an
empty project cache passed on 2026-11-17, 09:34:55.757827 through
09:36:40.193639 UTC, actual exit 0 consumed. It verified all 41 main and
copied source pins, 28 ordered zero compiler exits/nonempty objects,
67 distinct allowed axiom reports and all 45 named tops exactly
`propext`, `Classical.choice`, `Quot.sound`.

All full independent source gates are saved. The parent's separate
whole-28 empty-cache rebuild passed from 09:39:20.017589 through
09:41:04.765706 UTC, actual exit 0 consumed by its owner. Independent
reconciliation rechecks both actual private compiler ledgers, all main
and both private source pins, all 28 objects and every raw report.
Both logs and every compiled object are byte-identical. The
[complete final gates](../../../results/general/weighted_diagonal_dominant_convergence/AGENT3_FINAL_GATES.json)
and [formal report](../../../results/general/weighted_diagonal_dominant_convergence/FORMAL_REPORT.md)
record the closed certification. No numerical, solver or analytic-document
assertion is trusted as a Lean premise. Unrestricted positive-kernel
convergence remains outside this family.
