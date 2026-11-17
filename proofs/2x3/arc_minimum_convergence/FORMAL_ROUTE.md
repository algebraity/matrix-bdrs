# Full physical formal route, using real-line coordinates and a pullback potential

Agent3, 2026-11-16 UTC. Complete before-use alternative implementation
derivation for the final [convergence proof](PROOF.md), SHA4545e70c.
It proves the same unconditional actual convergence class. The original
proof and its geometric inverse potential are unchanged. This route
uses the exact same energy in inverse-free coordinates and permits an
explicit alternative rate for the general aligned class. That rate is
exactly `1-1/M^2` in the reciprocal subfamily.

## 1. Put both analytic inverses on the real line

Start with the finite positive probability model `c,beta`, where
`0<=beta<=1` and both endpoint values occur. Instead of formalizing
the interval coordinate first, write its globally equivalent
real-line coordinate

    X=exp(w), t=X-1,
    L_j(w)=1-beta_j+beta_j*X>0,
    P_j(w)=beta_j*X/L_j(w) in[0,1].

Endpoint values of `P` are zero and one. With the actual finite
probabilities, define

    a(w)^2=Var_c(P(w)),
    H(w)=integral_0^w sqrt(Var_c(P(v))) dv.

The pair variance identity gives `a(w)^2>=c_i0*c_i1>0`.
Thus `H'>=gamma=sqrt(c_i0*c_i1)>0` globally. Its derivative is
continuous, so the primitive is differentiable on the whole real
line. The mean-value theorem gives `H(w)>=gamma*w` for `w>=0`
and `H(w)<=gamma*w` for `w<=0`. Explicit finite brackets and
the intermediate value theorem prove that `H:R->R` is onto.
Strict monotonicity and surjectivity yield an order isomorphism,
whose inverse is continuous. Its derivative follows from
`HasDerivAt.of_local_left_inverse` and the actual positive `a`.

This is the SAME centered column-log arc as in the global theorem:
`P_j(w)=exp(w)*u_j(exp(w)-1)`, so
`a(w)^2=exp(2*w)*G(exp(w)-1)`. Both primitives vanish at zero;
the chain rule proves `H(w)=h(exp(w)-1)` on the full real line.
The real-line construction therefore supplies the onto-arc fact,
rather than assuming it or restricting reflected velocities.

The actual ordinary beta mean remains

    m(w)=Q(t)/H0(t), t=exp(w)-1,
    H0(t)=sum c_j/(1+beta_j*t),
    Q(t)=sum c_j*beta_j/(1+beta_j*t).

It lies strictly between zero and one and has strictly negative
derivative. To construct its inverse with no interval-valued
inverse derivative, define the increasing real function

    Z(w)=log(H0(t)-Q(t))-log(Q(t))
        =-logit(m(w)).

It has positive derivative, and it is onto. Here are explicit
global bounds proving the latter. For `w>=0`, termwise
`beta/L<=1/exp(w)` and `H0-Q>=c_i0` give
`Z(w)>=w+log(c_i0)`. For `w<=0`, termwise
`(1-beta)/L<=1` and `Q>=c_i1/exp(w)` give
`Z(w)<=w-log(c_i1)`. Choosing sufficiently large positive
and negative real brackets proves surjectivity by continuity.
Package `Z` as a real order isomorphism. Its continuous inverse
has derivative `1/Z'`, proved by the same inverse API. Recover
the original mean inverse by applying this inverse to
`log(1-m)-log(m)`. Thus it is the actual ordinary mean that
is inverted, and every inverse used has a proved global range.

## 2. Bind the matched reflection and its finite covariance proof

For any real current and previous Hilbert coordinates `w,v`,
form the actual positive extrapolated column weights

    alpha_j=c_j*L_j(v)/L_j(w)^2,
    N=sum alpha_j, B=sum beta_j*alpha_j.

The endpoint witnesses give `0<B<N`. Define the unique matched
Hilbert input explicitly by

    Rw(w,v)=Z_inverse(log(N-B)-log(B)).

The log/odds equality and positive sums prove that its ordinary
mean is exactly `B/N`. At `v=w`, uniqueness gives `Rw=w`.
Every point `exp(Rw)-1` lies in `(-1,infinity)`.

Now instantiate the fully derived finite SOS in the
[global formal route](../../2xn/global_arc_reflection/FORMAL_ROUTE.md)
with

    x=exp(w)-1, y=exp(v)-1, R=exp(Rw)-1.

All positivity, probability mass and common-mean premises
are discharged by these actual definitions. Generic algebra
lemmas are intermediate tools only. The mean inverse chain
rule gives the actual derivative of `Rw`; covariance Cauchy
and the SAME-residual square gap give the exact arc lag bound.
With `q=H(w)`, `r=H(v)`, define

    E(q,r)=H(Rw(H_inverse(q),H_inverse(r))).

Then globally `E(q,q)=q`, `-1<=E_r<0`, and

    E(q,r)=q+theta(q,r)*(q-r), 0<=theta<=1.

For a nonzero lag and three distinct support values one has
`0<theta<1`. Only the weak bounds are needed by the energy
client. They are proved for the actual `E`, rather than
passed as an unverified property of a physical model.

## 3. Prove a uniform actual Hilbert-diagonal slope

For positive physical endpoint ratios `l<b`, set `Delta=b-l`
and `rho=r0/r1>0`. The exact normalized positive-row update is

    Phi(m)=Delta*rho/[l*(1+rho)+Delta*m],
    S(w)=log(1+Phi(m(w))).

This equality follows from the actual positive row sums of the
extrapolated `c/L`, with normalized kernel rows `(k,1)`.
The column gauge `K_1j` is accounted for in the original
history representation and is not dropped from that input.

For an elementary finite-moment bound, use the exact identity

    Q*(H0-Q)-(1+t)*G
       =sum c_j*beta_j*(1-beta_j)/(1+beta_j*t)^2>=0.

Consequently `0<-m'(w)<=m*(1-m)`. Put `a=l*(1+rho)>0`
and `U=a+Delta*m`. Direct differentiation gives

    S'(w)=rho*Delta^2*(-m'(w))/[U*(U+rho*Delta)]>0.

The exact denominator gap is

    U*(U+rho*Delta)-rho*Delta^2*m*(1-m)
      =a*(a+rho*Delta)+2*a*Delta*m
                              +(1+rho)*Delta^2*m^2.

Since `0<m<1`, the denominator is at most
`Dmax=(a+Delta)*(a+(1+rho)*Delta)`. Thus a fully explicit
global bound, justified without an outside projective
contraction theorem, is

    0<S'<=kappa_alt:=1-a*(a+rho*Delta)/Dmax<1.      (F1)

Also `kappa_alt>0`, since `Delta>0` makes `Dmax` strictly
larger than the subtracted positive numerator. The main
analytic paper supplies another legitimate bound `1-l/b`.
The general formal client may use (F1) and must name its
rate accordingly. For `rho=1,l=1/M,b=M`, (F1) simplifies
exactly to `kappa_alt=1-1/M^2`.

## 4. The actual three-class speed and aligned fixed point

The support takes exactly the values `(0,s,1)`, `0<s<1`,
with grouped positive probabilities `(A,B,C)`, `A+B+C=1`.
Prove the finite grouping identity once: any scalar function
of the ratio has sum `A*f(0)+B*f(s)+C*f(1)`. It follows
directly by splitting each original column into its attained
class. This preserves every actual mean and update.

Writing `p=s*exp(w)/(1-s+s*exp(w))`, expansion gives

    a(w)^2=A*C+A*B*p^2+B*C*(1-p)^2
      =B*(A+C)*(p-C/(A+C))^2+A*C/(A+C)>0.

The unique speed minimum is at
`w0=log(C*(1-s)/(A*s))`. The actual balanced-at-minimum
hypothesis proves `S(w0)=w0` through the literal row
equilibrium equation. It is a finite parameter constraint,
not a convergence assumption. From (F1), the mean-value
theorem gives that `S(w)` lies between `w` and `w0`, on
their same side. Monotonicity of `p` and its displayed
squared distance to its minimum prove

    a(S(w))<=a(w).

Define on ALL real arc inputs

    sigma(q)=H(S(H_inverse(q))).

The actual chain rule gives
`sigma'(H(w))=a(S(w))*S'(w)/a(w)`, hence

    0<sigma'(q)<=kappa_alt<1 everywhere,
    sigma(q_star)=q_star, q_star=H(w0).           (F2)

The derivative is continuous, because every finite sum,
positive square root and actual inverse used above is
continuously differentiable on its proved domain. There
is no lower positive uniform derivative assumption.

## 5. Use the SAME energy with no further inverse construction

Let `mu(q)=sigma'(q)`, `f(q)=q-sigma(q)` and define

    V(q)=integral_(q_star)^q mu(r)*f(r) dr.

Only the already compiled GENERIC derivative/potential
primitives in `PullbackOutputPotential` are reused; the
old unfinished physical OUTPUT-energy client stays inactive.
For `m=1/kappa_alt-1>0`, the derivative argument there
proves, for every real `x,y`,

    V(y)+f(y)*(sigma(x)-sigma(y))
          +(m/2)*(sigma(x)-sigma(y))^2<=V(x).    (F3)

Indeed the derivative of
`f-m*sigma=q-(1+m)*sigma` is
`1-mu/kappa_alt>=0`. Differentiating the supporting
expression gives `mu(r)` times the corresponding monotone
difference, proving (F3) on both sides of its support point.
This includes zero-slope limits and needs no global inverse
of `sigma`. Here the actual slope is positive, but no division
by it enters (F3).

We have `V(q_star)=f(q_star)=0`. The existing elementary
potential estimates from (F3) give

    (m/2)*(sigma(q)-q_star)^2<=V(q),
    2*m*V(q)<=f(q)^2.

The pullback energy is

    En(x,prev)=V(x)+(sigma(x)-sigma(prev))^2/2.

For any real step inputs `prev,x,y` satisfying the damped
implicit identity

    f(y)=theta*(sigma(x)-sigma(prev))
                                  -(sigma(y)-sigma(x)),
    0<=theta<=1,

substitute (F3) and expand squares. The exact estimate is

    En_old-En_next>=f(y)^2/2
       +(m/2)*(sigma(y)-sigma(x))^2
       +((1-theta^2)/2)*(sigma(x)-sigma(prev))^2
       >=m*En_next.

Thus `En_next<=kappa_alt*En_old` and the full sequence of
output positions `sigma(a_n)` converges to `q_star`. This
is the analytic paper's inverse-potential energy: the
primitive above equals that inverse potential at `sigma(q)`
by the chain rule and common zero at the fixed point.
No vanishing-forcing premise is introduced or discharged
by an unrelated bound.

## 6. Derive the recurrence from the SAME actual history

Let `q_n` be the arc coordinate of ANY positive physical
scalar history. The actual matched-input identity gives

    q_(n+2)=sigma(E(q_(n+1),q_n)).

Define `a_n=E(q_(n+1),q_n)`. Then
`sigma(a_n)=q_(n+2)`, and the ACTUAL reflection gives,
for every nonnegative integer `n`,

    a_(n+2)=sigma(a_(n+1))
              +theta_n*(sigma(a_(n+1))-sigma(a_n)),
    0<=theta_n<=1.

Subtracting `sigma(a_(n+2))` is exactly the damped
implicit identity in Section 5. Its geometric energy
bound therefore proves convergence of the whole actual
arc history after this explicit two-image reindexing.
Continuity of `H_inverse`, the exponential and the
physical chart inverse at the interior balanced point
gives convergence of the actual positive raw scalar.

Finally the already frozen deterministic reduction
`OriginalOneSided.original_scalar_spec` constructs that
very history for the prescribed original `K,r,c,v`,
using cumulative seeds `Q0=1/v,Q1=1`. Its single-history
limit-transfer theorem yields positive limiting row and
column factors, both equal-total prescribed marginals
and convergence of the SAME original matrix sequence.
There is no universal scalar-convergence hypothesis,
choice of another input, or periodic-start assumption.

## 7. Concrete reciprocal family and frozen verification scope

For `M>1,eta>0`, the normalized ratios and probabilities
are `(1/M,1,M)` and `(1,eta,1)/(2+eta)`, with equal rows.
The exact finite identities give `s=1/(M+1)`, `A=C`,
the balanced raw scalar `1`, and
`(1+M)/(1+1/M)=M=C*(1-s)/(A*s)`.
They discharge every alignment and positivity premise
of the preceding actual theorem. Original column gauges
and copies inside each class may be retained throughout.
The corresponding arc-pair energy rate is `1-1/M^2`.

New sources are compiled serially with one compiler.
The final closure must include the actual model/chart,
mean and arc inverses, SOS-derived actual reflection,
aligned speed/diagonal estimate, damped pullback energy
and the physical original-history and reciprocal clients.
No abstract conditional sublemma alone is reported as
that completed theorem. A full source manifest, canonical
empty-cache rebuild, standard-axiom check and independent
semantic audits precede machine-checked promotion.
The production anti-eight query and all prior frozen
packages remain unchanged until their separate literal
applicability gate. This restricted convergence theorem
does not settle general `2x3`, `2xn`, `3xn` or `mx3`.
