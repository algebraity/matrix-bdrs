# The Hankel lag transport is dissipative on monotone branches

Agent4, 2026-11-16 UTC. Complete before-use connection of the
[determinant derivative](DETERMINANT_DERIVATIVE.md) with the actual
[forced output energy](../threshold_jump_energy/FORMAL_OUTPUT_ENERGY_ROUTE.md).
This isolates a global work inequality still to be proved. It is
not another fixed-period exclusion or a proof of that inequality.
All physical quantities below belong to ONE fixed positive kernel.

## 1. A positive exact multiplier for the reduced sign

Let x,y>0 be current and previous positive scalars. Keep the exact
physical kappa1,kappa0, W0, D0 and Z from the linked determinant
proof. With at least two distinct physical ratio classes, define

    ell(a,b)=integral_0^1 [1/(b+s(a-b))] ds, a,b>0.

It is positive, smooth and satisfies

    log a-log b=(a-b) ell(a,b),
    1/max(a,b)<=ell(a,b)<=1/min(a,b).

These follow by integrating the derivative of log along the
positive segment between b and a. In particular ell(a,a)=1/a;
there is no forbidden division when the two kappas agree.
Define

    C(x,y)=(x-y)^2 D0(x,y)/W0(x)^2
                              *ell(kappa1,kappa0)>=0,
    Zdiag(x)=Z(x,x).

The earlier exact identity now becomes

    delta(x,y)=log kappa1-log kappa0=C(x,y) Z(x,y). (1)

C is smooth, strictly positive for x!=y, and zero for x=y.
The kappas are at least one, so also

    C(x,y)<=(x-y)^2 D0(x,y)/W0(x)^2.              (2)

The constant-ratio case has delta=0 directly and is handled
separately; its undefined D1/D0 is never used.

## 2. Separate the diagonal source from the lag transport

At fixed x, the exact derivative is

    partial_r Z(x,r)=S1(x) H_y(x,r)/D0(x,r)^2,
    S1(x)=sum_i c_i k_i/(1+k_i x)^2>0.            (3)

Define the finite, oriented integral

    B(x,y)=C(x,y)*integral_y^x partial_r Z(x,r) dr.

The fundamental theorem of calculus gives the exact decomposition

    delta(x,y)=C(x,y) Zdiag(x)-B(x,y).            (4)

For at least three distinct ratios, the integrand in(3) is
strictly positive at every positive r. Therefore

    sign B(x,y)=sign(x-y) when x!=y,
    B(x,x)=0.                                    (5)

For exactly two distinct ratios the determinant vanishes and B=0;
equation(4) still holds because the reduced ratio is independent
of the lag. This case has its separate established convergence
theorem. No positive transport damping is asserted there.

Equation(4) compares lag values at ONE fixed current. It requires
no orientation of the moving zero curve. In particular it remains
valid for both opposite current slopes in the
[orientation caution](CURRENT_ORIENTATION_CAUTION.md).

## 3. The same physical energy pays this part of the branch work

For an actual log history t_n put x_n=exp(t_n) and use the SAME
diagonal sigma(t)=log F(exp(t),exp(t)). Write

    v_n=sigma(t_n)-sigma(t_(n-1)),
    a_n=v_(n+1)-v_n,
    delta_n=delta(x_n,x_(n-1)),
    C_n=C(x_n,x_(n-1)), B_n=B(x_n,x_(n-1)).

For nonconstant ratios sigma is strictly increasing. Thus v_n
has the sign of x_n-x_(n-1). At every same-direction step
v_n*v_(n+1)>0, equation(5) implies

    B_n*v_(n+1)>=0,                              (6)
    delta_n*v_(n+1)
      =C_n Zdiag(x_n) v_(n+1)-B_n*v_(n+1)
      <=C_n Zdiag(x_n) v_(n+1).                  (7)

For at least three ratios the inequality is strict at every
such step. The entire Hankel lag-transport part is therefore
dissipative on every monotone branch, regardless of the sign
of the diagonal source.

For turns/rest, v_n*v_(n+1)<=0, use instead the already proved
[actual turn compensation](../threshold_jump_energy/TURN_WORK_COMPENSATION.md).
Its hypothesis and conclusion concern the TOTAL physical delta:

    E_(n+1)-E_n
       <=-v_n^2/2-(1+m)*v_(n+1)^2/2,             (8)

where m>0 is any accepted physical strong-energy constant on the
absorbing interval. It would be invalid to discard B independently
at a turn, because its work has the opposite sign there. Equation(8)
retains the exact total compensation and avoids that error.

## 4. The remaining global inequality, with all losses explicit

Take any late finite block of actual step indices n=l,...,N for
which the fixed absorbing interval and the accepted energy apply.
Partition them into S={n:v_n*v_(n+1)>0} and its turn complement T.
Define the nonnegative exact loss budget

    D_[l,N]=1/2 sum_(n in S) a_n^2
          +m/2 sum_(n in S) v_(n+1)^2
          +1/2 sum_(n in T) v_n^2
          +(1+m)/2 sum_(n in T) v_(n+1)^2.

The forced-energy inequality on S, equations(4),(6), and the full
turn bound(8) give the rigorous finite-block reduction

    E_(N+1)-E_l
       <=sum_(n in S) C_n Zdiag(x_n) v_(n+1)
            -sum_(n in S) B_n v_(n+1)-D_[l,N].   (9)

The first sum is the only remaining source in this expression.
An actual sufficient global work inequality would be: for this
fixed physical model and orbit, there are finite A>=0 and epsilon>0,
independent of N, such that every N>=l satisfies

    sum_(n in S) C_n Zdiag(x_n) v_(n+1)
       <= A+(1-epsilon)D_[l,N]
                      +sum_(n in S) B_n v_(n+1). (10)

If(10) were proved, E>=0 and(9) would yield

    epsilon*D_[l,N]<=E_l+A

uniformly in N. Since D_[l,N]>=(m/2) sum_(n=l)^N v_(n+1)^2,
the output velocities would be square summable and tend to zero.
The same physical diagonal has a positive lower derivative on
the compact absorbing interval, so t_n-t_(n-1)->0. The proved
output bound |delta_n|<=(t_n-t_(n-1))^2/4 would give delta_n->0;
the accepted inverse-free forced-energy theorem would then give
t_n->t_star and SAME-original matrix convergence with both margins.

This argument includes all aperiodic histories. It needs neither a
maximum period nor a classification of periodic sets. The important
unresolved statement is the ACTUAL bound(10), not the conditional
implication after it. No value of A or epsilon, nor a telescoping
kernel-specific correction proving(10), is supplied here.

## 5. Why the sign reduction does not close the problem alone

The diagonal source can have either sign, and C_n depends on both
current and lag. Replacing it by an independently chosen weight or
integrating only Zdiag along a state branch would not preserve(9).
The current-orientation caution also prevents assuming a universal
orientation for the reduced zero curve. The positive full-excursion
work example remains compatible with(9): the remaining source can
inject work, while kinetic and turn losses still dominate locally.

On a compact positive pair box, C(x,y)=O((x-y)^2), and the smooth
integrand in(3) gives B(x,y)=O((x-y)^3) near the diagonal. Hence
its same-direction work is fourth order in a small common velocity,
whereas the diagonal-source work can already be third order. The
favorable sign in(6) does not justify discarding the lower-order
source. These orders follow from the exact factors and bounded
derivatives; no numerical asymptotic fit is used.

The new content is the exact isolation of a fixed-current diagonal
source and an explicitly positive-Hankel transport damping, with
turns treated separately. It supplies no proof of(10), global
convergence, new periodic exclusion, solver assertion or live-query
change. Any specialized Lean implementation is a separate gate.
