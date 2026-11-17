# A common moment extremum for predecessor feasibility and energy injection

Agent2, 2026-11-16 UTC. Complete algebraic reduction before use.
This proves a sharp necessary predecessor bound using the SAME
current moments that determine the actual outgoing state and its
forward force envelope. The final scalar inequality in Section 6
is UNPROVED. No sample, solver, numerical energy test or claim of
unequal-row convergence is introduced.

## 1. The remaining orientation and its exact current data

The directed and paid-turn laws leave only a same-sign jump with
`ell*d>0`, where ell=log rho. Exchanging the two physical rows
replaces all raw log states by their negatives and rho by its
reciprocal, preserving the direct energy after translation of its
potential. Thus it suffices to investigate

    rho>1, v=log(x/y)>0, E=exp(v)>1, d=log(z/x)>0.

At the CURRENT positive scalar x put

    P_j=k_j*x/(1+k_j*x) in(0,1),
    p=sum c_j*P_j in(0,1),
    alpha=sum c_j*P_j*(1-P_j)/[p*(1-p)] in(0,1),
    q=alpha*p in(0,p), a=rho/(1+rho) in(0,1).

Column masses are probabilities and the ratios are nonconstant.
Their exact second moment is

    sum c_j*P_j^2=p-alpha*p*(1-p)=p-q*(1-p).    (1)

The positive-predecessor strip from the preceding companion
requires, in particular,

    sum_j c_j*f_a(P_j)>0,
    f_a(s)=s*(s-a)/[E-(E-1)*s]^2.              (2)

The other strip constraint is retained in the full physical
problem but is not needed for the NECESSARY bound proved below.

## 2. The endpoint-one two-atom law has exactly these moments

Define a probability law R on the two points q and 1 by

    R({q})=(1-p)/(1-q),
    R({1})=(p-q)/(1-q)=p*(1-alpha)/(1-q).       (3)

Both masses are strictly positive. Its first moment is p and its
second is `(1+q)*p-q=p-q*(1-p)`, exactly (1). Therefore R and
the actual current column law have the same expectations of EVERY
quadratic polynomial. The point 1 is an extremal probability, not
an entry asserted to occur in a finite strictly positive kernel.

## 3. A strict quadratic Hermite majorant on the entire unit interval

Let h=E-1>0 and zeta=E/h>1, so

    f_a(s)=[1+(a-2*zeta)/(zeta-s)
                   +zeta*(zeta-a)/(zeta-s)^2]/h^2.

Let Q be the unique quadratic polynomial tangent to f_a at q and
equal to f_a at 1. Explicitly,

    Q(s)=f_a(q)+f_a'(q)*(s-q)+C*(s-q)^2,
    C=[f_a(1)-f_a(q)-f_a'(q)*(1-q)]/(1-q)^2.

Direct subtraction, or the elementary divided differences of
the two reciprocal kernels, gives for s distinct from q and 1

    f_a(s)-Q(s)=(s-q)^2*(s-1)*K(s)
                   /[h^2*(zeta-s)*(zeta-q)^2*(zeta-1)],

    S(s)=1/(zeta-s)+2/(zeta-q)+1/(zeta-1),
    K(s)=a-2*zeta+zeta*(zeta-a)*S(s).           (4)

For completeness, the divided difference of `(zeta-s)^-1`
at the four nodes s,q,q,1 is the reciprocal of the product in
(4); that of `(zeta-s)^-2` is S(s) times that reciprocal.
These formulas follow by subtracting fractions at distinct nodes
and differentiating at the repeated node q. They also follow
immediately by clearing the positive common denominator in (4).
The remainder extends continuously to the repeated nodes.

Every denominator in (4) is positive for 0<=s<=1. Moreover
`zeta*S(s)>1`, so K decreases with a. Its value at a=1 is

    K_1(s)=1-zeta+zeta*(zeta-1)
                            *[1/(zeta-s)+2/(zeta-q)]
           >=1-zeta+3*(zeta-1)=2*(zeta-1)>0.   (5)

The inequality uses s,q>=0. Since a<1, K(s)>0 as well.
Consequently

    f_a(s)<=Q(s), 0<=s<=1,

with equality only at q and 1. Matching the quadratic moments
in Section 2 now proves the sharp majorization

    sum_j c_j*f_a(P_j)<E_R[f_a(P)].            (6)

Strictness holds for the actual finite nonconstant law: all its
P_j are strictly below 1, and they cannot all equal q. In the
endpoint two-atom limit R, the inequality becomes equality.
No convexity assumption on f_a or its third derivative is used.

## 4. An explicit necessary bound on the row ratio

Put D_q=E-(E-1)*q>0. From (2),(6), the endpoint law must
satisfy E_R[f_a]>0. Its expectation is

    [p*(1-alpha)*(1-a)
             +(1-p)*q*(q-a)/D_q^2]/(1-q)>0.

Since a=rho/(1+rho), rearranging only positive denominators gives
the NECESSARY inequality

    rho<rho_max(p,alpha,E),
    rho_max=[p*(1-alpha)*D_q^2+(1-p)*q^2]
                                    /[(1-p)*q*(1-q)]. (7)

The denominator is strictly positive. This is a necessary
condition for an actual positive predecessor, not a replacement
for the full strip or a sufficient realizability condition.

## 5. The SAME endpoint law attains the forward force envelope

Evolve the two current probabilities q and 1 under a forward raw
log displacement r. The finite one becomes

    Q(r)=q*exp(r)/(1-q+q*exp(r)),

while the endpoint-one probability remains 1. With the masses in
(3), the resulting mean p_R(r) satisfies exactly

    logit(p_R(r))=logit(p)+log(1-alpha+alpha*exp(r)). (8)

One can check (8) by substituting (3); the constant and exponential
terms in its odds are respectively
`p*(1-alpha)/(1-p)` and `p*alpha*exp(r)/(1-p)`.
Thus the same moment extremum in (6) is precisely the endpoint-one
model attaining the sharp FORWARD force envelope at current p,alpha.

The actual next log displacement is determined by only p,alpha,v:

    m=alpha*p+(1-alpha)*p/[E*(1-p)+p],
    d=log(rho)-logit(m)>0,
    G0=logit(p)-log(rho).                      (9)

This is the exact physical response, not an approximation by R.
Using the strict physical envelope on the whole forward segment
gives the strict actual energy upper bound

    Delta E_G<Q(p,alpha,E,rho),
    Q=G0*d+J_alpha(d)+(d^2-log(E)^2)/2,
    J_alpha(d)=integral_0^d log(1-alpha+alpha*exp(r))dr. (10)

For the formal endpoint model in (8), the potential part of (10)
is an equality. No finite positive physical kernel with an infinite
ratio is claimed. Its role is the common analytic extremum, not a
new convergence family or an approximate trajectory.

## 6. The remaining scalar inequality, with its exact scope

The following scalar statement would close the compatible bad
same-sign step, and hence the full unequal-row theorem by the
preceding compactness reduction:

    Q(p,alpha,E,rho)<=0 whenever
       0<p,alpha<1, E>1, rho>1,
       d from (9) is positive, and rho<rho_max in (7). (11)

Statement (11) is OPEN here. The work above neither assumes its
sign nor infers it from two-column convergence. It is a relaxation:
the other predecessor inequality and finite-kernel restrictions
were discarded in deriving (7). If (11) is false, that would not
automatically refute physical compatible-pair descent, because
those discarded conditions would need to be restored. Conversely,
if (11) is proved, (6)--(10) make it apply to every actual positive
two-row kernel in the remaining orientation, with no column-count
or contrast restriction and no period assumption.

This isolates one coupled analytic obligation. It is not a solver
assertion, a positive/negative numerical energy indication, or a
proof of the unresolved scalar sign.
