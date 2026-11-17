# The compatible-pair target for the direct logit-force energy

Agent2, 2026-11-16 UTC. Complete conditional reduction and exact
paid-turn identity, written before any implementation or guidance.
This concerns the DIRECT logit-force energy from the
[directed work law](PROOF.md), not the previously refuted OUTPUT
energy. It does not assert that predecessor compatibility restores
energy descent. The unresolved target is stated in Section 5.

## 1. The exact positive-predecessor strip

Normalize positive column masses c_j to probabilities. Fix positive
ratios k_j with at least two distinct values and rho=r0/r1>0. Put

    A(x)=sum_j c_j/(1+k_j*x)^2,
    B(x)=sum_j c_j*k_j/(1+k_j*x)^2,
    C(x)=sum_j c_j*k_j^2/(1+k_j*x)^2,
    F(x,y)=rho*[A(x)+y*B(x)]/[B(x)+y*C(x)].     (1)

Weighted Cauchy is strict: A(x)C(x)>B(x)^2 for every x>0.
Consequently F is strictly decreasing in its positive lag and its
exact range at a fixed current y is

    rho*B(y)/C(y)<F(y,w)<rho*A(y)/B(y), w>0.

The intermediate value theorem, or the explicit inverse, proves
that a pair (x,y) has a positive predecessor if and only if

    rho*B(y)/C(y)<x<rho*A(y)/B(y).              (2)

Its UNIQUE earlier lag is

    w=[rho*A(y)-x*B(y)]/[x*C(y)-rho*B(y)]>0.   (3)

Both numerator and denominator are strictly positive under (2).
Thus checking each coordinate against the absorbing interval alone
is insufficient. The new unequal-row all-pair obstruction lies
outside (2), as proved in its separate analytic guard.

There is an equivalent exact log-state description. For

    p(u)=sum_j c_j*k_j*exp(u)/(1+k_j*exp(u)),
    alpha(u)=[sum_j c_j*P_j(u)*(1-P_j(u))]
                                      /[p(u)*(1-p(u))],
    ell=log rho, v=log x-log y, u=log y,

the moment identities give

    A(y)=(1-p)*(1-alpha*p),
    y*B(y)=alpha*p*(1-p),
    y^2*C(y)=p*[1-alpha*(1-p)].

Hence (2) is EQUIVALENT to

    ell+log[alpha*(1-p)/(1-alpha*(1-p))]
       <v<ell+log[(1-alpha*p)/(alpha*p)],       (4)

where p,alpha are evaluated at the PREVIOUS log state u. All
logarithm arguments are positive. Formula (4) retains the SAME
kernel between the previous and current states; it does not treat
the previous slope and probability as independent parameters.

The strip can also be expressed entirely at the CURRENT column
probabilities while keeping their common physical measure. This
equivalent form was supplied independently by Agent4. Put

    P_j=k_j*x/(1+k_j*x), a=rho/(1+rho),
    E=x/y, D_j=E*(1-P_j)+P_j>0.

Then (2) is exactly the pair of strict constraints

    sum_j c_j*P_j*(P_j-a)/D_j^2>0,
    sum_j c_j*(1-P_j)*(P_j-a)/D_j^2<0.          (4a)

Indeed `x*C(y)-rho*B(y)` equals the first sum times
`E^2*(1+rho)/x`, and `rho*A(y)-x*B(y)` equals the
NEGATIVE of the second sum times `E^2*(1+rho)`. The factors
are positive. These formulas retain information beyond choosing
the current first two moments and the incoming velocity separately.

## 2. A compact invariant compatible-pair set

Let l=min_j k_j and b=max_j k_j. The reciprocal weighted-mean
formula sends every positive pair strictly into

    I=[L,U]=[rho/b,rho/l].

Let G(x,y)=(F(x,y),x), D0=I^2 and D1=G(D0). Two pair steps
send any positive scalar seed into D0, and a third sends it into
D1. Continuity makes D1 compact. Since G(D0) is contained in
D0, G(D1) is contained in D1. Strict lag monotonicity gives the
exact closed description

    D1={(x,y):y in I, F(y,U)<=x<=F(y,L)}.       (5)

Every point of D1 is strictly inside the open strip (2), including
its closed image boundaries, because 0<L<=U<infinity. A point in
(2) need not lie in D1: (2) permits any positive older lag, whereas
(5) requires one in the fixed absorbing interval. The actual
original scalar history is covered after its unchanged finite
profile prefix and these three pair steps.

## 3. The direct energy and a fixed-point-free drift formula

Define the ordinary diagonal and shifted force by

    T(X)=F(X,X)
      =rho*[sum_j c_j/(1+k_j*X)]
                    /[sum_j c_j*k_j/(1+k_j*X)],
    phi_ell(t)=log(exp(t)/T(exp(t)))
              =logit(p(t))-ell.

The force is strictly increasing with derivative alpha(t) in
(0,1), and has a unique zero t_star. Set

    W_ell(t)=integral_(t_star)^t phi_ell(r)dr>=0,
    E_G(t,u)=W_ell(t)+(t-u)^2/2.

For a positive pair (x,y), put z=F(x,y). The exact drift is

    E_G(log z,log x)-E_G(log x,log y)
      =integral_(log x)^(log z)
                        log[exp(r)/T(exp(r))]dr
        +[log(z/x)^2-log(x/y)^2]/2.             (6)

No fixed-point approximation is needed to evaluate a drift. The
potential's additive normalization cancels. This formula concerns
raw log velocities; replacing them by differences of log T would
produce the distinct OUTPUT energy.

## 4. Every actual reversal or rest pays this energy

At a fixed positive current x, differentiating (1) in log y gives

    -partial_(log y) log F(x,y)
      =y*[A(x)C(x)-B(x)^2]
                      /[(A(x)+yB(x))*(B(x)+yC(x))]
      =beta(x,y) in(0,1).                      (7)

Strict positivity is weighted Cauchy. The upper bound follows
because the positive denominator minus the numerator in (7) is

    A(x)B(x)+2yB(x)^2+y^2B(x)C(x)>0.

Let t=log x,u=log y,v=t-u,d=log F(x,y)-t and
G0=phi_ell(t). Integrating (7) along the finite lag segment gives

    d=-G0+beta_bar*v, 0<beta_bar<1,             (8)

where beta_bar is the average of beta(exp(t),exp(t-r)) for r
between 0 and v. At v=0 choose its diagonal value; the product
beta_bar*v is zero, so (8) remains exact.

The fundamental theorem of calculus gives the exact nonnegative
curvature remainder

    D(t,d)=integral_0^d(d-r)*(1-alpha(t+r))dr,
    W_ell(t+d)-W_ell(t)
                =G0*d+d^2/2-D(t,d).            (9)

For d<0 the integral is oriented: both d-r and the reversed
integration orientation change sign, so D is still positive.
Equivalently use the integral on the unordered segment with the
nonnegative triangular weight. Since 0<alpha<1, D(t,d)>0 for
d!=0, and D(t,0)=0. Combining (8),(9) gives the exact work law

    Delta E_G=beta_bar*v*d-v^2/2-D(t,d).        (10)

Thus every reversal, v*d<=0, has strictly negative drift unless
both velocities vanish. For incoming rest v=0,d!=0 its loss is
D(t,d)>0. For outgoing rest d=0,v!=0 its exact loss is v^2/2.
If both vanish, (8) gives G0=0, so the pair is fixed. This law
holds for ALL positive pairs and row ratios, without an image
assumption. On the fixed compact log absorbing interval, write
alpha_bar=max alpha<1. If t and t+d are in that interval, then

    D(t,d)>=(1-alpha_bar)*d^2/2.

In particular every reversal pays at least
v^2/2+(1-alpha_bar)*d^2/2. These statements do not assume that
successive same-direction work is nonpositive.

## 5. The precise remaining compatible-pair target

The already proved directed law gives strict E_G descent whenever
ell*d<=0 at a nonfixed pair. Equation (10) also gives it at every
turn or rest. Consequently the following is the ONLY additional
pointwise assertion needed for strict descent throughout D1:

    Delta E_G<0 at every (x,y) in D1 such that
           ell*d>0 and v*d>0.                  (11)

Assertion (11) is UNPROVED. Predecessor compatibility has not been
shown to imply it. The old OUTPUT-image counterexample does not
refute (11), because that energy differs from (6). Conversely,
the new unequal direct-energy guard outside (2) cannot refute it.
If (11) fails at a certified compatible pair, this one-step target
is rejected; that alone would not reject convergence or a genuine
full-excursion budget. No progressively deeper image target is
proposed here.

Here is the complete conditional global implication, including
aperiodic histories. If (11) holds for a fixed nonconstant model,
the nonnegative E_G values strictly descend on compact invariant
D1 except at (exp(t_star),exp(t_star)). They converge to a finite
limit. Successive drops therefore tend to zero. Every accumulating
pair has zero drop by continuity and must be that fixed pair.
Compactness then gives convergence of the entire scalar history.
The exact original Q/Z profile completion from the balanced global
proof applies unchanged at arbitrary row targets. Restore the
ORIGINAL unnormalized r,c at this point: its equilibrium satisfies
sum c_j*k_j*x_star/(1+k_j*x_star)=r0, giving positive
row/column scaling factors and BOTH ORIGINAL marginals. Constant
ratios give a constant scalar map and converge separately.

This is a complete conditional reduction, not the missing universal
inequality, an implementation, a numerical sign result, a solver
cut or a claim of convergence for unequal target rows. All existing
proofs and live solver inputs remain unchanged.
