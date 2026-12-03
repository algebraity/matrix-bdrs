# A lower-cross-ratio attracting 5×4 counterexample

The original BDRS matrix sequence enters an attracting cycle of least period ten after its first update. The positive input has largest cross-ratio approximately $2^{234.495458}$, about 271 decimal orders below the team's earlier attracting 5×4 six-cycle. Lean proves the exact inequalities $2^{234}<R<2^{235}$, all ten matrix phases distinct, and nonconvergence. The derivative of the normalized ten-step return has complex spectral radius below $0.971$. The attraction theorem binds these results to the same shooting root and the same original BDRS input. [Counterexample](../../../lean/5x4/attracting_ten_cycle/RefinedFiveFourCounterexample.lean) · [Attraction](../../../lean/5x4/attracting_ten_cycle/RefinedFiveFourStability.lean)

The exact matrix and auxiliary start are $M_{ij}=K_{ij}q_{0,j}$ and $v_j=q_{0,j}/q_{-1,j}$, where $q_0,q_{-1}$ are consecutive positive phase directions at the certified root. The last coordinate of each direction is one. The point certificate stores the rational kernel and both probability marginals, along with a relative enclosure for this pair. The largest $L^1$ row-marginal error is approximately $7.02\times10^{-5}$ in the literal replay. [Exact data](interval_certificate.json) · [Replay](LITERAL_REPLAY.json)

## How the reduction was done

This refines the team's earlier attracting 5×4 six-cycle. The search first fixed the row and column winners for tropical cycle itineraries. With the winners fixed and normalized to have unit dominance gaps, the tropical update equations and the signed log cross-ratios are linear. An epigraph variable bounds every signed log cross-ratio, so minimizing it gives a lower-contrast seed for the chosen itinerary. [Team discovery](../attracting_six_cycle/REPORT.md)

The smooth search replaced the tropical maxima with log-sums and used multiple shooting to recover a cycle of the positive matrix model. Repeating phases in a run of common winners generated longer candidate itineraries. The search refined those seeds by minimizing the largest log cross-ratio subject to the shooting equations and a bound on the return multipliers. The best verified witness in this search had period ten. A final perturbation and continuation reduced its cross-ratio slightly and gave the exact rational model in this directory. [Numerical source](numerical_guidance.json) · [Rationalized source](rational_candidate.json)

## Verification record

| Item | Record |
| --- | --- |
| Shape and period | 5×4, least period ten |
| Refinement search | First logged solve at 15:38 UTC on 2026-12-03 and final rational candidate at 16:00 UTC. Tropical linear programming with HiGHS 1.12.0 and smooth multiple shooting with SLSQP, both through SciPy 1.18.1 |
| Final point certificate | Generated at 16:00:14–16:00:15 UTC by the shared projective-state certifier at 160 digits, with mpmath 1.4.1 |
| Fixed-input shooting problem | 30 real phase coordinates and 30 update equations, with three free coordinates for each of ten directions |
| Point certificate replays | 200-digit directed interval arithmetic, direct quotient and posterior derivative computations, all 45 phase pairs separated |
| Return certificate | Exact rational similarity data and 200-digit directed interval replay |
| Lean proof | Kernel-checked arithmetic tables, analytic root realization, contrast, and local attraction |

The shooting proof certifies the periodic root without a numerical premise. The attraction proof assembles the ten-step derivative from one-step derivatives. Exact integer products and a rational change of coordinates bound its induced row-sum norm in that chart by $1941/2000$. A neighborhood is invariant and $49/50$-Lipschitz for the ten-step return in the chart. [Lean verification and replay commands](../../../lean/5x4/attracting_ten_cycle/VERIFICATION.md)
