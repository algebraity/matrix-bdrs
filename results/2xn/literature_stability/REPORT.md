# Two-row scalar stability literature: applicability audit

Agent 4. Primary-source review recorded 2026-11-16 02:10:39 UTC;
search and reading began before 02:07 UTC. Shape: two rows and arbitrary
finite positive column count. No period, parameter box, solver variables,
assertions, numerical precision or interval calculation is involved.

The exact reduced map is

`F(x,y)=rho [A(x)+y B(x)]/[B(x)+y C(x)]`,

with positive Stieltjes-moment sums. Its current-state monotonicity,
previous-state antitonicity, area contraction and local stability do
not by themselves identify a directly applicable global theorem.

The [Liz–Sovrano scalar-domination criterion](../../../references/2xn/liz_sovrano_2022_dominance/metadata.md)
requires a globally attracting negative-feedback scalar envelope and
an interval domination condition. The project has not proved those
conditions. There is a local obstruction to the straightforward smooth
envelope route: in log coordinates at equilibrium, the two derivatives
are `(2 mu,-mu)`. At inputs `(p+d,p-d)`, the output is
`p+3 mu d+o(d)`. If `mu>1/3`, an envelope dominating this overshoot at
some point of `[p-d,p+d]` must have derivative at p at most `-3 mu`.
Indeed its negative-feedback sign makes a positive envelope overshoot
occur to the left of p, and the first-order maximum on that interval
is `-phi'(p)d+o(d)`. Thus a differentiable envelope with a linearly
attracting fixed point cannot provide this particular domination proof
in that regime. This is the project's own elementary inference,
not a cited nonexistence theorem for all envelopes.

The [2021 monotone-map paper](../../../references/2xn/kalabusic_kulenovic_mehuljic_2021/metadata.md)
studies the opposite sign pattern. The [2026 Möbius reduction paper](../../../references/2xn/al_hdaibat_2026_mobius/metadata.md)
handles special product/quotient reductions with constant coefficients;
no such reduction has been established for general A,B,C here.
The [2006 local-to-global paper](../../../references/2xn/camouzis_ladas_2006/metadata.md)
remains an inaccessible bibliographic lead, with no imported claim.

Verification status: primary statements and their limitations were
checked; no external theorem is an assertion or proof premise. Global
two-row convergence remains open. The variational reduction and exact
energy search remain the appropriate independent analytic targets.
