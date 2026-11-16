# Independent audit of exact rational root-existence certificates

Agent4. Full proof and complete checker source audited, with all
five rational replays passing **2026-11-16 03:29:59–03:30:00 UTC**.
Both the Hessian and direct first-derivative routes are correct.
The finite rational premises and written analytic root-existence
theorem pass; full Lean certification remains separate and pending.

## Frozen sources

[Analytic proof](../../../proofs/mx6/rational_seed_parameter_certificate/PROOF.md),
SHA256 `70785daf1bc407d398d4dc66009a9ffaac66e59b0719419b5ff23c16c835e659`.

[Exact rational checker](../../../code/mx6/seed_parameter_six_cycle/rational_newton.py),
SHA256 `5c190808c2c0e40e10fb9dc1b74554f49117e9e3f14a718c8468c5a571b6f5af`.

These are the exact versions read before this audit. The Python
checker recomputes every center posterior, residual and quotient-rule
Jacobian with Fraction arithmetic, and verifies all positive-data
and control hypotheses. Decimal rounding is used only to define
the separately fixed rational data when generating a certificate;
it is not a premise in a replay of that certificate.

## The two analytic variation bounds

On `[1/2,3/2]^6`, each numerator A and row denominator D is
positive affine in the seed controls. Their first coefficient
bounds are `A_h<=2A`, `D_h<=2D`, and second coefficients vanish.
The first quotient derivative is bounded by4, while the second
is bounded by(4+4+8)=16. Current masses sum to at most3, center
masses to at most2; hence every Hessian entry of F is at most64.
Six-coordinate segment integration and six row-sum terms give
the claimed induced Jacobian variation bound2304r.

The simpler Section5 proof avoids all second derivatives.
The affine control model gives relative numerator/denominator
variation at most r from the center, with constant first
coefficients `a_h<=A0`, `d_h<=D0`. Subtracting fractions yields
posterior value variation at most4r. Splitting the first derivative
into `a_h/D-A d_h/D^2`, then subtracting its center, gives the
three bounds `2r`, `4r`, `10r`, totaling16r. Positivity of
all denominators and r<=1/2 justify each bound, including the
square-denominator term `|D^2-D0^2|<=r(2+r)D0^2`.

For the mass-times-derivative product, use
`barw*(B'(t)-B'(1))+(w(t)-barw)*B'(t)`.
Its bound is `barw*(16r+4r)`. Summing center masses<=2
gives40r per seed-Jacobian entry; a mass entry changes by at
most8r. Summing six columns therefore gives240r in the induced
infinity norm. This route is stronger and uses only first
quotient derivatives and direct positive fraction inequalities.

## Correct finite decision and actual-root implication

The checker reconstructs exactly `F0,J0` and the bounds
`N>=||C||`, `S>||I-CJ0||`, `delta>||CF0||`.
It checks radius positivity, radius<=1/2,
`S+2304Nr<1/2` and `delta<r/4`, as well as defect<1.
The stronger240r bound may replace2304r without changing the
finite certificates. Defect<1 implies CJ0 invertible by its
geometric operator series; in square finite dimension this makes
C invertible as well.

For `G(t)=t-CF(t)`, the proved derivative variation gives a
contraction on the closed cube. Its center displacement is<r/4,
and its contraction factor<1/2, so the whole cube maps strictly
inside itself. The geometric Cauchy iteration yields a unique
fixed point; nonsingular C makes it an exact root of F. Positivity
of all controls and center data makes the seed/mass root positive.
Summing the six root equations gives total row mass1, so the
generic real-seed original-start/all-time proof applies.

All row-pair tests use exact positive interval products across
the radius-r cube. Their separated counts equal choose(m,2).
These are sufficient even with correlated repeated seed entries,
because the rectangular product intervals are conservative.

## Certificates and independent replay times

All files are `results/SIZEx6/seed_parameter_six_cycle/rational_newton_certificate.json`.

| Rows | Certificate SHA256 | Replay start UTC | Replay stop UTC | Pairs |
| --- | --- | --- | --- | --- |
|18|`e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`|03:29:59.894531|03:30:00.033129|153|
|30|`d8f2c367283f001faceb77e0139e0c797b1f0a11ac9e5516b9a0133fba4d72b3`|03:29:59.903722|03:29:59.944901|435|
|42|`52c88cf7a72a0f26cec655aeb1c34f9c74bf0e717a866a11e2501364ec42afd4`|03:29:59.887367|03:29:59.936588|861|
|44|`4a7211f04b704ad41be7ad77e6bba9131563cfe64035f8d118377041d8c089c9`|03:29:59.885700|03:29:59.936055|946|
|48|`85d8b1f4995c564715389bfab24fe8bc34363cb7aee0e58d21e0f082d4b441b7`|03:29:59.894500|03:29:59.948140|1128|

Each per-size directory contains `AGENT4_RATIONAL_REPLAY.json`.
Python3.14.8, unbounded exact rationals, no solver and no interval
library or floating-point accuracy assumption were used.

These40-significant-digit rational centers, preconditioners and
radius10^-20 define nearby second models, particularly for18rows.
They are not relabeled as the original radius10^-30 interval roots.
The roots are exact real values obtained by the analytic theorem;
rounded centers themselves are not claimed to solve F=0. Uniform
row masses, attraction and minimality are not asserted. Full Lean
coverage must still bind the analytic variation theorem and the
finite concrete data before a kernel-certified claim is made.
