# The raw-log logit-force energy can increase with unequal target rows

Agent4, 2026-11-16 UTC. Complete analytic finite guard, with no
quadrature, numerical logarithm or parameter search. It prevents
extending the [balanced-row theorem](../balanced_logit_force_energy/GLOBAL_CONVERGENCE.md)
to unequal targets by asserting the SAME all-pair energy descent.
The displayed pair has no positive predecessor, so an energy
argument restricted to a later actual pair image is not refuted.
This is not a BDRS nonconvergence example.

## 1. Finite positive data and the precise energy

Set exactly

    rho=2^20, L=2^40,
    k=(1,L), c=(1/2,1/2),
    r=(rho/(1+rho),1/(1+rho)),
    x=1, y=1/4.

For physical log row ratio t define

    p(t)=(1/2)*exp(t)/(1+exp(t))
                +(1/2)*L exp(t)/(1+L exp(t)),
    phi(t)=logit(p(t)),
    W(t)=integral_(t_star)^t [phi(v)-log rho] dv,
    E_G(t,u)=W(t)+(t-u)^2/2.

The unique t_star solves p(t_star)=rho/(1+rho). The potential
is nonnegative because phi is strictly increasing. Its additive
normalization cancels in every comparison below. This is exactly
the raw-log kinetic and DIRECT shifted logit-force potential;
it is not the Bernoulli V0, OUTPUT or column-arc energy.

The actual scalar map has the same finite physical ratios and
weights:

    F_rho(x,y)=rho*[sum_j c_j(1+k_j y)/(1+k_j x)^2]
                         /[sum_j c_j k_j(1+k_j y)/(1+k_j x)^2].

At the stated pair direct summation gives the next state

    z=F_rho(1,1/4)=rho*N/D,
    N=5L^2+14L+21, D=9L^2+26L+5.                (1)

We prove the exact strict inequality

    E_G(log z,0)-E_G(0,-log 4)>1/5.             (2)

Both targets are positive and unequal. No claim about balanced
row masses can be inferred from (2).

## 2. Elementary rational bounds for the actual outgoing state

The following literal polynomial identities have positive right
sides for the chosen L>1:

    2N-D=L^2+2L+37>0,
    D-N=4(L+4)(L-1)>0,
    20N-11D=(L-3)^2+356>0.

All denominators are positive. Therefore

    rho/2<z<rho, 2z/rho>11/10.                  (3)

In particular z>1 and 19log2<log z<20log2.

For every positive ratio X, direct simplification of the two
logistic probabilities gives

    exp(phi(log X))
       =X*[(L+1)+2LX]/[2+(L+1)X].              (4)

For X>=1, the ratio of (4) to 1+2X is

    [L+1/(1+2X)]/[L+1+2/X]>L/(L+3).

Using log(1+q)<q at q>0 and 1+2X>2X gives the strict uniform
force lower bound

    phi(log X)>log(2X)-3/L, X>=1.               (5)

This bound is uniform over the ENTIRE interval of integration
from X=1 to X=z. No unknown fixed point is approximated.

## 3. A strictly positive exact energy increment

Integrate (5) after subtracting log rho. Adding the kinetic
increment, and using (log4)^2/2=2(log2)^2, gives

    E_G(log z,0)-E_G(0,-log4)
      >log z*log(2z/rho)-2(log2)^2-(3/L)*log z.  (6)

Every following logarithmic bound is elementary. For q>1,

    log q>2(q-1)/(q+1),

because the difference has positive derivative
(q-1)^2/[q(q+1)^2] and value zero at one. Thus
log(11/10)>2/21 and log2>2/3. Also log2<3/4:
the positive exponential series gives

    exp(3/4)>1+3/4+(3/4)^2/2=65/32>2.

Together with (3), the first two terms in (6) satisfy

    log z*log(2z/rho)-2(log2)^2
       >(38/21)log2-(3/2)log2
        =(13/42)log2>13/63.

The remaining error is strictly below

    (3/L)*20log2<60/L<1/1000,

since L=2^40>60000. Consequently (6) is strictly larger than

    13/63-1/1000>1/5,

where the final difference is 337/63000>0. This proves (2)
using only rational identities, explicit logarithmic inequalities
and an integral bounded on its full domain. No directed or
ordinary numerical quadrature is needed.

## 4. Positive original initialization and the predecessor-image guard

The strict scalar absorbing interval is (rho/L,rho)=(2^-20,2^20).
The states y=1/4,x=1,z all belong to it individually by (3).
This does not establish membership of the pair in any earlier
image. In fact this pair has NO positive predecessor.

At current scalar y=1/4, write the usual positive moments B,C.
They are exactly

    B=8/25+8L/(L+4)^2>8/25,
    C=8/25+8L^2/(L+4)^2<208/25.

Since the two physical ratios differ, weighted Cauchy gives
AC-B^2>0. For every older h>0,

    F_rho(y,h)>rho*B/C>rho/26>1=x.

Thus no pair (y,h) maps to (x,y), even when h ranges over the
whole positive line. The displayed pair is outside the FIRST
positive pair image, and therefore outside the image of the
absorbing square and every later nested image.

Nevertheless it is a valid positive ORIGINAL INITIALIZATION,
with no unproved scalar realizability premise. Let

    Kbar=[[1,L],[1,1]], q_j(s)=c_j/(1+k_j s),
    M0=Kbar diag(q(1))
      =[[1/4,L/(2(L+1))],[1/4,1/(2(L+1))]],
    v0=q(1)/q(1/4)
      =(5/8,(L+4)/(4(L+1))).

Every entry of M0 and v0 is positive and all targets are the
fixed r,c above. In the Kbar column gauge the deterministic
cumulative seeds are q(y),q(x), so the first actual extrapolated
input is q(x)^2/q(y). Its exact row update has row ratio z in
(1), and its subsequent column output is proportional to q(z).
Equivalently, using M0 itself as the prescribed original kernel,
its second-row column factors are q(1); Q1=1 and Q0=1/v0
are exactly the same two profile parameters x,y in that gauge.
Thus the actual first step realizes precisely the energy
comparison (2). No preceding positive orbit is asserted.

## 5. Scope, provenance and the remaining unequal-row question

The inequality is an analytic all-pair energy obstruction for
unequal targets on strictly positive TWO-BY-TWO data. The actual
algorithm on this shape is already known to converge. Energy
increase at this valid initial pair proves neither divergence
nor failure of a later-image or multistep descent argument.

In particular it does not refute the balanced all-2-by-n theorem,
which has rho=1, or the separate unequal-row directed-work lemma.
It does not establish an obstruction inside the first positive
pair image. That distinction is essential for any further
attempt at the unrestricted unequal-row global problem.

An earlier rho=1000 indication used one 100-digit NON-DIRECTED
integral and has no located saved source/certificate. That old
guidance is not a premise of this new finite analytic proof;
the constants here are different and are all given explicitly.
No simulation, parameter trial, root solve, solver, compiler or
new energy-search campaign is part of this derivation. Exact
implementation calibration and independent peer reads, if used,
are separate gates. No README change is asserted.
