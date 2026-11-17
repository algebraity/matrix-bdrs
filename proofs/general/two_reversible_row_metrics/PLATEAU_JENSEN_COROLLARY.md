# The inherited plateau also rejects Jensen-energy descent on D1

Agent4, 2026-11-16 UTC, completing the coordinator's analytic comparison.
This is a short corollary of CURRENT_PROBABILITY_ENERGY_GUARD, using
the SAME already certified step. It adds no numerical energy evaluation,
new model, search, or proposed progression of image tests.

## 1. Same data and exact comparison of the two energies

Use epsilon=2^-40, ratios `(epsilon,epsilon^-1)`, column and row
targets `(1/4,3/4)`, current x=1, previous y=1/729 and next z from
the current-probability guard. That proof establishes genuine D1
membership and two literal original updates, and proves

    Delta E_current>1/2-64epsilon,
    E_current=U+K_p(v)=E1+D_F(u,t).

Here E1=U+J is exactly the old Jensen energy, t=log x=0,
u=log y and s=log z. Therefore

    Delta E1=Delta E_current-D_F(t,s)+D_F(u,t)
             >=Delta E_current-D_F(0,s),                  (1)

because F is convex. The orientation `D_F(0,s)` is essential.
Nonnegativity of an added divergence alone would not decide (1).

## 2. An elementary finite upper bound on the extra divergence

The exact quotient at x=1 is

    z=(1+4epsilon*y+3epsilon^2)
                       /(12epsilon+3y*epsilon^2+9y).

Since epsilon,y<1/64, the denominator is below
`21/64+3/64^3<1`, while the numerator exceeds one. The numerator
is also below 3/2 and the denominator exceeds `9y=1/81`.
Thus `1<z<243/2<128`. In particular `0<s<7log2<7`.

On the entire interval `0<=r<=s`, direct differentiation gives

    F''(r)=(1/4)*epsilon*exp(r)/(1+epsilon*exp(r))^2
            +(3/4)*epsilon*exp(-r)/(1+epsilon*exp(-r))^2
       <=epsilon*(exp(r)/4+3exp(-r)/4)<33epsilon.

The log-linear part of U does not affect this curvature. Since
`D_F(0,s)=F(0)-F(s)+s F'(s)` has derivative `s F''(s)` and
vanishes at s=0, the fundamental theorem of calculus yields

    D_F(0,s)=integral_0^s r F''(r)dr
       <(33/2)*epsilon*s^2<809epsilon.                    (2)

No quadrature, fixed-point calculation or approximate logarithm is
used. The elementary inequality log2<1 suffices.

## 3. Strict positive drift and exact scope

Combining (1),(2) gives the fully analytic inherited margin

    Delta E1>1/2-873epsilon>49/100,

where the last comparison is the integer inequality `87300<2^40`.
This is the SAME positive two-column pair proved to belong to D1
in the preceding guard, after one literal original update. The old
five-column Jensen packet was not credited with that stronger domain
or column-count assertion; the present proof supplies it separately.

Thus neither restricting E1 to at most three columns nor restricting
its one-step claim to genuine D1 rescues pointwise descent. The actual
two-column algorithm still converges. No claim against a cumulative
payment, corrected argument, or general small-shape convergence follows.
The fixed-potential projection balance and the actual target/transport
budget remain the task; this corollary closes another potential
misidentification rather than starting a new energy-candidate branch.
