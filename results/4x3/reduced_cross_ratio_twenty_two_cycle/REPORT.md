# An attracting 4×3 counterexample with period twenty-two

The original BDRS matrix sequence enters an attracting cycle of least period twenty-two after its first update. The positive input has largest cross-ratio approximately $2^{157.818932}$, about 89.4 decimal orders below the earlier 4×3 twenty-two-cycle certificate in [attracting_twenty_two_cycle](../attracting_twenty_two_cycle/certificate.json). Lean proves the exact inequalities $2^{157}<R<2^{158}$, all twenty-two matrix phases distinct, and nonconvergence. The derivative of the normalized twenty-two-step return has complex spectral radius below $0.891$. The attraction theorem binds these results to the same shooting root and the same original BDRS input. [Counterexample](../../../lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeCounterexample.lean) · [Attraction](../../../lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeStability.lean)

The exact matrix and auxiliary start are $M_{ij}=K_{ij}q_{0,j}$ and $v_j=q_{0,j}/q_{-1,j}$, where $q_0,q_{-1}$ are consecutive positive phase directions at the certified root. The last coordinate of each direction is one. The point certificate stores the rational kernel and both probability marginals, along with a relative enclosure of radius $10^{-30}$ for this pair. The oscillation is macroscopic: in the literal replay the $L^1$ row-marginal error ranges from about $0.055$ to $0.324$ over the twenty-two phases. [Exact data](stronger_attraction/certificate.json) · [Replay](stronger_attraction/literal.json)

Lean also proves an explicit basin. On the closed ball of radius $10^{-10}$ around the root in the rational chart of the attraction proof, the twenty-two-step return maps the ball into itself and is $999/1000$-Lipschitz. The rational centre of the certificate lies in this ball, so the positive input with exact rational entries built from that centre also fails to converge, with twenty-two distinct limit phases. [Basin](../../../lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeBasin.lean) · [Rational start](../../../lean/4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeRationalStart.lean)

A larger ball, of radius $1/100$ in the same chart, is proved to lie in the basin by Taylor models of degree nine, but those checks use `native_decide` and so do not meet the standard of the other results here. [Lean verification note](../../../lean/4x3/reduced_cross_ratio_twenty_two_cycle/VERIFICATION.md) · [Interval replay](stronger_attraction/interval_taylor_basin.json)

## Verification record

| Item | Record |
| --- | --- |
| Shape and period | 4×3, least period twenty-two |
| Point certificate | Generated at 01:21:17–01:21:18 UTC on 2026-12-04 by the shared projective-state certifier at 210 digits, with mpmath 1.4.1, after four numerical refinement iterations |
| Fixed-input shooting problem | 44 real phase coordinates and 44 update equations, with two free coordinates for each of twenty-two directions |
| Point certificate replays | 200-digit directed interval arithmetic, direct quotient and posterior derivative computations, all 231 phase pairs separated |
| Return certificate | Exact rational similarity basis and 200-digit directed interval replay; return contraction at most $111250000001/125000000000\approx0.89$ |
| Lean proof | Kernel-checked arithmetic tables, analytic root realization, contrast, local attraction, an explicit invariant ball, and a rational start |

The shooting proof certifies the periodic root without a numerical premise. The attraction proof assembles the twenty-two-step derivative from one-step derivatives. Exact integer products and a rational change of coordinates bound its induced row-sum norm in that chart by $8901/10000$. A neighborhood is invariant and $891/1000$-Lipschitz for the twenty-two-step return in the chart. The search that produced the rational candidate is not recorded in this directory; [lowest_found](lowest_found) holds a second interval-certified twenty-two-cycle with a slightly lower cross-ratio, about $2^{157.813}$, but a return contraction bound of only about $0.999998$; the Lean proof does not use it.

Replay the certificate independently of Lean with `bash code/4x3/reduced_cross_ratio_twenty_two_cycle/check.sh` from the repository root.
