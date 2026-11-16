# Searches for small matrices with both marginals uniform

Root, **2026-11-16T10:32:22.471602+00:00**. Two 150-digit continuation paths are active, starting from the compact9×6 and compact12×5 six-cycles and targeting exactly uniform row marginals while preserving uniform column marginals. Neither has a certified endpoint. These searches do not change the established nonuniform-row point theorems or imply any exclusion for uniform rows.

The [driver](../../../code/general/uniform_row_mass_continuation.py) embeds a source m×n in m×(n+1) by splitting its final column and column mass into equal halves. That computational pair remains identical. Row log ratios are externally prescribed as (1-t) times their source values, so t=1 has exactly r_i=1/m. All m(n-1) physical kernel ratios remain free, while the inherited Jacobian is projected onto only the state/kernel columns. Exact duplicate-pair compression removes the two dummy state directions at the candidate stage, then the original m×n state is recorrected at fixed positive rational K and exact uniform r/c.

| Actual target | Computational embedding | Guidance variables | Return equations |
| --- | --- | --- | --- |
| 9×6 | 9×7 | 57 | 12 |
| 12×5 | 12×6 | 58 | 10 |

The [independent raw Jacobian replay](ROOT_JACOBIAN_REPLAY.json) passed **10:10:59.562691–10:11:01.263255 UTC**: 1,264 derivative entries at 150 digits, maximum absolute difference below 6×10^-149. Agent4 also independently audited the full evaluator, exact embedding, locked row ratios and endpoint compression. The [runtime metadata delta](RUNTIME_METADATA_DELTA.json) records that the launched driver differs from the audited version only by an additional inherited evaluator hash in the trace header; the evaluator AST is identical. Launched driver SHA256 is `c50466bfbed11450e2a75e8a206a9da8e56b9317935e324ca8f98143fa174502`.

Each path allows 300 attempted continuation steps, eighty corrector iterations per step, a 10^-100 guidance residual threshold and separation of all six approximate phases. Every emitted candidate must pass both independent 250-digit directed interval methods, exact physical-data checks and the valid-original-start proof before being called a counterexample. There is no SMT solver, assertion count or new certified parameter box here. Raw traces stay under ignored `.work`; progress is timestamped in the universal record.

A separate [fully reviewed analytic corollary](../../mx5/uniform_marginal_eventual_failure/REPORT.md) gives uniform-marginal five-column failure for every sufficiently large row count and at an explicit 52-digit count. The [compressed source copies](../compact_uniform_replication/REPORT.md) have exact multiplicities and literal least-six tails. These theorems do not certify either of the two fixed-small-size guidance paths in this report; the eventual threshold and nonlinear Lean proof remain pending.
