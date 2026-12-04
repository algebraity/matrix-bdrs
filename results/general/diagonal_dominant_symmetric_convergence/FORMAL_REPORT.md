# Uniform diagonal-dominant convergence: specialized formal client

Status: COMPLETE Lean certification through the shared weighted-family
closure. The original 16-file analytic packet and its [report](REPORT.md)
are unchanged. This separate report identifies the actual specialized
uniform theorem and both independent cold-build gates.

For any nonempty finite dimension `N`, every `b>=0`, every common
original total `C>0` and every positive original auxiliary, the literal
original kernel `K=J+bI` at both targets `C/N` converges to

    Mstar_ij=C*K_ij/[N*(N+b)].

The factors `C/[N*(N+b)]` and ones are positive, and both prescribed
original margins are proved. Every positive cumulative pair is covered.
There is no work, energy, entry, scalar-limit, velocity or future-tail
premise. Singletons and `b=0` are included; ordinary full rank is
derived for `b>0`.

The actual Lean client
[`uniform_original_limit`](../../../lean/general/weighted_diagonal_dominant_convergence/WeightedSymmetricClients.lean)
uses the exact probability weights `c_i=1/N` and weighted parameter
`b_weighted=b/N`. Its kernel is `K/N`, and the proved positive row
gauge recovers the same original `K` and auxiliary. The companion
`uniform_limit_positive_factors` and `uniform_kernel_rank` establish
the stated factors and rank without an analytic-paper premise.

The shared immutable
[source manifest](../weighted_diagonal_dominant_convergence/LEAN_SOURCE_MANIFEST.json)
is `287c14766e1c38a1417dfba369da52e84d3ce07a305faa88f9e4d9b34d0613be`:
17 new bodies / 1,915 lines, complete 28-module closure, 41 pinned files,
34 import edges and 45 named tops. All full independent source gates
and two separate unchanged-canonical builds from empty project caches
PASS. Every module exits zero, every object is nonempty, all source
copies match, and all 45 tops use exactly `propext`, `Classical.choice`,
`Quot.sound`. Both logs and all 28 objects are byte-identical.

See the [shared formal report](../weighted_diagonal_dominant_convergence/FORMAL_REPORT.md),
[final gates](../weighted_diagonal_dominant_convergence/AGENT3_FINAL_GATES.json),
and [semantic verification](../../../proofs/general/weighted_diagonal_dominant_convergence/VERIFICATION.md).
This result does not assert independent arbitrary targets or convergence
for general positive matrices.
