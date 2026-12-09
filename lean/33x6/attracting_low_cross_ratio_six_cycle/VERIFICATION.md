# Lean verification of the 33×6 six-cycle with cross-ratio below 2^48

The generated phase data use the exact rational kernel and probability marginals from the [state certificate](../../../results/33x6/attracting_low_cross_ratio_six_cycle/interval_certificate.json) in a normalized 30-coordinate multiple-shooting model, with five free coordinates for each of the six phases. Integer checks justify the posterior rounding, the Newton preconditioner and the phase gaps. The root module applies the shared shooting theorem to obtain an exact real root within $10^{-40}$ of the rational centre in every relative coordinate. The physical realization module identifies the shooting equations with actual positive BDRS updates. [Data](ThirtyThreeSixData.lean) · [Integer checks](ThirtyThreeSixIntegerChecks.lean) · [Preconditioner defect](ThirtyThreeSixDefect.lean) · [Root](ThirtyThreeSixRoot.lean) · [Physical realization](ThirtyThreeSixPhysical.lean)

The theorem `thirty_three_by_six_period_six_counterexample` proves that a positive original matrix input and auxiliary start produce six distinct matrix phases, least tail period six from iteration one, and nonconvergence. Its predicate `IsThirtyThreeSixCounterexample` includes the cross-ratio inequalities on the original input matrix: every cross-ratio is below $2^{48}$, and the one formed by rows 20 and 15 and columns 2 and 5 (zero-based indices 19, 14, 1, 4) is above $2^{47}$. The upper bound is checked by the kernel in a reduced form. For every ordered column pair $(j, l)$ the data name a row `maxRow j l` with the largest ratio $K_{ij}/K_{il}$ and a row `minRow j l` with the smallest one. The kernel checks these 2,376 inequalities and the 36 cross-ratios of the extreme rows, and a short argument in natural numbers combines them into the bound for all 39,204 row and column choices. The bounds pass through the input column scaling in the realization proof. [Counterexample](ThirtyThreeSixCounterexample.lean) · [Cross-ratio bounds](ThirtyThreeSixContrast.lean)

The theorem `attracting_six_cycle` uses the same shooting root for the matrix counterexample and for the attracting cycle of normalized states. It identifies the strict derivative of the normalized six-step return and proves that its complex spectral radius is below $792/1000$. It also identifies a neighbourhood in which the rationally reparameterized return agrees with the original positive state update. The rational chart consists of real eigenvectors and the real and imaginary parts of complex eigenvector pairs of the approximating return matrix. In this chart, exact integer checks bound the row-sum norm of the approximating six-step derivative product by $0.791079$; adding the transported rounding and linearization errors gives at most $7911/10000$. The numerical spectral radius of the return is $0.79108$, so this bound is essentially sharp. On an invariant closed ball in the chart the six-step return is $792/1000$-Lipschitz, and the normalized BDRS states converge to the corresponding phase under successive six-step returns. [Return data](ThirtyThreeSixReturnData.lean) · [Derivative](ThirtyThreeSixReturn.lean) · [Return bounds](ThirtyThreeSixReturnBounds.lean) · [Attraction](ThirtyThreeSixStability.lean)

The theorem `thirty_three_by_six_counterexample_for_every_m_ge_thirty_three_n_ge_six` restates the counterexample as the shape-independent predicate `IsPeriodicCounterexample 6` and applies the general row and column lifts. [Lifts](ThirtyThreeSixLifts.lean) · [General lifts](../../mxn/counterexample_lifts/CounterexampleLifts.lean)

The theorem `thirty_three_by_six_attracting` restates the attraction in the shape-independent predicate `BDRS.Attracting.IsDistinctAttractingCounterexample`. That predicate is stated for the normalized log state map of the input matrix and for the run read from `bdrsStep`. The theorem transfers the chart bound $7911/10000$ to the exponential bound $\|D^k\| \le C(7911/10000)^k$ on the derivative of the six-step state map, and it records the cross-ratio bounds. The transfer follows the 4×3 proof, with the coordinate maps written for any number of columns. [Transfer](ThirtyThreeSixAttracting.lean)

`ThirtyThreeSixTheorem.lean` collects the results:

- `thirty_three_by_six_theorem` gives, for one input $(M, r, c, v)$ of shape 33×6, `IsThirtyThreeSixCounterexample`. It also shows that the normalized log states are periodic from the start with least period 6, that the cycle is attracting with 6 pairwise distinct phases, and that every multiplier of the derivative of $G^6$ has modulus at most $7911/10000 < 0.792$ (`cycleRadius`). Finally it gives $2^{47} <$ `largestCrossRatio M` $< 2^{48}$.
- `thirty_three_by_six_attracting_every_shape` lifts the attracting counterexample, with the same period, rate and cross-ratio bounds, to every shape with at least 33 rows and 6 columns.
- `thirty_three_by_six_open_failure` gives, at every such shape, an open set of data that meets the data set in positive measure. On that set every cross-ratio is below $2^{48}$, and the BDRS matrices approach six distinct, continuously varying limits and do not converge.

The meaning of the shape-independent predicates is explained in the [attracting-lifts verification note](../../mxn/attracting_lifts/VERIFICATION.md).

A second 33×6 cycle, of saddle type and with largest cross-ratio $2^{47.385}$, was certified in the same session ([report](../../../results/33x6/low_cross_ratio_six_cycle/REPORT.md)). It is not attracting and is not formalized here.

## Checking

Run the proof build and the independent directed-interval replay from the repository root.

    bash code/33x6/attracting_low_cross_ratio_six_cycle/check_lean.sh
    bash code/33x6/attracting_low_cross_ratio_six_cycle/check.sh

Regenerate the exact Lean data modules from the frozen certificate. The shooting data are exported again in a temporary directory, which takes a few minutes.

    python3 code/33x6/attracting_low_cross_ratio_six_cycle/generate_lean.py

On 2026-12-08, from 23:25 to 23:33 UTC, the proof author used Lean 4.35.0 to rebuild all 67 modules in the proof's dependency chain into an empty build directory with `check_lean.sh`. Modules were checked one at a time, with a peak of 5.2 GB. `thirty_three_by_six_theorem`, `thirty_three_by_six_attracting_every_shape`, `thirty_three_by_six_open_failure`, `thirty_three_by_six_period_six_counterexample`, `attracting_six_cycle` and `thirty_three_by_six_counterexample_for_every_m_ge_thirty_three_n_ge_six` list `propext`, `Classical.choice`, and `Quot.sound` as their axiom dependencies. No module uses `sorry` or `native_decide`.

## Independent rebuild

On 2026-12-09, Codex ran `check_lean.sh` on a clean snapshot of commit `b5c1dc5589bff685e3fb14c97de928cdd57da532` with Lean 4.35.0 and the pinned Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. The build ran from 02:05:46 to 02:13:13 UTC and exited with status 0. It compiled all 67 repository modules (48 shared and 19 case-specific) one at a time into an empty build directory with `BDRS_GENERIC_BUILD` unset. Peak resident memory was 4.93 GiB in `ThirtyThreeSixDefectChecks.lean`.

All 129 printed axiom lists contained only `propext`, `Classical.choice` and `Quot.sound`. The three main theorems depend on all three. A scan of the 67 Lean sources found no `sorry`, `admit`, `native_decide` or new axiom declarations. `leanchecker` also replayed `ThirtyThreeSixTheorem` and `ThirtyThreeSixLifts` against the freshly rebuilt imports successfully.

Regeneration from the frozen certificate reproduced all three generated Lean files byte for byte. The direct and posterior interval replays and the stability check passed. An exact rational check of all 39,204 ordered cross-ratios confirmed that the maximum lies strictly between $2^{47}$ and $2^{48}$.
