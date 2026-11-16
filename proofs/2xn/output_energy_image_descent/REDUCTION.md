# A direct global convergence target on the compact physical image

Coordinator, 2026-11-16 UTC. Complete conditional reduction before
numerical guidance. The required strict energy inequality is unproved.
This is not a period-exclusion argument or a convergence theorem.

## 1. One physical map and its compact image

For finite positive column ratios k_j, masses c_j and row ratio rho,
use exactly

    F(x,y)=rho * sum_j c_j(1+k_j y)/(1+k_j x)^2
                    /sum_j c_j k_j(1+k_j y)/(1+k_j x)^2.

Let kmin and kmax be the attained positive extremes. With at least
two distinct ratios the denominator/numerator is a strict positive
weighted average of the k_j. Hence F maps every positive pair into
I=[rho/kmax,rho/kmin], with strict endpoint inequalities. Its pair
map is G(x,y)=(F(x,y),x). Two steps send every positive pair into
the compact square D0=I^2. Define D1=G(D0). Continuity makes D1
compact, and G(D1) is contained in D1 because G(D0) is contained
in D0. Strict decrease of F in its lag and the intermediate value
theorem give the exact description

    D1={(x,y):y in I, F(y,max I)<=x<=F(y,min I)}.

Thus D1 retains the compatibility between consecutive states;
being individually in I does not establish that compatibility.
Every positive scalar history enters D1 after at most three pair
steps. Arbitrary original histories are included by the accepted
same-input deterministic scalar reduction.

## 2. The actual output energy and an exact drift identity

Let T(x)=F(x,x), sigma(t)=log T(exp t), mu=sigma', and s be the
unique positive fixed point of T. Existing physical diagonal
identities give 0<mu<1 for nonconstant ratios. Put

    V(t)=integral_(log s)^t mu(r)[r-sigma(r)] dr,
    E(x,y)=V(log x)+[log T(x)-log T(y)]^2/2.

The additive constant in V does not affect a drift. Its integrand
has the sign of t-log s, so V>=0, with equality only at log s.
Consequently E is continuous and nonnegative on positive pairs,
and E=0 exactly at (s,s).

For ANY positive pair x,y, writing z=F(x,y), the fundamental theorem
of calculus gives the exact SAME-physical identity

    E(z,x)-E(x,y)
      = integral_(log x)^(log z) mu(t)[t-sigma(t)] dt
        +([log T(z)-log T(x)]^2
                        -[log T(x)-log T(y)]^2)/2.       (1)

No fixed-point approximation is needed to evaluate this difference.
For a positive argument X, the stable finite-sum formula is

    H=sum_j c_j/(1+k_j X), Q=sum_j c_j k_j/(1+k_j X),
    mu(log X)=X/(H Q) *sum_(i<j)
           c_i c_j(k_i-k_j)^2/[(1+k_i X)^2(1+k_j X)^2].  (2)

Formula(2) follows from T=rho H/Q, H+XQ=sum c, and the finite
variance identity. It avoids subtracting nearly equal positive
moment products when making high-precision guidance calculations.

## 3. The precise unproved global target and its implication

The proposed target is

    E(G(x,y))<E(x,y) for every (x,y) in D1 except (s,s). (3)

It must be proved for each fixed physical model, including the
closed image boundaries. An inequality on D0 would be stronger
than necessary; an example outside D1 would not refute(3).
A general pointwise inequality of this kind is not assumed true.

If(3) holds, every positive scalar history converges to s. Here is
the full compact argument, covering aperiodic histories. After entry
into D1 the nonnegative energies decrease to a finite limit. Their
successive differences tend to zero. Any subsequential limit of the
compact pair orbit has zero energy drop by continuity of E and G.
Strictness in(3) forces that limit to be (s,s). Compactness and
uniqueness of the possible subsequential limit imply convergence
of the whole pair sequence to (s,s). The accepted actual scalar
limit transfer then gives convergence of the SAME original matrix
sequence with positive factors and both prescribed marginals.
No period bound or periodic-realization theorem is used.

For one ratio class the map is constant and convergence follows
directly. The vanishing energy in that case is not used to identify
the scalar state by coercivity.

## 4. Verification boundary

The compact-image description, drift identity and conditional
implication above are proved analytically. The all-image inequality
(3) remains open. High-precision finite evaluations can guide or
refute the proposed inequality at a certified point; negative
sampled drifts cannot prove(3). Ordinary quadrature output is only
guidance until replaced by an interval certificate or analytic
bounds. No numerical nonconvergence claim or new solver assertion
is made. Earlier frozen proofs, running inputs and the README are
unchanged.
