# Scratch: an explicit terminal box for the first diagonal calibration

Agent4, 2026-11-17 UTC. Complete analytic derivation BEFORE implementation
or evaluation. This supplies an explicit LOCAL basin on the already
specified calibration family, plus a finite-entry certificate interface.
It does not claim a global cover has succeeded or change any frozen graph.

## 1. Fixed physical data, coordinates and the proposed terminal box

Use exactly the calibration source

    K0=[[1,11/2,10],[11/2,11/2,11/2],[10,11/2,1]],
    K=K0+diag(d0,d1,d2), 0<=di<=delta0=2^(-15),
    rbar=cbar=(1,1,1), anchor2.

The actual probability targets are r=c=(1/3,1/3,1/3). In anchored log
coordinates x2=y2=0 use the SAME maximum norm and CURRENT-first map

    F_K(x,y)=(T_K(2x-y),x).

Let t=10001/10000, a=log(t)>0 and

    A={ (x,y): ||x||_infinity<=a, ||y||_infinity<=a }.

This is the log image of the rational positive-profile box whose four
free intervals are [10000/10001,10001/10000]. Anchors remain exactly1.

We prove that A is invariant for EVERY K above, and that F_K^2 is a
contraction with factor at most15/16 on A. Thus every pair entering
this fixed box converges for these SAME physical parameters/start.

## 2. Exact anchored derivative at the base and a uniform state bound

At K0, its common row/column sum is s=33/2 and the balanced column is1.
The ordinary log derivative has projective eigenvalue

    mu=(-9/s)^2=36/121

on v=(1,0,-1), with zero on (1,-2,1). More explicitly its full matrix
is (1/3)11^T+(mu/2)vv^T. Subtracting its anchor2 row and retaining
columns0,1 gives

    B_K0(0)=mu*[[1,0],[1/2,0]],
    ||B_K0(0)||_infinity=mu.                          (1)

Here B_K(w) is the actual anchored ordinary LOG derivative at bare
input exp(w). We next show the uniform estimate

    ||B_K(w)-B_K(0)||_infinity<=8||w||_infinity.       (2)

This follows directly from the finite posterior formulas. Along any
log-input path with velocity v, ||v||_infinity<=eta, a row probability
pi_i has derivative pi_ih*(v_h-E_pi_i v), so its derivative has l1
norm at most2eta. For a fixed column j, the row conditional alpha_.j
has log derivative -E_pi_i v+E_alpha_.j E_pi v; its derivative also
has l1 norm at most2eta. Differentiating P_j.=sum_i alpha_ij*pi_i
then bounds its row l1 derivative by4eta. B is the difference of
two such P rows, so its row l1 derivative is at most8eta. Integrate
on the straight path from0 to w to obtain(2). This is valid for all
positive K and all bare inputs, with no rank or small-input premise.

## 3. Uniform parameter perturbation of the actual derivative

On the additive path K(q)=K0+q*diag(d), 0<=q<=1, every component of
its log velocity has absolute value at most delta0, because K0 entries
are at least1. Hold the bare input fixed. Each pi row again has l1
derivative at most2delta0. For alpha_.j, its unnormalized log velocity
is

    kappa_i=partial_q log K_ij-E_pi_i partial_q log K_ih,

whose absolute value is at most2delta0. Subtracting its alpha average
gives l1 derivative at most4delta0. Therefore each P row changes by
at most6delta0 and each anchored B row by at most12delta0. In particular

    ||B_K(0)-B_K0(0)||_infinity<=12delta0.             (3)

For states in A, the bare log input w=2x-y has maximum norm at most3a.
Combining(1)--(3), a<1/10000 and delta0=1/32768 yields

    ||B_K(w)||_infinity
       <=36/121+24*a+12/32768
       <36/121+24/10000+12/32768<5/16.                (4)

The last comparison is an exact rational inequality. For example
5/16-36/121=29/1936>1/100, while
24/10000+12/32768<3/1000<1/100. No logarithm was evaluated numerically.

Consequently the top row block [2B,-B] of D F_K has induced maximum
operator norm strictly less than15/16 throughout A. This uses actual
LOG derivatives; positive-profile derivative factors are not omitted.

## 4. Exact center drift and invariance

At input1, each row sum of K is s+di. Write

    D_j=sum_i K_ij/(s+di).

Because the base column sums are s, direct positive bounds give

    1/(1+delta0/s)<=D_j<=1+delta0/s.

Thus the normalized ordinary output at1 satisfies, for j=0,1,

    (1+delta0/s)^(-2)<=S_K(1)_j/S_K(1)_2
                                      <=(1+delta0/s)^2.             (5)

Set z=delta0/s. Then32z=1/16896<1/10001. The finite binomial
coefficients obey binom(32,k)<=32^k, so

    (1+z)^32<=sum_(k>=0)(32z)^k
               =1/(1-32z)<10001/10000=t.

Taking increasing real logarithms in(5) gives

    ||T_K(0)||_infinity<=2 log(1+z)<a/16.             (6)

For any (x,y) in A, the segment from0 to (x,y) lies in A. The top
derivative bound(4) and the mean-value integral prove

    ||T_K(2x-y)||_infinity
       <a/16+(15/16)*a=a.

The bottom output is exactly x, already in the closed radius-a box.
Therefore F_K(A) is contained in A. This derives local invariance with
the center at0; the nearby unknown fixed point is not assumed or computed.

## 5. Two steps contract, including the zero mode

In any two states of A, the top output difference is bounded by
q=15/16 times the maximum pair distance; the bottom difference is
the old current difference. Thus F_K is 1-Lipschitz on A.

For its second iterate, the new top difference is at most q times the
first-iterate pair distance, hence at most q times the original distance.
Its new bottom difference is the OLD first top difference, also at most
q times that distance. Therefore

    Lip(F_K^2 on A)<=15/16<1.                         (7)

The closed convex box A is nonempty and complete, and is invariant.
Banach gives a unique fixed point of F_K^2 in A. Its image under F_K
is another fixed point in A, so uniqueness gives a one-step fixed point.
The even and odd histories both converge to it. This proves full local
attraction from every point of A, for EVERY independent d_i in the
explicit positive box [0,2^(-15)]^3. The proof never divides by the zero
projective eigenmode. A fixed pair is diagonal, and equality of original
target totals makes its projective scaling eigenvalue one.

## 6. How a complete finite entry cover would use this terminal box

This permits a distinct before-code certificate variant. Keep any source
parameter box P contained in the explicit diagonal box above, and the
already proved GLOBAL profile absorber D. On every cell of a full closed
rational cover of P x D x D, use valid interval state enclosures of the
literal H iterates. Accept a leaf only if at some FINITE time its entire
current/previous profile enclosure lies in the rational terminal box
[1/t,t]^4. Different leaves may enter at different times; an invariant
terminal basin makes that harmless.

All points of each accepted leaf have then entered the proved local
basin for their SAME fixed parameters. A full finite accepted-leaf cover
proves every pair in D x D converges; two-step global absorption includes
every initial positive pair. The usual exact original reconstruction
retains the SAME K, auxiliary start and both original target marginals.
No global finite-iterate derivative product need be enclosed in THIS
variant. Actual state/profile enclosures, denominator guards, complete
closed coverage and input/source authentication are still mandatory.

This does NOT change the already frozen return-Jacobian certificate
schema, proof or implementation. A new graph/acceptance schema, full
paper/source gates and independent actual replay would be needed before
using this option. No global entry cover or actual all-start parameter
interval has been evaluated or supplied. The explicit2^(-15) bound here
is a LOCAL-basin parameter bound only. General rank-three global
convergence and the coupled physical corner/sector-work budget remain
unresolved.
