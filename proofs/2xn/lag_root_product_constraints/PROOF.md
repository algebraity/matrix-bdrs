# New product constraints from the monotone lag-fixed root

Coordinator, 2026-11-16 UTC. Complete analytic proof before use or
finite calibration. Agent2 independently checked the three ordered
six-word cuts and supplied the two additional fixed-point bounds.
No existing query or frozen result is edited. Independent reviews and
specialized formal binding remain separate.

## 1. The physical lag-root map

Fix a finite positive two-row scalar model with k_j,c_j,rho>0 and

    F(x,y)=rho*(A(x)+y*B(x))/(B(x)+y*C(x)),
    (A,B,C)(x)=sum_j c_j*(1,k_j,k_j^2)/(1+k_j*x)^2.

If every k_j is equal, F is constant and there is no nonconstant
periodic word. Hence assume at least two distinct ratios. Then
A*C>B^2 by the strict finite weighted variance identity. The
[temporal-order proof](../six_cycle_ordering/PROOF.md), Section2,
proves that F is strictly increasing in x, strictly decreasing in y,
and y*F(x,y) strictly increasing in y. All denominators are positive.
For completeness the last two comparisons, at0<u<v, are

    F(x,u)-F(x,v)
      =rho*(v-u)*(A*C-B^2)/[(B+u*C)*(B+v*C)]>0,
    v*F(x,v)-u*F(x,u)
      =rho*(v-u)*[A*B+(u+v)*B^2+u*v*B*C]
          /[(B+u*C)*(B+v*C)]>0.

For every current x>0 define Q(x)>0 by F(x,Q(x))=Q(x).
Its existence and uniqueness follow from the quadratic

    C(x)*Q(x)^2+(1-rho)*B(x)*Q(x)-rho*A(x)=0:       (1)

the leading coefficient is positive, constant term negative, so the
two roots are real with opposite signs. Equivalently F(x,y)-y is
strictly decreasing and has opposite signs near zero and infinity.

Q is strictly increasing. If x1<x2, then
F(x2,Q(x1))-Q(x1)>0, so the strictly decreasing function
F(x2,y)-y has its root strictly above Q(x1). This also proves
nonstrict monotonicity when x1=x2. The construction uses the SAME
physical measure and rho at every x. It is exactly exp(R_rho(log x))
in the [central damping proof](../central_damping_form/PROOF.md),
but the argument here does not require hyperbolic functions.

## 2. The lag root lies between a geometric mean and the next state

At one actual transition z=F(x,y), suppose first z>y. Since
F(x,y)-y>0 and F(x,z)-z<F(x,y)-z=0, uniqueness gives

    y<Q(x)<z.

Strict increase of v*F(x,v), with y<Q(x), now gives

    y*z=y*F(x,y)<Q(x)*F(x,Q(x))=Q(x)^2.

Consequently

    sqrt(y*z)<Q(x)<z           when z>y.            (2)

If z<y, the same argument reverses the two comparisons and yields

    z<Q(x)<sqrt(y*z)           when z<y.            (3)

When z=y, Q(x)=y exactly. Every square root here is the unique
positive real square root. Squaring positive comparisons preserves
strict order. Equations(2)-(3) also follow from the exact central
damping identity, but no estimate on its damping size is needed.

## 3. Three all-marginal six-word product cuts

Every physical nonconstant six-word can, after cyclic rotation and
possibly exchanging the rows, be given the known temporal order

    0<a<=f<b<s_star<e<c<=d,                         (4)

where s_star is the unique actual scalar fixed point. Section1 of
the temporal-order proof supplies this orientation for arbitrary rho.
Endpoint repetitions a=f and c=d remain allowed. Apply(2)-(3) to
the six phase equations for word(a,b,c,d,e,f).

At current a, previous f and next b give Q(a)^2>b*f. At current f,
previous e and next a give Q(f)^2<a*e. Since a<=f and Q is
increasing, Q(a)<=Q(f). Thus

    b*f < a*e.                                     (5)

At current c, previous b and next d give Q(c)^2>b*d. At current d,
previous c and next e give Q(d)^2<c*e. Since c<=d,

    b*d < c*e.                                     (6)

At current b, previous a and next c give Q(b)^2>a*c. At current e,
previous d and next f give Q(e)^2<d*f. Since b<e,

    a*c < d*f.                                     (7)

All six neighboring comparisons used in(2)-(3) are strict by(4),
regardless of the permitted endpoint repetitions. Therefore(5)-(7)
are strict even when a=f or c=d. These inequalities hold for EVERY
positive rho and every finite positive column measure.

## 4. Two additional cuts using the common physical fixed point

By definition Q(s_star)=s_star. Strict increase of Q and b<s_star<e
therefore imply

    Q(b)<s_star<Q(e).

Combining with the phase bounds just used gives

    a*c < s_star^2 < d*f,
    b^2 < s_star^2 < e^2.                           (8)

In particular, two further necessary polynomial inequalities are

    a*c < e^2,             b^2 < d*f.               (9)

More precisely a hypothetical fixed point must lie in the open
interval whose squared endpoints are max(a*c,b^2) and min(d*f,e^2).
Equation(7) is already one of the compatibility conditions for that
interval; the other nontrivial ones are(9), while b^2<e^2 follows
from temporal order.

After common-state normalization a=1, the five new cuts are

    b*f<e, b*d<c*e, c<d*f, c<e^2, b^2<d*f.          (10)

They are homogeneous in the unnormalized variables and survive
positive common-state scaling. They supplement the earlier ordered
word and three opposite-product response constraints. No claim of
independence from every other polynomial response guard is needed.

## 5. A checked exclusion scope and its limits

For example the ordered word(1,3,10,18,6,2) satisfies all three older
normalized opposite-product inequalities

    b*d*f^2<e*c^2, b*e^2<f*c^2, c*f^2<e*b^2.

Their exact values are

    216<600, 108<200, 40<54.

But b*f=e, so(5) excludes this word at EVERY rho and column count.
The neighboring positive word(1,3,10,18,11/2,2) also satisfies the
older normalized comparisons and all four other new cuts; it has
b*f>e and is likewise excluded. Strict inequalities persist in an
open neighborhood of the latter word. These are exclusions of
prescribed scalar profiles, not examples of actual periodic orbits.

The proof does not show that the remaining six-word cone is empty,
exclude any other period, find a periodic matrix, or prove global
two-row convergence. Existing physical query inputs remain frozen.
A future strengthened query must receive its own full source/input
review and preserve the distinction between necessary-state SAT and
an actual physical witness.

## 6. Exact finite calibration

A separate rational checker verifies the positive-moment and monotonic
identities, calibrates the root location using rational bounds on its
unique positive quadratic root, and checks the stated fixed-word
comparisons. It uses no numerical square roots or floating-point
transcendental calculation. These finite controls supplement the
universal monotonicity proof; they do not establish existence of a
physical cycle or a solver conclusion. Specialized Lean binding is
separate from this analytic argument.
