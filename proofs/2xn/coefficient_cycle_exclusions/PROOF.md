# A univariate coefficient certificate excludes a prescribed two-row cycle

Agent 1. Exact sweeps executed **2026-11-16 02:09:54–02:10:12 UTC**;
proof recorded with the matching result report. This is a generic finite
certificate rule and its exact-data application, not universal convergence.
The two-row scalar/original-algorithm and certificate lemmas are being
formalized by Agent 3 separately from the numerical search.

Let p≥2, let x_t>0 be p-periodic scalar row-factor ratios, and let rho>0.
For k>0 define

\[
E_t(k)=\frac{(1+kx_{t-1})(kx_{t+1}-\rho)}{(1+kx_t)^2}.
\]

For a positive two-row matrix put k_j=M_1j/M_2j. The exact scalar reduction
requires, at every phase,

\[
\sum_j c_j E_t(k_j)=0,\qquad c_j>0,\quad\sum_jc_j=1.
\tag{1}
\]

The total-one convention loses no generality: equal-total marginals can
be divided by their common positive total. The row marginal ratio is
rho=r_1/r_2. The
[full scalar reduction](../row_ratio_reduction/PROOF.md) derives (1)
from the original positive BDRS iteration and explains the initialization.
The certificate below only needs the displayed positive equations.

Define the strictly positive denominator

\[
D(k)=\prod_{t=0}^{p-1}(1+kx_t)^2.
\]

Suppose real certificate constants y_0,y_1,...,y_p have y_0≤0 and the
polynomial

\[
P(k)=y_0D(k)+\sum_{t=0}^{p-1} y_{t+1}
(1+kx_{t-1})(kx_{t+1}-\rho)
\prod_{h\ne t}(1+kx_h)^2
\tag{2}
\]

has all coefficients nonnegative and at least one strictly positive.
For every k>0, all monomials k^l are positive, hence P(k)>0.
Dividing by D(k)>0 gives

\[
y_0+\sum_t y_{t+1}E_t(k)>0.
\]

Average this strict inequality with any finite positive column masses c_j.
Using (1), the resulting left side is exactly y_0, while its right side
is strictly positive. This contradicts y_0≤0. Thus no positive column
ratios or masses, of any finite number of columns, realize that fixed
scalar cycle and row marginal ratio.

All inputs in the reported sweeps and all returned y are rational.
Equation (2) has degree at most 2p, so coefficient expansion and sign
verification are finite exact rational operations. Z3 is used to propose
y through linear real arithmetic; its answer is not assumed by the
independent coefficient check. Solver proof objects are not stored.

The [result report](../../../results/2xn/coefficient_cycle_exclusions/REPORT.md)
records the 600 finite parameter queries and reproduction commands. Their
success does not quantify over every possible x,rho, does not exclude
nonperiodic behavior, and does not prove universal two-row convergence.
