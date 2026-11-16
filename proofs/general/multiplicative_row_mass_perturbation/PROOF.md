# Effective row-marginal perturbation of a simple shooting cycle

Agent4, **2026-11-16 UTC**. Complete analytic proof submitted to
Agents2/3 before use. It uses the fixed-kernel multiple-shooting
formulation and explicit finite norm bounds, not a stability theorem,
implicit-function existence oracle, numerical continuation or new solver.
All new formal bindings and concrete applications remain separate.

## 1. Source hypotheses and notation

Fix positive K of shape m-by-n, positive probability marginals r,c,
and period p>=2, n>=2. Fix positive phase centers s^t, with anchor
coordinate a=n-1 equal to one, and let d=p(n-1). The free positive
controls u_tj have anchor u_ta=1, and all times are modulo p. Put

z^t_j(u)=(s^t_j)^2/s^(t-1)_j * u_tj^2/u_(t-1),j,
L^t_i(u)=sum_j K_ij z^t_j(u),
d^t_j(r,u)=sum_i r_i K_ij/L^t_i(u),
Y^t_j(r,u)=(c_j/c_a)*d^t_a(r,u)/d^t_j(r,u)/s^(t+1)_j,
F_r(u)_tj=Y^t_j(r,u)-u_(t+1),j,  j<a.

Thus F_r=0 means exactly the actual normalized phase equations.
Consider Q=[1-R,1+R]^d, where 0<R<=1/100. Assume

* every center calibration A_tj=Y^t_j(r,1) is at most2;
* a fixed d-by-d preconditioner C has induced infinity norm <=M,
  with M>=1;
* for every u in Q, ||I-C DF_r(u)||_infinity<=kappa0<=1/4;
* ||C F_r(1)||_infinity<=eta0<=R/16.

All functions are smooth on positive controls. These are explicit
whole-cube hypotheses of the previously certified shooting models.
For the least-period-p and nonconvergence conclusions, assume
additionally that all p source current directions s^t*u_t are pairwise
distinct throughout Q.
The perturbation theorem itself does not infer this from a numerical
orbit. No rank hypothesis is needed.

Let r' be ANY positive probability vector with

|r'_i/r_i-1|<=epsilon,  0<=epsilon<=1/2.                  (1)

The kernel, column marginal, centers, controls and preconditioner
are kept fixed. Only the row marginal changes.

## 2. Uniform output and derivative bounds without a dimension factor

For any u in Q the relative extrapolated factor u_tj^2/u_(t-1),j
lies between

alpha=(1-R)^2/(1+R),  beta=(1+R)^2/(1-R).

The anchor factor1 also lies in this interval. Positive mixtures give
L_i(u)/L_i(1) in [alpha,beta] and d_j(r,u)/d_j(r,1) in
[1/beta,1/alpha]. Consequently

0<Y_tj(r,u)<=2*beta/alpha
 <=2*(101/99)^3<4.                                      (2)

The strict last inequality is exact integer arithmetic,
101^3<2*99^3. This source output bound is needed below; a weaker
bound8 would not give the claimed value constant16.

All gradients in this proof include ALL d free control coordinates,
with the vector one-norm. Each extrapolated logarithm has gradient
norm at most3/(1-R)<4. Anchor coordinates have zero gradient;
coincident selectors only reduce the triangle-inequality bound.
Positive mixture differentiation therefore gives

||grad log L_i(u)||_1<=4.                                (3)

Write the physical column posterior

W_ij(r,u)=[r_i K_ij/L_i(u)]/d_j(r,u).

Every entry is positive and every column sums to one. Differentiating
the positive column sum, not its already normalized weights, gives

grad log d_j(r,u)=-sum_i W_ij(r,u) grad log L_i(u).

Hence ||grad log d_j||_1<=4 and ||grad log Y_tj(r,u)||_1<=8.
No count of rows, columns, periods or controls enters these bounds.

## 3. Perturbing the row masses

Put delta_i=r'_i/r_i-1. At each fixed phase/input,

mu_j=d_j(r',u)/d_j(r,u)=sum_i(1+delta_i)W_ij(r,u)
 belongs to[1-epsilon,1+epsilon],
W_ij(r',u)=(1+delta_i)W_ij(r,u)/mu_j.

Let bar_delta_j=mu_j-1. Then

sum_i|W_ij(r',u)-W_ij(r,u)|
 =sum_i W_ij(r,u)|delta_i-bar_delta_j|/mu_j
 <=2epsilon/(1-epsilon)<=4epsilon.                       (4)

This is a one-norm bound; no factor2 is silently lost by calling it
total variation. Formula(3) now gives

||grad log d_j(r',u)-grad log d_j(r,u)||_1<=16epsilon,
||grad log Y_tj(r',u)-grad log Y_tj(r,u)||_1<=32epsilon.    (5)

The exact output ratio is Y(r',u)/Y(r,u)=mu_a/mu_j. Therefore

|Y(r',u)-Y(r,u)|<=4*2epsilon/(1-epsilon)<=16epsilon,
0<Y(r',u)<=4*(1+epsilon)/(1-epsilon)<=12.                 (6)

Use the exact identity

grad Y'-grad Y=(Y'-Y)grad log Y
                  +Y'(grad log Y'-grad log Y).

Equations(5)--(6) bound its one-norm by
16epsilon*8+12*32epsilon=512epsilon<=640epsilon.
The next-control linear term cancels when the two residuals are
subtracted. Taking the maximum row one-norm therefore proves,
UNIFORMLY on Q,

||F_r'-F_r||_infinity<=16epsilon,
||DF_r'-DF_r||_(infinity->infinity)<=640epsilon.           (7)

This is an induced-norm estimate, not an entry bound multiplied
without justification. The derivative bound has no extra factor d.

## 4. An explicit true root at the perturbed probability vector

Choose epsilon<=epsilon*=R/(256M). Since M>=1 and R<=1/100,
epsilon*<1/2, so every previous estimate applies. On Q,

||I-C DF_r'||<=kappa0+640M epsilon
 <=1/4+(5/2)R<=11/40,
||C F_r'(1)||<=eta0+16M epsilon<=R/8.                    (8)

Thus H'(u)=u-CF_r'(u) contracts Q with constant at most11/40
and maps it into the smaller cube of radius
R/8+(11/40)R=2R/5 about1. Segment integration is valid because Q
is convex and all positive denominators stay nonzero on an open
neighborhood of it. Successive iterates from1 are geometrically
Cauchy; completeness and continuity produce a unique fixed point.

For completeness C is invertible already from the source hypothesis.
At u=1, the matrix C DF_r(1) differs from I in norm at most1/4.
The convergent geometric series of its defect is an inverse (multiply
partial sums and let the remainder tend to zero). Since the matrices
are square, invertibility of their product implies invertibility of
C. Consequently the new fixed point u* satisfies F_r'(u*)=0, not
just CF_r'(u*)=0. Its displacement obeys

||u*-1||<= (R/8)/(1-11/40)=5R/29<R.                       (9)

The same norm bound proves DF_r'(u*) is nonsingular. Equation-solving
contraction does not assert attraction under the original dynamics.
The source and new control roots are not asserted equal or unequal.

If the source whole cube separated all p current directions, the new
positive exact phase sequence does too. Its true phase gauges are
positive. The complete original realization uses
M'=Kdiag(q0), v_initial=q0/q_(p-1), and proves every original update,
least matrix-tail period p and nonconvergence. The actual input/start
may depend on unknown real roots even when K,r',c are rational.

## 5. Effective uniform-row replication at EVERY sufficiently large size

For the least-period-p/nonconvergence conclusions of this section,
assume the whole-cube pairwise phase-separation premise from Section1.
Without separation, the root/count/replication identities below still
hold, but no failure conclusion is inferred.

Let rmin=min_i r_i>0 and define the explicit integer

N0=ceil(256M/(R*rmin)).                                  (10)

For EVERY integer N>=N0 choose counts k_i as follows. Start with
f_i=floor(N r_i). The integer ell=N-sum_i f_i belongs to[0,m-1].
Add one to the first ell indices in any fixed ordering. The resulting
counts have sum N and

|k_i/N-r_i|<=1/N,
| (k_i/N)/r_i-1 |<=1/(N*rmin)<=R/(256M).                 (11)

Each k_i is positive: N r_i>=256M/R>=25600, so already f_i>=1.
Thus r'_i=k_i/N is a positive PROBABILITY vector satisfying(1).
The preceding theorem supplies its true p-cycle in the SAME phase
cube without a numerical solve, stability certificate or IFT.

Now copy physical row K_i exactly k_i times and give every one of
the N rows target mass1/N. The column marginal remains c. For every
positive z, its column denominator is

sum_i k_i*(1/N)*K_ij/(K_i dot z)
 =sum_i r'_i*K_ij/(K_i dot z).

The entire Sinkhorn/state map therefore equals the perturbed
m-row map. Recenter each copied input row by the SAME q0 and use
q0/q_(p-1) as the original start. After the first original update,
each of the k_i output rows is the corresponding m-row output
divided by k_i. Summing those rows recovers the old phase, so all
phase distinctions, least period and nonconvergence transfer.
The initial copied matrix itself is not falsely asserted to aggregate
to the old initial matrix. Repeated directions are allowed in this
direct compressed construction. No N-by-n array need be allocated.

In particular, if c_j=1/n, BOTH marginals are uniform for every
N>=N0. All these actual inputs are positive real matrices; no
rational/integer actual input or rational start follows. There is
no divisibility condition on N and no conclusion for N<N0.

## 6. Optional distinct-direction extension and precise scope

This section also assumes the pairwise phase-separation premise
from Section1. At the new root the full shooting derivative is invertible
by(8).
Eliminating the linearized one-step phase variables shows that its
kernel corresponds to the fixed-vector kernel of I minus the p-step
state return; the complete
[simple-periodic-state proof](../simple_periodic_state_persistence/PROOF.md)
spells out this finite correspondence. Hence the state return is
simple, without a hyperbolicity claim. Row copying keeps its state
map exactly the same.

The same elementary parameter-contraction argument continues exact
cycles in a neighborhood of each copied PHYSICAL kernel, with row
mass1/N and the same c FIXED. A sufficiently small positive rational
Vandermonde-line perturbation avoids the finitely many zero minors:
it gives rank min(N,n) and all row/column directions distinct, while
retaining the distinct phases. The
[complete distinct-extension proof](../../mxn/simple_cycle_distinct_extensions/PROOF.md)
supplies the full algebra and parameter-contraction derivation.
Positive column recentering then realizes the cycle from a valid
original start and preserves this rank/direction structure.

Thus the SAME explicit threshold permits an EXISTENTIAL all-distinct
family with both uniform marginals when c is uniform. The direct
compressed copies have exactly the physical K row classes, transported
by the common positive column recentering, and exact source cross-ratio.
Equality with the OLD actual input's row rays is not asserted: the new
root may change q0. For the perturbed distinct-direction family,
any strict preassigned cross-ratio upper bound above the source can
be retained by continuity. Its perturbation size is qualitative;
this does not supply printed actual matrices or a uniform perturbation
radius. Actual recentered M/start remain real-root-dependent.

An open set of physical kernels is NOT identified with an open set
of actual recentered inputs. No attracting cycle, actual-input
openness, literal auxiliary convergence, integer actual input,
small-size uniform counterexample, row minimum or improved scalar
cross-ratio convergence threshold is inferred. Specialized Lean
binding of this new mass/count theorem remains separate from the
fully formal source points and exact-copy theorems.
