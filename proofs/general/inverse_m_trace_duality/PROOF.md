# An exact positive quadratic dual for the old-prior trace comparison

Agent2, 2026-11-17 UTC. Complete finite derivation BEFORE use.
This eliminates the universal old-prior quantifier by an exact concave
quadratic certificate. The shared-entropy feasibility question remains
OPEN. No solver, parameter evaluation, code or new global convergence
claim is introduced, and no previous query is restarted.

## 1. The SAME finite trace and the enlarged old-prior domain

Let P be any strictly positive symmetric stochastic N-by-N matrix and
z a positive probability vector. For positive comparison p put

    A(p)=sum_i z_i*(Pp)_i^2/p_i,
    v=P^2 z>0, B(p)=v dot p=z dot(P^2 p)>0,
    u_i=sqrt(z_i)>0.

These are the SAME finite trace functions from71abb29f/root98d5.
For an actual physical step, p is its own normalized preceding row
factor, and z its actual normalized next bare input. Both traces retain
their common raw mass factor before this ratio is formed. Allowing ALL
positive p is the stated enlarged-domain sufficient problem; it does not
declare every such p to be physically produced.

For the shared actual marginal set

    rho_i=z_i*[P(1/(Pz))]_i, sum rho=N.

In THREE labels the proposed quarter-entropy reserve has threshold
s=(product_i rho_i)^(1/4). Its feasibility is not assumed below. The
dual derivation holds for every fixed real threshold s and finite N.
It does not transfer that proposed entropy threshold to arbitrary PSD
matrices or to higher dimensions.

The finite ratio A/B is invariant under one positive rescaling of p.
Thus its infimum over probability p equals its infimum over the slice
B(p)=1. This homogeneity is a finite variational identity, not permission
to rescale separate actual history endpoints or free their radial clock.

## 2. Every positive quadratic supersolution is a valid certificate

For any real vector x define the concave quadratic coordinate functions

    R_i(x)=2*[P(u*x)]_i-x_i^2.

Coordinate multiplication is intended inside P. Symmetry of P gives
the exact completed-square identity

    A(p)-p dot R(x)
       =sum_i p_i*[u_i*(Pp)_i/p_i-x_i]^2>=0.          (1)

Indeed expanding the square gives A, minus twice
sum_i u_i*x_i*(Pp)_i, plus sum_i p_i*x_i^2; symmetry changes the
middle sum into p dot P(u*x). Consequently

    R_i(x)>=s*v_i for EVERY i
       ==> A(p)>=s*B(p) for EVERY positive p.          (2)

The construction keeps the SAME P,z,rho and both traces. No component
kernel, row target or independently chosen marginal occurs in(1),(2).
Each inequality R_i(x)>=s*v_i is a convex quadratic constraint on x
when written x_i^2-2[P(u*x)]_i+s*v_i<=0.

## 3. The certificate is also NECESSARY on the enlarged domain

The minimum of A on B=1 exists in the strictly positive interior.
The nonnegative closed slice B=1 is compact, since every v_i>0.
At any boundary point at least one p_i=0 while sum p stays bounded
below by1/max v. Strict positivity of P therefore bounds (Pp)_i
away from zero uniformly on that slice. Since z_i>0, the term
z_i*(Pp)_i^2/p_i tends to infinity at the boundary. This excludes
a thin boundary layer and gives an interior minimum pstar.

For completeness that minimum is unique. Set

    D(p)=diag((Pp)_i/p_i), C(p)=D(p)-P.

For a real variation h, direct differentiation gives

    D^2 A(p)[h,h]
         =2*sum_i (z_i/p_i)*[(C(p)h)_i]^2.             (3)

The symmetric matrix diag(p) C(p) diag(p) is the graph Laplacian
with off-diagonal weights p_i*Pij*p_j>0: its diagonal is their sum,
and C(p)p=0. Hence C(p) has kernel exactlyspan(p). A nonzero tangent
h to B=1 obeys v dot h=0 and cannot be proportional to p, since
v dot p=1. Thus (3) is strictly positive on that tangent. Integrating
along positive straight segments proves strict convexity on B=1.

Let sstar=A(pstar)=min_(p>0) A(p)/B(p). First-order minimality on
the affine slice implies grad A(pstar)=lambda*v. For example all
variations v_i*e_j-v_j*e_i are tangent, so the ratios of these
gradient coordinates to v_i agree. Euler's identity for the degree-one
homogeneous A then gives lambda=A(pstar)=sstar.

Define the STRICTLY positive vector

    xstar_i=u_i*(Ppstar)_i/pstar_i.

Direct first differentiation, using symmetry, gives

    grad A(pstar)=2P(u*xstar)-xstar^2=R(xstar).

Therefore R_i(xstar)=sstar*v_i at EVERY i. Combined with(2), this
proves the exact all-positive-prior equivalence

    [A(p)/B(p)>=s for EVERY positive p]
      IFF [there EXISTS x>0 with R_i(x)>=s*v_i EVERY i],       (4)

and the attained max-min formula

    sstar=max_(x>0) min_i R_i(x)/v_i.                         (5)

Positivity of x does not weaken the exact dual: its attaining vector
xstar is positive. No appeal to an unverified numerical optimization
or an abstract duality-gap assertion is needed. This is an exact finite
convex variational theorem; (4) does not itself construct a certificate
for the proposed entropy threshold.

## 4. A constructive inverse-M test and the remaining entropy inequality

Now additionally assume P is invertible with nonpositive off-diagonal
entries in P^(-1). Put L=P^(-1)-I. Then L is symmetric, L*ones=0,
and its off-diagonal entries are nonpositive. For any real x set

    Gamma_L,i(x)=sum_(j!=i)(-Lij)*(x_i-x_j)^2>=0.

The exact finite chain rule is

    L(x^2)=2*x*(Lx)-Gamma_L(x).

Choose x=P*u>0, so u=x+Lx. Substitution in the definition of R yields

    R(P*u)=P[x^2+Gamma_L(x)]>0.                              (6)

In detail, twice u*x equals (I+L)(x^2)+x^2+Gamma_L(x); apply P
and subtract x^2. Thus(1) gives an explicit old-prior-free positive
lower bound at EVERY P,z in this inverse-M class:

    A(p)/B(p)>=min_i [P(x^2+Gamma_L(x))]_i/(P^2 z)_i>0.       (7)

For THREE labels, a sufficient stronger next-input-only construction
for the open quarter-entropy target would be

    x_i^2+Gamma_L,i(x)>=s*(Pz)_i EVERY i,
    x=P*sqrt(z), s=(product rho)^(1/4).                       (8) OPEN

Positivity of P would carry(8) to the required R>=s*P^2z in(4).
Alternatively the weaker component inequalities directly in(7), or
ANY other positive x satisfying(4), would suffice. None is asserted
proved at this entropy threshold. A failure of a chosen test x or of
the stronger(8) would not refute the exact dual(4), the original weaker
trace target, an actual produced-prior inequality or convergence.

The actual uniform-target unequal-clock class P=I-diag(a)/k+a*a^T/k
with a>0,sum a=1,k>max a has this inverse-M property. The shared rho
in(8) is still its OWN actual finite marginal. The full entropy
comparison, the constrained actual-history implication and general
signed kinetic transport remain open. No new computation, source
mutation, solver campaign, specialized formalization or all-shape
convergence result is inferred from this exact reduction.
