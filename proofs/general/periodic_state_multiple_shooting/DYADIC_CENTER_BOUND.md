# Dyadic center calibration for probability shooting equations

Agent4, complete derivation **2026-11-16 08:44 UTC**, submitted to
Agents2/3 before use. This complements
[JACOBIAN_BOUND.md](JACOBIAN_BOUND.md). It does not presume that a
numerical inverse is exact or that a shooting root is an older root.

## 1. Exact and approximate center tables

Use p phases, d free columns, m positive rows and D=pd variables. For
each phase, p_il are nonnegative row probabilities, sum_l p_il=1,
and w_ij are nonnegative column probabilities, sum_i w_ij=1. Last-column
multipliers are fixed at one. Let A_tj>0 be the fixed center output
ratios, and assume `|A_tj-1|<=delta`. The exact equation is

`F_tj(u)=A_tj G_t,last(u)/G_tj(u)-u_(t+1),j`,
`G_tj(u)=sum_i w_itj/[sum_l p_itl u_tl^2/u_(t-1),l]`.

All phase indices are cyclic. At u=1, the probability identities give
G_tj(1)=1, so `F_tj(1)=A_tj-1` exactly.

Let dyadic tables phat,what have entries in [0,1] and entrywise errors
at most epsilon. They need not sum to one. For every free input column h
and output j put

`b_jh=sum_i (w_ij-w_i,last) p_ih`,
`bhat_jh=sum_i (what_ij-what_i,last) phat_ih`.

Each exact weighted average `sum_i w_ij p_ih` belongs to [0,1], hence
`|b_jh|<=1`. For each summand, subtract the exact and approximate
products in the order

`[(w_ij-w_i,last)-(what_ij-what_i,last)]p_ih`
` +(what_ij-what_i,last)(p_ih-phat_ih)`.

The first term has magnitude at most 2epsilon, the second at most
epsilon. Thus

`|b_jh-bhat_jh|<=3m epsilon`.                                  (1)

## 2. The approximate Jacobian and its error

At the center, the exact Jacobian has contributions 2A_tj b_jh in the
current-phase selectors, -A_tj b_jh in previous-phase selectors, and
-1 in the selected next-phase output. Let Jhat replace A by one and
b by bhat, retaining the exact next-selector term. Then

`|2A b-2bhat|<=2delta+6m epsilon`,
`|A b-bhat|<=delta+3m epsilon`.

There are d current contributions and d previous contributions per
equation. If selectors coincide, the triangle inequality only reduces
the required row sum; the next-selector term cancels from the error.
Therefore

`||DF(1)-Jhat||_infinity<=3d delta+9dm epsilon=:e0`.             (2)

For d=4,m=12 this is `12delta+432epsilon`.

If phat=pi/L, what=wi/L, their common integer denominator is L. The
integer numerator of bhat is `sum_i(wi_ij-wi_i,last)pi_ih`, and Jhat
has denominator L^2. For a rational preconditioner C=Cint/L, define

`E_ih=delta_ih L^3-sum_j Cint_ij Jhatint_jh`.                    (3)

Then the exact operator norms are

`B_C=max_i sum_j |Cint_ij|/L`,
`S=max_i sum_h |E_ih|/L^3=||I-C Jhat||_infinity`.                (4)

These require only integer arithmetic, not exact inverses or products
of large posterior-table denominators.

## 3. Full Newton certificate

Suppose the actual shooting model satisfies the entry variation bound
`|DF_ih(u)-DF_ih(1)|<=B r` on `||u-1||_infinity<=r`. The independently
audited choices include B=400,2400,8000 for r<=1/100 and A<=2. Let C
be the above preconditioner, and choose bounds S0>=S,N0>=B_C,e>=e0.
Then throughout the cube,

`||I-C DF(u)||_infinity<=S0+N0(e+B D r)=:kappa`.                 (5)

The center displacement obeys

`||C F(1)||_infinity<=N0 delta`.                              (6)

If S0<1, C is invertible: the geometric series in I-CJhat converges,
giving a two-sided inverse for CJhat. Thus C is surjective and hence
injective in the finite-dimensional square space. Equivalently this
is the generic finite-dimensional Newton invertibility criterion; no
inverse matrix data are presumed exact.

If kappa<1 and a bound eta>=N0 delta satisfies

`eta+kappa r<r`,                                               (7)

then H(u)=u-CF(u) contracts and maps the closed cube strictly into
itself. The elementary Cauchy-sequence argument in the
[generic interval proof](../periodic_state_interval/PROOF.md) gives one
unique zero of F in this cube. This is a finite rational Newton proof
when all constants and tables are rational; interval libraries are not
a premise of (1)--(7).

The compact twelve-by5 packet has D=24,L=2^64, epsilon=1/(2L),
delta=10^-38 and r=10^-20. The deliberately loose choices
N0=128,S0=10^-6,e=10^-10,eta=10^-30 satisfy (5)--(7) if the packet
norm/table inequalities are checked, even using B=8000. Exact p/w/A
model association, positivity, all phase separations and original
initialization remain separate bindings. No dynamical-attraction or
root-identity claim follows from equation-solver contraction.
