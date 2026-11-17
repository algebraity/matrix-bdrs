# The balanced scalar energy inequality holds for small outgoing jumps

Agent2, 2026-11-16 UTC. Complete positive analytic part of the
[open one-variable reduction](CALCULUS_REDUCTION.md) and the
[sharp physical energy reduction](../balanced_logit_energy/PROOF.md).
The result is a universal small-displacement bound and a recurrent
large-jump alternative for balanced two-row data. It does NOT settle
the energy inequality at all displacements or prove unrestricted
convergence. No period series, numerical test or solver is used.

## 1. The exact scalar comparison and its ordered reduction

Use the probability response of the linked proofs, with scalar
slope `0<alpha<1`:

    p=logistic(G), Y=G-v,
    H=logit(alpha*logistic(G)+(1-alpha)*logistic(Y)),
    d=-H,
    J_alpha(D)=integral_0^D log(1-alpha+alpha*exp(r)) dr.

The desired scalar inequality is

    f:=(G-Y)^2+2GH-H^2 >=2J_alpha(|H|).          (1)

Simultaneous sign reversal preserves(1), so take `H>0` first.
The complete calculus reduction proves that, at fixed `H,alpha`,
every feasible exterior value `G<=0` or `G>=H` has a strictly
improved feasible value in

    0<G<H<Y.                                   (2)

This uses the actual probability-mixture equation, not an assumed
temporal ordering. It also proves equality of the two infima;
attainment of a minimum is unnecessary. Thus a uniform lower bound
for `f` on(2) gives the same lower bound everywhere. At `H=0`,
equation(1) reduces directly to `v^2>=0`.

## 2. A sharp-enough quadratic lower bound on the ordered half-line

The logistic function is strictly concave on the positive half-line:
its second derivative is `L'(x)*(1-2L(x))<0` there. In(2), with
`L(H)=alpha L(G)+(1-alpha)L(Y)`, strict Jensen and monotonicity
therefore imply

    H<alpha*G+(1-alpha)*Y.

Put `Delta=Y-G>0`, `a=1-alpha`. Then `G>H-a*Delta`. Consequently

    f=Delta^2+2GH-H^2
      >Delta^2+2H(H-a*Delta)-H^2
      =(Delta-aH)^2+alpha*(2-alpha)*H^2
      >=alpha*(2-alpha)*H^2.                    (3)

This strict lower bound holds on the whole feasible ordered region.
Every exterior point has a strictly improved interior point, so
the same strict bound holds there too. The direct equal-input
case `G=Y=H` has `f=H^2`, which is also strictly above the final
bound because `0<alpha<1`.

## 3. Bound the scalar integral without quadrature

For `0<=r<=H` define `L_alpha(r)=log(1-alpha+alpha exp(r))`.
It has `L_alpha(0)=0`, `L_alpha'(0)=alpha` and

    L_alpha''(r)
      =alpha*(1-alpha)*exp(r)/(1-alpha+alpha*exp(r))^2
      <=alpha*(1-alpha)*exp(H).                 (4)

The denominator is at least one because `r>=0`. Twice integrating
(4), and then integrating over `[0,H]`, gives

    L_alpha(r)<=alpha*r
                  +alpha*(1-alpha)*exp(H)*r^2/2,
    2J_alpha(H)<=alpha*H^2
                  +alpha*(1-alpha)*exp(H)*H^3/3. (5)

If `H*exp(H)<=3`, the last expression is at most
`alpha*(2-alpha)*H^2`. Equation(3) therefore proves(1), strictly
for `H>0`. In particular the condition is automatic for
`0<H<=1`, since `exp(1)<3`. For example the exponential series
and `n!>=2^(n-1)` for `n>=1`, with strictness from some terms,
give `exp(1)<1+sum_(n>=1)2^(-(n-1))=3`.

By sign symmetry, the original scalar quantity in the sharp energy
reduction is strictly negative whenever

    0<|d|<=1, 0<alpha<1.                        (6)

If `d=0`, its value is exactly `-v^2/2`; the only zero is `v=0`.
All inequalities are analytic and hold at arbitrary real comparison
parameters satisfying the exact probability response. There is no
floating-point bound, approximate integral, or kernel sampling.

## 4. A genuine all-time alternative for balanced physical data

For a positive finite nonconstant-ratio physical model with balanced
row targets, the sharp physical envelope gives

    E_G(t_(n+1),t_n)-E_G(t_n,t_(n-1))
      <=G*d+J_alpha(|d|)+(d^2-v^2)/2,

with the exact actual response above. Hence every actual step with
`|t_(n+1)-t_n|<=1` strictly decreases `E_G` unless the pair is
the balancing fixed pair. For nonzero `d`, (6) already gives a
strict comparison; for `d=0,v!=0` the actual loss is `v^2/2`.
If both vanish, the actual diagonal equation gives `G=0`.

Suppose such an actual orbit has all sufficiently late jumps at
most one in absolute raw log row ratio. Its tail energies are
nonnegative and decrease. The tail pairs belong to the elementary
compact logarithmic absorbing square. Any pair accumulation point
still has outgoing jump at most one by continuity of the actual
map. Its energy drop is zero because the monotone energy sequence
converges. The strict statement just proved forces that point to
be the unique balancing pair. Compactness therefore makes the
entire actual scalar history converge to its balanced value.
The deterministic original history/limit transfer then gives the
SAME original matrix convergence, positive factors and both
prescribed equal-total marginals. Constant-ratio models converge
separately and do not require the open-slope argument.

Taking the contrapositive, every nonconvergent balanced positive
two-row original orbit must have

    for every N, some n>=N has
                  |t_(n+1)-t_n|>1.             (7)

This is a universal recurrent LARGE-JUMP alternative, independent
of column count, contrast and positive column masses. It covers
aperiodic histories and does not assume a periodic limiting set.
It is compatible with the previously proved repeated-crossing
alternative. It is not a maximum-period result or a proof that
the large jumps cannot persist. The all-displacement scalar
inequality, and unrestricted balanced or unbalanced two-row
convergence, remain open. No live query or README is changed.
