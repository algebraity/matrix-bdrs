# Any strict three-label trace failure has an interior stationary witness

Root, 2026-11-17 UTC. Complete finite derivation BEFORE use.
This concerns the enlarged all-positive-prior trace comparison, not an
actual BDRS orbit. No inequality sign, solver or convergence result is
inferred. All independent mathematical gates are required before use.

## 1. Fixed data and the precise minimization

Fix a strictly positive symmetric stochastic three-by-three matrix P.
Set m=min_ij Pij>0. For positive probability vectors z,p define

    A_z(p)=sum_i z_i*(Pp)_i^2/p_i,
    B_z(p)=(P^2 z) dot p>0,
    lambda(z)=min_(p>0,sum p=1) A_z(p)/B_z(p),
    w=Pz, h=P(1/w), rho=z*h,
    F(z)=log lambda(z)-(1/4)*sum_i log rho_i.       (1)

The minimum exists uniquely in the positive simplex, as proved below.
The inverse-M assumption is NOT needed for this reduction. It can be
imposed afterward to study that narrower finite class. All probabilities,
traces and rho retain this SAME P,z,p.

## 2. The minimizing prior exists, is unique and is smooth

For fixed positive z put v=P^2z. The ratio A/B is unchanged by one
positive common scaling of p, so minimize A on the slice v dot p=1.
Its nonnegative closure is compact and sum p>=1/max v. Every Pp
coordinate is therefore at least m/max v. At a boundary approach at
least one p_i tends to zero with z_i>0, forcing A to infinity. Thus
the minimum is attained in the strictly positive interior.

Writing C=diag(Pp/p)-P, direct second differentiation gives

    D^2 A_z(p)[b,b]=2*sum_i (z_i/p_i)*(Cb)_i^2.     (2)

The symmetric matrix diag(p)*C*diag(p) is the connected graph
Laplacian with edge weights p_i*Pij*p_j>0. Consequently ker C=span(p).
No nonzero tangent to v dot p=1 can be proportional to p. The Hessian
is strictly positive on that tangent; integration along positive line
segments proves uniqueness on this slice, hence uniqueness after the
probability normalization sum p=1.

Let p(z) denote that probability minimizer and f(p,z)=A_z(p)/B_z(p).
At its constrained probability minimum grad_p f is proportional to
ones. Degree-zero homogeneity in p gives p dot grad_p f=0, so in fact
grad_p f=0. Equivalently grad_p A=lambda*grad_p B. At this point

    D^2_pp f=D^2_pp A/B,                             (3)

since B is linear in p and all quotient-gradient terms vanish.
By(2) it is strictly positive on sum b=0. The ordinary implicit
function theorem applied to the two constrained first derivatives
therefore gives a smooth positive critical prior near every positive z.
Every positive critical prior is the global minimizer: convexity of A
and grad A=lambda grad B imply A(q)>=lambda B(q) for every q>0.
Thus these local smooth branches are precisely p(z). Both p(z) and
lambda(z) are smooth on the positive z simplex. The same construction
on the full positive z cone is invariant under common scaling of z.

## 3. A data-derived compact box contains every negative comparison

For probability p, every (Pp)_i>=m and p_i<=1. Thus A_z(p)>=m^2.
Since P^2z is a probability vector, B_z(p)<=1. Taking p=ones/3
gives A/B=1. Therefore, for EVERY positive probability z,

    m^2<=lambda(z)<=1.                              (4)

Also w_i>=m and h_i<=1/m, so rho_i<=z_i/m. Symmetry gives

    sum_i rho_i=z dot P(1/(Pz))=3,
    product_i rho_i<=product_i z_i/m^3.             (5)

In particular the quarter-product threshold is at most one. If ANY
positive probability comparison p has A_z(p)/B_z(p)<(product rho)^(1/4),
then(4) and(5) force

    product z>m^11, hence z_i>m^11 for EVERY i.      (6)

Indeed its ratio is at least m^2, so product rho>m^8. Moreover its
ratio is less than one, giving A<B<=1. Each summand of A is less
than one, hence p_i>z_i*(Pp)_i^2>=z_i*m^2>m^13. Thus EVERY such
strict comparison, not merely an optimum, obeys

    z_i>m^11, p_i>m^13, EVERY i.                    (7)

These are fixed-P bounds. No uniform lower bound survives arbitrary
approach of P to the zero-entry boundary.

## 4. Exact envelope and actual shared-marginal derivatives

For fixed p write

    t_i=(Pp)_i^2/p_i, b=P^2p, D=B_z(p),
    q=(Pp)/p.

At p=p(z), the envelope derivative is

    grad_z log lambda=t/A_z(p)-b/B_z(p).           (8)

There is no derivative of the minimizing prior because grad_p f=0.
For the SAME w=Pz and h=P(1/w), differentiation gives

    Dh=-P diag(1/w^2) P,
    grad_z sum_i log rho_i
        =1/z-P[(P(1/h))/w^2].                     (9)

Coordinate divisions in(9) are all positive. The transpose of Dh
equals itself by symmetry of P. No new marginal is substituted.

The exact first-order equation for the minimizing prior is

    2P(z*q)-z*q^2=lambda*P^2z,                    (10)

obtained by differentiating A with respect to p. Multiplying(10)
by p and summing also gives A=lambda B by degree-one homogeneity.

## 5. A failure has a negative interior stationary minimum

By(4),(5), F(z) tends to positive infinity whenever z approaches
the boundary of the probability simplex. It is smooth in the interior
by Section2. If F is negative anywhere, it therefore attains a negative
global minimum at a positive interior zstar. For example a sufficiently
low fixed sublevel is contained in a compact interior simplex and
ordinary compact minimization applies.

At that point grad F is proportional to ones. Degree-zero homogeneity
of BOTH terms of F under scaling z gives z dot grad F=0, forcing
that proportionality constant to zero. Thus(8),(9) yield the full
coordinate equation

    t/lambda-b=(D/4)*[1/z-P((P(1/h))/w^2)].         (11)

Consequently the existence of any strict all-prior trace failure at
this fixed P is EQUIVALENT to the existence of positive probability
z,p and lambda>0 with(10),(11), all definitions in(1),(8), and

    lambda^4<rho_0*rho_1*rho_2.                   (12)

Forward: choose the negative interior minimum and its unique prior.
Reverse: (10) gives A=lambda B, so(12) itself is a strict trace
failure at that SAME positive comparison. Equation(11) need not be
used in this reverse implication. Every forward witness lies in(7).

## 6. Exact remaining scope

This is a stationary-obstruction reduction for a fixed finite static
inequality. It proves neither absence of stationary solutions nor
the desired quarter-entropy sign. The new compact bounds and equations
must receive their independent full mathematical gates before adoption.
No query or numerical root search is proposed or executed here.

If one later excludes(10)--(12) for the unique inverse-M clock
parametrization, it proves that enlarged-prior static target. Connecting
such a static target to whole actual BDRS work remains a separate
obligation. A solution of this finite system would not by itself be
an actual periodic orbit, an admissible produced prior or a convergence
counterexample. No period bound, original-target change, arbitrary-PSD
entropy claim, specialized Lean proof or frozen-source edit is made.
