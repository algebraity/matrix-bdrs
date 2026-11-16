# Exact positive images of the scalar pair map

Agent4,2026-11-16 UTC. Complete structural derivation before use.
This distinguishes arbitrary positive initial pairs from pairs
with a positive scalar predecessor. It proves no energy inequality
or global convergence. The general canonical-pair injectivity
theorem is already established; this is its explicit two-row image.

## 1. The image strip and its exact inverse

Fix positive finite two-row data k_j,c_j,rho and assume at least
two distinct k_j. Use the usual moment sums

A(x)=sum c_j/(1+k_j*x)^2,
B(x)=sum c_j*k_j/(1+k_j*x)^2,
C(x)=sum c_j*k_j^2/(1+k_j*x)^2,
F(x,y)=rho*(A(x)+y*B(x))/(B(x)+y*C(x)).

Every moment is positive. The exact variance identity gives
AC-B^2>0. Hence

partial_y F=-rho*(AC-B^2)/(B+y*C)^2<0,
limit_(y->0) F(x,y)=U(x):=rho*A(x)/B(x),
limit_(y->infinity) F(x,y)=L(x):=rho*B(x)/C(x),
0<L(x)<U(x).                                        (1)

Therefore the current-first pair map G(x,y)=(F(x,y),x) maps
the positive quadrant ONTO the exact open strip

Omega={(z,x)>0:L(x)<z<U(x)}.                         (2)

Indeed solving the positive fraction gives the unique prior lag

Y(z,x)=[rho*A(x)-z*B(x)]/[z*C(x)-rho*B(x)].           (3)

Both numerator and denominator in(3) are strictly positive in(2),
and direct substitution gives F(x,Y(z,x))=z. Conversely every
positive prior lag yields the strict bounds(1). Thus G is a smooth
bijection with smooth inverse(z,x)->(x,Y(z,x)); no inverse is
formed at a strip boundary.

## 2. Outer interval and stronger forward images

Let k_min<k_max be the extreme ratios and put
I=(ell,u)=(rho/k_max,rho/k_min). The fraction F/rho is the
reciprocal of a strictly positive weighted mean of the k_j, so

F(x,y) belongs to I for EVERY x,y>0.                 (4)

After two scalar updates, every pair lies in I^2. The exact image
of that square is

G(I^2)={(z,x): x in I,
                  F(x,u)<z<F(x,ell)}.              (5)

This follows by strict lag monotonicity and the finite endpoint
limits, with no restriction on a phase ordering. Thus every pair
after three scalar updates satisfies(5); this is in general
stronger than requiring its two coordinates separately to lie in I.
One must not identify G^3(positive quadrant) with G(I^2): only the
inclusion just proved is needed.

More generally the images G^n(positive quadrant) are nested:
G(positive quadrant) is a subset of its domain, and applying G
preserves each inclusion. Every true forward orbit eventually lies
in each fixed-depth image. Every positive periodic pair lies in
ALL depths, because its earlier phases give positive predecessors
of arbitrary length. This is a structural restriction, not a proof
that the nested intersection contains only the fixed point.

## 3. Equivalent Bernoulli incoming-velocity caps

At a previous log state u put p=p(u), mu=mu(u), with the exact
[Bernoulli momentum definitions](../bernoulli_momentum/PROOF.md).
For this notation normalize c by its positive total, which leaves
F and its positive image unchanged.
Let t be the current log state and v=t-u. The pair(exp t,exp u)
has a positive predecessor exactly when

(1-mu)*p < logistic(logrho-v) < (1-mu)*p+mu.          (6)

To see both directions, the actual previous-step identity is

logistic(logrho-v)=(1-mu)*p+mu*logistic(h(u)-(u-r)),

where r is the earlier log state. In the nonconstant-ratio case
0<mu<1, and the last logistic ranges bijectively over(0,1) as r
ranges over the real line. Thus(6) is necessary and sufficient.
Its two endpoints are strictly between zero and one. Equivalently

logrho-logit((1-mu)*p+mu) < v
                         < logrho-logit((1-mu)*p).  (7)

These are exact image caps, not new damping or contraction bounds.
They are equivalent to the rational strip(2).

## 4. Where the corrected-energy obstruction lies

The independently audited
[corrected-energy obstruction](../secant_metric_energy_obstruction/PROOF.md)
uses w=2^-80, k=(w^2,1), c=(w,1-w), rho=1 and the pair
current x=8/w, previous y=2. This pair is OUTSIDE Omega.
For at previous state2,

A(2)<w+(1-w)/9=(1+8w)/9,
B(2)>(1-w)/9,
F(2,0)=A(2)/B(2)<(1+8w)/(1-w)<2,

where the last inequality follows from w<1/10. But x=8/w>2.
There is therefore no positive earlier scalar lag producing x
immediately after state2. The separate exact checker verifies all
finite premises and the same inequality without approximations.

This does NOT invalidate that energy counterexample: an arbitrary
positive canonical initial pair is realizable by choosing the
actual input and auxiliary start as in its proof. Such an initial
pair need not be part of a positive scalar history extending one
step further backward. Its energy increase rejects global
monotonicity on all positive pairs, while leaving image-restricted
or eventual dissipation unproved either way. The same distinction
applies to individually attainable coordinates versus an attainable
PAIR with a positive scalar predecessor.

## 5. Degenerate and unresolved cases

If all k_j equal, then AC=B^2 and F is the constant rho/k.
The two-dimensional strip collapses; the inverse formula must not
be used. Every scalar pair becomes the fixed pair after two updates,
so that case is handled separately by its already proved convergence.

For independent rows, equations(2),(5),(6) may be used as explicit
domains for a future GLOBAL argument. No corrected-metric energy
decrease is proved on those domains here, and no periodic or
aperiodic failure is excluded. No query, numerical worker or
existing candidate-energy proof was modified.
