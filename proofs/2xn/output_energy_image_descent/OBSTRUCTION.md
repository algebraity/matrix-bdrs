# The actual output energy can increase on the compact physical image

Coordinator, 2026-11-16 UTC. Complete analytic proof before the
standalone exact checker. This refutes the strict one-step target
in [the conditional reduction](REDUCTION.md), using its SAME output
energy. It does not refute global convergence or an excursion-level
energy argument. The old five-column fixture is reused with a new
energy calculation; the earlier corrected-metric calculation is
not a premise.

## 1. Exact positive data and a compatible predecessor

Take kernel rows k and one, with

    k=(2^27,2^22,2^18,2^53,1/4),
    c=(1,2^16,2^36,2^24,2^15)/68736352257,
    rho=1/512, r=(1,512)/513.

All data are strictly positive rational, with sum c=sum r=1.
Use the actual two-row map F of the linked reduction and put

    o=2^-26, y=2^-20, x=F(y,o), z=F(x,y), T(v)=F(v,v).

Its positive scalar output interval has closure
I=[rho/max k,rho/min k]=[2^-62,2^-7]. Both o and y lie strictly
inside I, so (x,y) belongs to the exact compact image D1=G(I^2).
This is stronger than checking the two coordinates separately.
The checker also verifies F(y,max I)<x<F(y,min I) directly.

Exact rational expansion and positive denominator clearing give

    z<x<y, z<T(z), T(x)<x,                        (1)
    9/4<T(x)/T(z)<5/2,                           (2)
    1<T(y)/T(x)<9/8,                             (3)
    1<x/T(x)<8/7.                                (4)

These are finite rational comparisons of the displayed sums, not
rounded decimals or inequalities inferred from numerical quadrature.
They can be reproduced without any transcendental evaluation.

## 2. Bracket the exact fixed point without approximating it

Let s be the unique positive fixed scalar. Existing physical diagonal
properties give T strictly increasing and T(v)-v positive below s
and negative above s. From (1),

    z<s<x, and T(z)<s<T(x).

Write sigma(t)=log T(exp t), mu=sigma', and f(t)=t-sigma(t).
On positive finite nonconstant data 0<mu<1, so f is strictly
increasing and f(log s)=0. The exact output potential is

    V(t)=integral_(log s)^t mu(q) f(q) dq.

It is nonnegative on the entire real line. For log s<=t<=log x,
f(t) is between zero and C:=log[x/T(x)]>0. Integrating against
mu therefore gives

    0<=V(log x)
      <=C[log T(x)-log s]
       <C log[T(x)/T(z)].                        (5)

This is an inequality on the WHOLE integration interval, proved by
monotonicity. No numerical integral or fixed-point enclosure enters.

## 3. Elementary logarithm bounds with rational margins

Put

    A=log[T(x)/T(z)], B=log[T(y)/T(x)],
    C=log[x/T(x)].

Equations(2)-(4) imply

    4/5<A<1, 0<B<1/8, 0<C<1/7.                  (6)

Here are explicit elementary justifications. For q>1,
log q<q-1, since its derivative1/q is below one. Also

    log q>2(q-1)/(q+1),

because the derivative of their difference is
(q-1)^2/[q(q+1)^2]>0 and the difference vanishes at one.
Thus log(3/2)>2/5, and log(9/4)=2log(3/2)>4/5.
For the other bound, exp(1)>1+1+1/2+1/6=8/3>5/2
by the positive exponential series, giving log(5/2)<1.
This proves all of(6) with strict margins.

## 4. The SAME inverse-free output energy increases by more than 1/6

The energy under test is exactly

    E(v,w)=V(log v)+[log T(v)-log T(w)]^2/2.

Since z<x<y, the NEW squared output velocity is A^2 and the OLD
one is B^2. Nonnegativity of V(log z), (5) and (6) give

    E(z,x)-E(x,y)
       >=-V(log x)+(A^2-B^2)/2
        >-C A+(A^2-B^2)/2
        >8/25-1/128-1/7
         =3793/22400
         >1/6.                                   (7)

The last excess over1/6 is exactly179/67200>0. Thus even on the
compact invariant physical image D1 this candidate does not give
one-step dissipation. No integral sign, eigenvalue, limiting zero
mass or estimated root is used in(7).

## 5. Two literal positive original updates

Let K have rows k and one, set Q_j(v)=c_j/(1+k_j v), and define

    M0=diag(y,1) K diag(Q(y)),
    v_initial=Q(y)/Q(o).

All entries and the auxiliary start are positive rational; M0 has
exact column sums c. Apply the literal original update twice:

    u_i=r_i/sum_j X_ij v_previous,j,
    v_new,j=c_j/sum_i X_ij u_i,
    X_new,ij=u_i X_ij v_new,j.

Starting cumulative row coefficients at(y,1), their ratio after
the first update is x, and after the second is z. These identities
are checked independently from the reduced sums. Both updates have
exact column sums c and positive scaling factors. Thus(7) concerns
an energy change after a valid original update, with a genuine
predecessor in the absorbing square.

For the original input M0's own canonical row ratios, k becomes y*k
and each scalar v becomes v/y. Then

    T_new(v/y)=T_old(v)/y,
    sigma_new(t)=sigma_old(t+log y)-log y.

The derivatives and f translate, V_new(t)=V_old(t+log y), and all
squared output differences are unchanged. The energy increase is
therefore also valid in the input's canonical coordinate convention.
It is not transferred to an unrelated physical trajectory.

## 6. What is ruled out and what remains open

The strict-D1 energy target from the linked reduction is false.
Its conditional compact-convergence implication remains valid,
but its hypothesis is now contradicted by this exact positive
2x5 data. The inverse-free forced-energy inequality, turn
compensation and positive-Hankel transport identities remain valid;
they allow signed injection on a same-direction step.

This is a candidate-energy obstruction, not a periodic orbit or
nonconvergence witness. No period bound, higher-period exclusion,
solver answer, three-row theorem, deeper-image descent or failure
of every multistep correction is asserted. The earlier72 negative
quadrature controls did not prove the target; a strategically
chosen old fixture exposed the gap. The proof here replaces the
new positive quadrature estimate with exact analytic bounds.
