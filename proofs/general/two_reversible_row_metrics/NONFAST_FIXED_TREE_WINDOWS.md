# Automatic fixed-tree windows on actual nonfast histories

Root, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
computation. This strengthens the pointwise alphabet8c6125e0 to a
fixed tree on a finite actual window under explicit displacement
bounds. It does not assume a desired reference trajectory stays
close, or assert that arbitrary full histories satisfy the bounds.
No code, arithmetic control, trajectory or solver is used.

## 1. Literal physical window and its exact constants

Take the same positive near-diagonal3x3 kernel, six fixed positive
a_ij, uniform raw targets, epsilon=exp(-L), L>0. Set

    A=max_(i!=j)|log a_ij|,
    a=1/3087, eta=exp(-R), R>0,
    C=A+log(2/a), G=log(3/a).

Assume eta<=a/4 and

    4epsilon*amax^2/amin+4epsilon^2*amax^2<=1,
    epsilon*amax^2/amin<eta^2.                   (1)

Let x_t be actual mean-zero cumulative logs, v_t=x_t-x_(t-1),
and z_t=x_t+v_t the actual bare logs. On a window of T>=1
updates indexed t=0,...,T-1 suppose every actual bare entropy is

    KL_t=-(1/3)*sum_j log nu_j(z_t)<=log7.        (2)

The exact product argument in8c612 gives nu_j(z_t)>=a at EVERY
index of the window. The pointwise diagonal argument in612c and
06f8 therefore gives pi_jj(z_t)>=a/2, so every directed ratio is

    epsilon*a_ij*exp(z_t,j-z_t,i)
                        =pi_ij/pi_ii<=2/a.

In particular the actual BARE log diameter is at most L+C at
every such index. This needs no produced-state assumption: it
uses the actual bare column floor and the small-epsilon condition.

## 2. A displacement condition forces one tree for the entire window

Suppose an independently established bound gives

    |v_t,j|<=V for all j and t=0,...,T-1.         (3)

Mean-zero representatives are fixed throughout. For each such t,
telescoping the ACTUAL positions and then using(3) gives

    |x_t,j-x_0,j|<=tV,
    |z_t,j-z_0,j|<=tV+2V<=(T+2)V.

Every directed bare log-ratio therefore changes by at most

    D=2(T+2)V                                  (4)

from its value at time0. Select an edge i->j if it is active at
ANY time of the window, meaning pi_ij(z_t)>=eta there. At that
time pi_ii<=1 gives

    z_t,j-z_t,i>=L-R-A.

Thus EVERY edge of the UNION graph satisfies at the SAME base time

    z_0,j-z_0,i>=g:=L-R-A-D.                    (5)

Require the explicit inequality

    2g>L+C.                                    (6)

It implies g>0. No directed cycle can exist, because adding(5)
around the cycle would give0>=length*g>0. Nor can distinct labels
form a path i->j->k, because(5) would give
z_0,k-z_0,i>=2g>L+C, contradicting the bare diameter bound.

Consequently the UNION of active graphs, not merely each individual
graph, is identity, wall, fork or star. There are the same13 possible
supports. Choose that single G and retain its SAME entries from K.
Every omitted off-diagonal posterior is below eta at EVERY actual
input in the window. No active-graph persistence is assumed as a
premise; it follows from(2)--(6).

## 3. The actual fixed-tree prefix comparison now applies

The fixed-KG theorem in8c612 has hypotheses precisely that the
omitted actual posterior entries stay below eta and the actual
bare columns stay above a. Sections1--2 discharge both hypotheses.
Thus, in any fixed anchored log-pair maximum norm, a reference
KG history with initial error d0 satisfies

    error_t<=6^t*d0+(8eta/a)*(6^t-1)/5,
                                      0<=t<=T.  (7)

The reference may start at the SAME actual pair, giving d0=0.
It need not satisfy the active threshold at its own inputs. All
statements refer to one fixed physical K and one fixed KG over
the whole window; no sequence of arbitrary channels is inserted.

Condition(3) is on the ACTUAL history, not the reference whose
shadowing is being proved. An eventual bootstrap may derive it,
but cannot silently assume it from(7). Different windows may have
different union graphs; no switch-energy law is supplied here.

## 4. One sufficient velocity bound derived directly from nonfastness

There is a completely actual sufficient choice of V. By(2), every
nu_j is in[a,3]. The mean-zero projection of log nu has each
component bounded in absolute value by G=log(3/a). Since

    v_(t+1)=v_t-projection(log nu(z_t)),

the actual induction gives

    |v_t,j|<=V0+tG, V0=max_j|v_0,j|.

Hence V=V0+TG suffices for(3). In particular a fully explicit
sufficient condition for automatic fixed-tree selection is

    2[L-R-A-2(T+2)(V0+TG)]>L+C.                 (8)

This is useful on shorter windows and does not require a separately
assumed velocity bound. For example with bounded V0, R=L^(9/10)
and T=O(L^alpha),0<alpha<1/2, it holds for all sufficiently large L.
The comparison error in(7) then tends to0.

If an additional ACTUAL argument supplies a bound V independent
of T, longer T=O(L^(3/4)) also satisfies(6), and(7) still tends
to0 at R=L^(9/10). This is a conditional stronger application,
not a claim that the nonfast acceleration bound alone supplies
such a T-independent velocity bound.

## 5. What remains to obtain the full contact assembly

The theorem derives a fixed tree on explicit actual finite windows
from bare entropy and displacement constraints. It replaces the
previous unproved same-tree premise on those windows only. It
does not bound every nonfast contact duration, establish the long
window velocity bootstrap, or match interaction storage at switches.

Large-velocity and fast steps need their separately proved exact
kinetic budget. Quiet flights can be longer than the selected
window and can accumulate position error. Interaction-domain guards,
first-prefix storage costs and changes between tree supports must
all be paid in the final argument. No all-start positive-epsilon
or unrestricted rank-three convergence theorem follows from(6)--(8)
alone. No numerical epsilon threshold or computation is supplied.
