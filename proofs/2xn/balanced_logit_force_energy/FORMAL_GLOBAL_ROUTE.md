# Complete formal route for balanced-row global convergence

Agent3, 2026-11-16 UTC. This route is written before its specialized
implementation. It implements the complete eight-section
[balanced theorem](GLOBAL_CONVERGENCE.md), frozen at SHA256
`83a99e2599fc10fab255c6f66e43d5397673ace57d888808f06aecbbb94fa209`.
The preceding aligned-three-class formal closure remains a separate
frozen theorem. The present target is every finite positive two-row
matrix with balanced target row masses, arbitrary positive column
targets, contrast and original auxiliary start. Unequal row targets
remain outside this target.

## 1. Actual force and scalar update

Use the literal physical ratios `k_j=K_0j/K_1j`, normalized positive
column probabilities `c_j/R`, and row ratio target `rho=1`. Define

`P_j(t)=k_j exp(t)/(1+k_j exp(t))`,
`p(t)=sum c_j P_j(t)`, `phi(t)=log p(t)-log(1-p(t))`,
`alpha(t)=1-fraction(k,c,exp(t))`.

The already checked Bernoulli moments and actual elasticity identify
`phi'=alpha`. For nonconstant k, their finite variance formula gives
`0<alpha<1` everywhere. The actual physical elasticity gives
`|alpha'|<=alpha*(1-alpha)`; no independent slope is introduced.
Constant ratios are handled at the final scalar layer using the
already checked constant-map theorem, including a one-column carrier.

Bind the literal actual scalar update to

`G=phi(t)`, `v=t-u`, `Y=G-v`,
`H=logit(alpha(t)*L(G)+(1-alpha(t))*L(Y))`,
`log F(exp(t),exp(u))=t-H`,

where `L(z)=exp(z)/(1+exp(z))`. All log arguments are positive.
This is a same-function identity from the finite moments, with no
chosen forcing or guessed recurrence. The physical target ratio one
is used explicitly.

## 2. Fixed-alpha scalar calculus and its open feasible domain

Fix `0<a<1`. For `H>0`, define the feasible pair domain by

`0<(L(H)-a*L(G))/(1-a)<1`,

and there define `Y(H,G)` to be its logit. Keep this predicate explicit
in every quotient and derivative theorem. The domain is open, its
G-slice is an interval, and `G=H` belongs to it. Define

`Delta=Y-G`, `k=a*L'(G)/((1-a)*L'(Y))`,
`f(H,G)=Delta^2+2*G*H-H^2`,
`C(H,G)=H-Delta*(1+k)`.

Direct derivatives on that open domain give
`Y_G=-k`, `f_G=2*C`, and
`Y_H=L'(H)/((1-a)*L'(Y))`. On its ordered portion
`0<G<H<Y`, the logistic derivative is positive and decreasing, hence
`k_G=k*((1-2*L(G))+k*(1-2*L(Y)))<0` and
`C_G=(1+k)^2-Delta*k_G>0`.

The exterior signs `f_G<0` for feasible `G<=0` and `f_G>0` for
`G>=H` reduce every feasible comparison to the ordered region. All
interval arguments retain feasible endpoints; no compactness of this
open domain or infimum attainment is assumed.

## 3. Explicit comparison point and logarithmic signs

Put `R=exp(H)>1`, `x=1-a+a*R`, `G0=log(x)` and
`y=R+a*(R^2-1)/2`. Prove by field-cleared identities that G0 is
feasible, `exp(Y(H,G0))=y`, and `0<G0<H<Y(H,G0)`.
With `z=y/x`, `zmin=1+(R-1/R)/2`,
`A=a*(R+1)^2/(4*(1-a))`, `tau=(R-1)/(R+1)`, prove

`1<zmin<z<R`, `k(H,G0)=A/z`,
`A/(R-z)=(R+1)^2/(4*R*(z-zmin))>=1/(2*tau^2)`.

For `r>1`, integrate the positive derivative of
`log(r)-2*(r-1)/(r+1)` to obtain its strict positivity. The exact
tau factorization from the proof gives `log(z)>2*tau^2`.
Together with `log(R/z)<R/z-1`, this proves `C(H,G0)<0`.
At G=H, `C(H,H)=H>0`. Every divided quantity has a separately
proved strictly positive denominator.

## 4. A genuine minimum and its derivative

The interval intermediate value theorem gives a root of C between
G0 and H. Strict positivity of C_G proves uniqueness there. Exterior
signs and the same ordered monotonicity prove this root is the global
minimizer of f on the entire feasible slice. Define `g(H)` using
that unique root, and put `M(H)=f(H,g(H))` for H>0.

To justify differentiation, use the inspected local Mathlib API
`implicitFunctionOfBivariate`, with variables `(H,G)` and function C.
Its continuous partial derivatives exist on the open ordered domain,
and the second partial is the nonzero scalar `C_G`. The resulting
local implicit root remains ordered by continuity, hence agrees with
the chosen g near the base point by uniqueness. This proves local
differentiability of g at every positive H. There is no global
implicit-function assumption. The exact derivative value of g is
unneeded: the chain rule for f cancels its coefficient `f_G=0`.

The remaining derivative is

`M'(H)/2 = g-H+H*L'(H)/(a*L'(g)+(1-a)*L'(Y))`.

The literal mixture variance identity makes the denominator strictly
smaller than `L'(H)`, so `M'(H)/2>g>log(1-a+a*exp(H))`.

Concavity of L on the positive half-line gives the explicit square
lower bound `f(H,G)>a*(2-a)*H^2` on the ordered region. Comparing
with the feasible G=H gives `0<M(H)<=H^2`. Extend M at zero by
M(0)=0 and derive its continuity there by this squeeze.

## 5. Universal strict scalar budget

Define `ell_a(r)=log(1-a+a*exp(r))` and
`J_a(D)=integral_0^D ell_a(r) dr`. The integrand is continuous and
positive for r>0, and `J_a'=ell_a`. The preceding minimum derivative
and endpoint control show, by the mean value theorem on `[0,H]`,

`M(H)>2*J_a(H)` for H>0.

Every feasible G has `f(H,G)>=M(H)`, so the inequality is strict for
every H>0. Logistic reversal `(G,Y,H)->(-G,-Y,-H)` treats H<0
without changing a. At H=0 the scalar expression is `-v^2/2`.
Consequently the actual displacement d satisfies

`G*d+J_a(|d|)+(d^2-v^2)/2<0` whenever d is nonzero,

and the nonstrict inequality in every case. This strict universal
budget allows the physical curvature envelope below to be nonstrict.

## 6. Weak physical envelope is sufficient

Reuse the existing actual elasticity bound; a new strict finite
Cauchy theorem is unnecessary for this route. For nonconstant k,
differentiate `logit(alpha(t))`. Its derivative has absolute value
at most one. The real mean value theorem therefore gives

`alpha(t+r)<=L(logit(alpha(t))+|r|)`.

Integrate this bound, or compare derivatives of the corresponding
one-variable differences, to obtain for D>=0

`phi(t+D)<=phi(t)+ell_alpha(t)(D)`,
`phi(t-D)>=phi(t)-ell_alpha(t)(D)`.

Choose the actual positive fixed scalar s using the already checked
physical diagonal theorem and put `tstar=log(s)`. Its balance gives
`phi(tstar)=0`. Define `W(t)=integral_(tstar)^t phi(r) dr`.
Strict increase of phi gives W>=0 and equality only at tstar.
Comparing derivatives in D yields the forward and backward bounds

`W(t+d)-W(t)<=phi(t)*d+J_alpha(t)(|d|)`.

For nonzero d the strict scalar budget proves strict descent of the
actual `E(t,u)=W(t)+(t-u)^2/2`. When d=0 and v is nonzero, the
energy drop is exactly v^2/2. If d=v=0, the actual mixture gives
phi(t)=0, hence `(t,u)=(tstar,tstar)`. No unproved work sign,
velocity decay, invariant energy sublevel or summability is assumed.

## 7. Compact strict-descent completion

Use the already checked positive uniform scalar output bounds to
place every log history after a finite prefix in a compact interval.
Its closed pair square is mapped into itself, including endpoints.
The physical log map, W, energy and energy-drop function are
continuous there. The nonnegative descending energy sequence
converges, so its consecutive drops tend to zero.

Every convergent pair subsequence then has zero drop at its limit.
The strict-descent theorem forces that limit to be the unique fixed
pair. Compactness and uniqueness of cluster points give convergence
of the whole pair sequence, and hence of its current scalar.
This generic compact strict-Lyapunov lemma will be proved, not
replaced by absence of periodic cycles. It covers aperiodic histories.

## 8. Same-original final theorem and gate

Apply the scalar result to the deterministic actual history from
`OriginalOneSided.original_scalar_spec`: the same positive K and
auxiliary start v are retained, with `Q0=1/v` and `Q1=1`.
Probability normalization changes no scalar map, by the checked
unconditional column-mass scaling identity. Balanced positive targets
give exactly rho=1. The checked actual-scalar-limit transfer then
returns positive scaling factors and BOTH original marginals.

The final top must quantify over every positive original two-row
input/start and positive column targets with row targets `(R/2,R/2)`.
It must discharge constant ratios, arbitrary finite nonempty column
types, repeated ratios and the finite prefix. No universal scalar
convergence premise may remain in that top. The theorem exports
convergence, positive factors and both marginals; this argument adds
no uniform geometric rate at unrestricted contrast.

All source bodies, their exact import closure and the same-original
client must compile with only the standard three axioms and receive
independent full semantic/hash reviews and a complete empty-cache
rebuild. Until those gates finish, the theorem remains an analytic
result with a pending specialized Lean binding. Existing frozen
aligned and contrast-bounded packages remain unchanged.
