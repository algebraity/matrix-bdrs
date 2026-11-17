# Formal route for the global actual reflected input

Agent3, 2026-11-16 UTC. Complete before-use implementation derivation
for the [seven-section theorem](PROOF.md). The target is its full
same-physical-model global damping statement, including the extended
positive column chart, an actual inverse mean and an onto-real arc.
An abstract sum-of-squares inequality with unbound moments is not the
final target. This route introduces no global convergence premise or
conclusion and changes none of the frozen earlier modules.

## 1. The finite model includes zero and one support values

Use a finite index type `J`, positive probabilities `c`, real values
`beta` in `[0,1]`, and attained endpoint witnesses `i0,i1` with
`beta i0=0`, `beta i1=1`. The endpoints imply `i0!=i1`. The
domain is the open real interval `V={t | -1<t}`. Define on reals

    L_j(t)=1+beta_j*t,
    u_j(t)=beta_j/L_j(t),
    H(t)=sum c_j/L_j(t), Q(t)=sum c_j u_j(t),
    A(t)=sum c_j/L_j(t)^2,
    B(t)=sum c_j beta_j/L_j(t)^2,
    C(t)=sum c_j beta_j^2/L_j(t)^2,
    G(t)=C(t)-Q(t)^2, M(t)=Q(t)/H(t).

All uses of the rational functions carry explicit membership in `V`.
For `t>=0`, positivity of `L` is immediate. For `-1<t<0`,
`beta_j*t>=t`, so `L_j(t)>=1+t>0`. The finite sums then prove
`H>0`, `Q>0` and `H-Q>0`, with the strict terms supplied by the
endpoint witnesses. Thus `0<M<1`.

The exact identities

    H+t*Q=1, Q=B+t*C, H=A+t*B,
    G=A*C-B^2

follow by expanding each term and summing. Strict Gram positivity
uses arbitrary real support values and positive weights
`c_j/L_j(t)^2`; the endpoint values differ, so the existing
`GramMoments.minor_pos` applies. Its generic support argument
allows zero. The old positive-k power-moment lemmas are not used
with `beta`.

The elementary normalized finite covariance identity is

    2*Cov_c(f,g)=sum_i sum_j
                    c_i*c_j*(f_i-f_j)*(g_i-g_j).

It follows by four finite-sum expansions. Applied to `f=g=u(t)`,
the two ordered endpoint terms give

    G(t)>=c_i0*c_i1/(1+t)^2.                      (R1)

Every omitted square is nonnegative. This estimate uses two
individual positive endpoint masses; grouping repeated columns
is unnecessary. It is weaker than the grouped endpoint estimate
in the analytic paper and still gives the same global range.

## 2. Construct the actual ordinary-mean inverse with finite brackets

Finite rational differentiation, the preceding identities and
quotient differentiation prove on `V`

    HasDerivAt M (-G(t)/H(t)^2) t.

The derivative is strictly negative. The mean-value theorem on
the convex interval gives strict antitonicity and continuity.
Its surjectivity onto `(0,1)` can be proved without filter limits
by the following explicit brackets for an arbitrary `a in(0,1)`.
Put `c0=c_i0`, `c1=c_i1`. Each is at most one. For `t>0`,

    Q(t)<=1/t, H(t)>=c0, M(t)<=1/(t*c0).

Indeed `beta/(1+beta*t)<=1/t` term by term. Choose
`t_right=1+1/(a*c0)>0`, which gives `M(t_right)<a`.
For `0<s<1`, at `t=-1+s` one has

    H(t)-Q(t)=sum c_j(1-beta_j)/L_j(t)<=1,
    H(t)>=c1/s,
    1-M(t)<=(s/c1).

The first estimate uses `L_j(-1+s)>=1-beta_j`, including the
zero numerator at `beta=1`. Take `s=c1*(1-a)/2`, which is
strictly between zero and one. Then `M(-1+s)>a`.
Continuity on the closed bracket and the intermediate value
theorem produce a point in `V` with `M=a`; strict antitonicity
makes it unique.

The inverse is defined by this proved unique existence. One may
package it as an order isomorphism to the order dual of `(0,1)`
or use `invFunOn`; either route must prove continuity from strict
order and the open interval ranges. The local inverse derivative
is then `HasDerivAt.of_local_left_inverse`, using the actual
nonzero derivative of `M`. No inverse, continuity or derivative
is supplied as an independent model hypothesis.

## 3. Construct the onto-real arc from the actual variance

Set

    h(t)=integral_0^t sqrt(G(s)) ds, t in V.

The rational finite sums are continuous on `V`, `G>0`, and square
root is continuous there. Every compact interval from zero to
`t in V` lies in `V`; hence its integrand is interval integrable.
The interval-integral fundamental theorem gives

    HasDerivAt h (sqrt(G(t))) t.

This derivative is positive, so `h` is continuous and strictly
increasing on `V`. The same integral may be defined on all reals
using Lean's total operations; every theorem is restricted to
`V`, where the integrability and derivative facts were proved.

Let `gamma=sqrt(c_i0*c_i1)>0`. Estimate (R1), the positivity of
`1+t`, and square-root order give

    h'(t)>=gamma/(1+t).

The difference `h(t)-gamma*log(1+t)` has nonnegative derivative
on `V` and equals zero at zero. The mean-value theorem therefore
proves the two oriented bounds

    h(t)>=gamma*log(1+t) for t>=0,
    h(t)<=gamma*log(1+t) for -1<t<=0.              (R2)

For any real `q`, set `b=(|q|+1)/gamma>0`. The two explicit
points `exp(-b)-1` and `exp(b)-1` are in `V`. By (R2),
their arc values are below `q` and above `q`, respectively.
The intermediate value theorem and strict monotonicity prove
that `h:V->R` is a bijection. Define its inverse using this
proved existence. Its continuity and derivative
`1/sqrt(G(h_inverse(q)))` follow by the same inverse API as
above. Thus every later arc input is defined; an assumed range
restriction does not appear in the final theorem.

## 4. Match the actual extrapolated mean and differentiate it

For `x,y in V`, define

    N(x,y)=sum c_j L_j(y)/L_j(x)^2,
    P(x,y)=sum c_j beta_j L_j(y)/L_j(x)^2,
    Mraw(x,y)=P(x,y)/N(x,y).

Their weights are positive, so `N>0` and `Mraw in(0,1)` by
the endpoint witnesses. Define the actual matched input

    R(x,y)=M_inverse(Mraw(x,y)) in V.

It satisfies the proved exact equality `M(R)=Mraw`, and no
other point in `V` does. In the lag variable,

    N=A(x)+y*B(x), P=B(x)+y*C(x),
    d_y Mraw=G(x)/N^2>0,
    d_y R=-G(x)/(D^2*G(R)),
    D=sum c_j L_j(R)L_j(y)/L_j(x)^2=N/H(R)>0.     (R3)

The inverse derivative from Section 2 supplies the second line;
all factors in it are the same actual finite sums. In particular
`R(x,x)=x`, and `R(x,y)!=x` for `y!=x` because `R` is strictly
decreasing in `y`. The probabilities

    p_j=c_j L_j(R)L_j(y)/(D L_j(x)^2)

have mass one and exactly the SAME `u(R)` mean as `c`. Prove
these by `H(R)+R*Q(R)=1` and the match; they are consequences
of the definition, rather than hypotheses about unrelated weights.

## 5. Exact finite SOS and strict support guards

With `e=x-R`, `d=y-R`, `u_j=beta_j/L_j(R)`, `m=sum c_j u_j`,
set

    qpoly(u)=1+d*u-D*(1+e*u)^2,
    lambda=-(1+d*m)/(D*(d-e)^2),
    ell(u)=[-m+lambda*D*(2*e-d)]*u-lambda*(1-D).

For `y!=x`, all required denominators are nonzero and
`lambda<0`. A separate rational identity proves

    u*(u-m)/(1+d*u)-ell(u)
                               =lambda*qpoly(u)/(1+d*u).

This can be checked by `field_simp` and `ring`, but the finite
expectation step must still bind actual `p,c,u`. Their common
mass and mean remove `ell`, giving the exact covariance-square
formula from the analytic paper. Each term has a positive
denominator, so its sign is nonnegative. Three distinct VALUE
witnesses for `beta`, the injectivity of `beta/(1+R*beta)` on
the allowed support, and the nonzero leading coefficient
`-D*e^2` give strictness via the already proved quadratic
three-root lemma. No assumption that the indices alone differ
is sufficient.

The pair covariance identity and cancellation of actual
`p_i*p_j` factors prove

    Cov_p(u_R,u_y)=G(x)/D^2.

For the remaining ordinary covariance, finite weighted Cauchy
gives `Cov_c(u_R,u_y)<=sqrt(G(R)*G(y))`. One can first prove
its squared form by Cauchy for the centered vectors and then
use positivity, avoiding any unsafe division by a zero
covariance. These steps combine to

    G(x)/D^2<=sqrt(G(R)*G(y)),                    (R4)

strict at three support values when `y!=x`. At `y=x`, use
`R=x,p=c,D=1` directly instead of the singular SOS formula.

## 6. Global reflected arc and finite-velocity damping

Define from the proved inverses

    E(q,r)=h(R(h_inverse(q),h_inverse(r))).

The two actual chain rules and (R3) show, for every real pair,

    d_r E=-G(x)/(D^2*sqrt(G(R)*G(y))).

Its value is in `[-1,0)` by (R4), equals `-1` on the diagonal,
and is strictly greater than `-1` off it at three distinct
support values. Also `E(q,q)=q`.

For `q!=r`, define `theta=(E(q,r)-q)/(q-r)`. Strict lag
antitonicity makes it positive. Apply the mean-value theorem
on the interval between `q` and `r`. Every interior point is
different from the endpoint `q`, so the strict support guard
applies throughout the open interval. It gives `theta<1` at
three values and `theta<=1` in general. The equality case of
two endpoint support values can alternatively be proved
directly from their exact fractional mean: its match forces

    1+R=(1+x)^2/(1+y),
    G(t)=c0*c1/(1+t)^2,
    h(t)=sqrt(c0*c1)*log(1+t),

where `c0,c1` are the grouped masses. Hence `E=2*q-r` in
that case. Grouping can be avoided in Lean by taking
`c1=sum_{beta_j=1} c_j` and `c0=1-c1`; both are positive.

These are statements about the actual globally defined `E`;
the final client does not take an abstract nonexpansive map
or the existence of `theta` as an assumption.

## 7. Bind the actual positive matrix and original prefix

For a positive finite two-row kernel put `k_j=K_0j/K_1j`.
If all ratios coincide, use the separate constant-map case.
Otherwise choose their attained finite minimum `l>0` and
maximum `b>l`, put `Delta=b-l`, and construct
`beta=(k-l)/Delta` with its proved endpoint witnesses.
Normalize the positive `c` by its positive total. Scalar
updates and the finite means are invariant under this common
mass factor; original marginals are retained in the final
statement.

For positive raw ratios `X,Y`, set

    x=Delta*X/(1+l*X), y=Delta*Y/(1+l*Y).

The pointwise identity
`L_j(x)=(1+k_j*X)/(1+l*X)` proves that the chart column
profiles are projectively the same actual column profiles.
For arbitrary extended `x,y in V`, the extrapolated positive
column factors are `c_j L_j(y)/L_j(x)^2`. A direct finite
sum computation binds their actual positive row update to

    Phi(m)=Delta*rho/[l*(1+rho)+Delta*m],
    Ftilde(x,y)=Phi(Mraw(x,y)),
    Ttilde(t)=Phi(M(t)), rho=r_0/r_1.             (R5)

The denominator in `Phi` is positive on `(0,1)` and its
output lies strictly inside `(0,Delta/l)`. Thus actual row
factors are positive even when the extended reference
coefficient describing a column profile has a negative
component. This extension changes no positive matrix entry.

Define `Darc(q)=h(Ttilde(h_inverse(q)))`. Equations (R3),(R5)
then prove for every real arc pair

    h(Ftilde(h_inverse(q),h_inverse(r)))=Darc(E(q,r)).

The previously frozen deterministic original-history theorem
`OriginalOneSided.original_scalar_spec` supplies the SAME
original `K,r,c,v` and its actual raw scalar recurrence after
its explicit image prefix. Apply the chart and the onto-real
arc to those very scalars. Substitution into the last equality
gives their exact reflected-input recurrence, with the same
initial history and no existence-of-a-start premise. The
row/column gauge representation and its original matrix
identity remain those already proved in `RowRatio` and
`OriginalOneSided`; this new theorem asserts structure,
not convergence of that history.

The planned files live in a fresh `lean/2xn/global_arc_reflection`
directory. Each finite/analytic module is compiled with the
single-thread driver, followed by a frozen full-closure manifest,
a canonical empty-cache rebuild and complete independent source
audits. Partial checkpoints identify their actual compiled
scope. No general two-row convergence, energy decrease,
maximal period, query mutation or README claim is added by
any of these obligations.
