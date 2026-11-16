# An exact polynomial test for crossing on the positive axis

Agent2, 2026-11-16 UTC. Complete analytic derivation before use.
Independent reviews and specialized Lean binding are pending.
This gives a finite sign test, not an all-period exclusion or
global two-row convergence theorem. No query was modified.

## 1. The complete test

Let P(k)=d+c*k+b*k^2+a*k^3 have real coefficients. Say that
P crosses if it takes BOTH a strictly positive and a strictly
negative value for k>0. Define the quadratic test T(A,B,C) by

* A>0: `C<0 or (B<0 and B^2-4*A*C>0)`;
* A<0: `C>0 or (B>0 and B^2-4*A*C>0)`;
* A=0: `B*C<0`.

Then P crosses exactly in the following cases:

\[
\begin{array}{ll}
a=0:&T(b,c,d),\\
a\ne0,\ d=0:&T(a,b,c),\\
ad<0:&\text{always},\\
ad>0:&\Delta>0\ \text{and}\ (ac<0\ \text{or}\ ab<0),
\end{array}
\tag{1}
\]

where the last two lines assume a,d are nonzero, and

\[
\Delta=18abcd-4b^3d+b^2c^2-4ac^3-27a^2d^2.
\tag{2}
\]

All branches are polynomial equalities/strict inequalities.
The zero polynomial fails this crossing test and must be retained
as a separate exception whenever an application permits it.

## 2. Linear and quadratic proof, including zero endpoints

A linear polynomial B*k+C crosses exactly when B*C<0:
its unique zero is then positive and simple. Constants and a
zero at the boundary k=0 do not produce both signs on k>0.

For A*k^2+B*k+C with A>0, the polynomial is positive for large
k. If C<0 it is negative near zero and crosses. If C>=0, a
negative value on the positive axis occurs exactly when its
positive minimum at k=-B/(2A) is negative: this requires B<0
and discriminant B^2-4AC>0. This includes C=0: B<0 gives
negative values just to the right of zero, while the other cases
do not. When A<0, change the sign of every coefficient. This
proves the test T without a distinct-root or nonzero-endpoint
assumption.

If a=0 the first line of (1) follows. If a!=0,d=0, factor the
strictly positive k from P; the remaining quadratic has exactly
the same signs on the positive axis. This proves the second line.

## 3. Cubics with nonzero constant and leading coefficient

If ad<0, the signs near zero and positive infinity are opposite,
so both signs occur. Suppose instead ad>0. Multiplying P by
the sign of a changes no crossing property or discriminant sign;
thus assume a>0,d>0. Negative values on the positive axis then
occur exactly when there are TWO distinct positive simple roots:
the polynomial starts positive, becomes negative, and returns
positive at infinity. Conversely two such roots give a negative
interval. A double positive root merely touches zero and does
not suffice.

For completeness, Delta>0 is equivalent to having three distinct
real roots. An odd real cubic has at least one real root r, by
continuity and its opposite infinite limits. Divide P=(k-r)G(k),
where G is a real quadratic of leading coefficient a. Direct
coefficient expansion gives

    discriminant(P)=discriminant(G)*G(r)^2.

Thus positive Delta makes G have two distinct real roots, neither
equal to r. Conversely three distinct real roots give positive
Delta by that same identity. If Delta=0, a repeated root occurs.
This proves the required discriminant fact by quadratic division;
no numerical root computation or external classification is used.

With a,d>0 the product of three real roots is -d/a<0. If all
three are distinct, they are either all negative, or exactly two
are positive and one negative. In the all-negative case both
middle coefficients are strictly positive by expanding their
linear factors. Conversely if b,c are both nonnegative, every
monomial contribution to P is nonnegative on k>0 and its
constant contribution is positive, so it has no positive root.
It follows that the two-positive-root case is exactly

    Delta>0 and (b<0 or c<0).

Reversing the initial sign change expresses those two sign tests
as ab<0 or ac<0. This proves the last line of (1), including all
zero middle-coefficient cases.

## 4. A necessary state-only test for actual phase pairs

The complete [pair-response crossing proof](../pair_response_crossing/PROOF.md)
gives, for two actual positive updates with at least two distinct
physical column ratios,

\[
E_{y,x,z}(k)-E_{v,u,w}(k)
=\frac{kP(k)}{(1+kx)^2(1+ku)^2},
\]

where

\[
\begin{aligned}
d&=z-w+\rho[2(x-u)-(y-v)],\\
c&=z(2u+y)-w(2x+v)+\rho(x^2-u^2-2uy+2xv),\\
b&=zu(u+2y)-wx(x+2v)+\rho(vx^2-yu^2),\\
a&=yzu^2-vwx^2.
\end{aligned}
\tag{3}
\]

Its necessary condition is exactly `all four coefficients zero OR
the test (1) holds`. No positive-axis evaluation variable, Gram
matrix or unknown column measure is needed to express this test.
That theorem also proves the zero-polynomial exception equivalent
to identical positive triples. Thus in a least-period word every
pair of distinct phases must satisfy the crossing test, even if
some scalar entries repeat. For a nonconstant word with repeated
shorter period, the zero exception must remain explicit.

The necessity applies at every period to the exact positive
two-row scalar class. It is not a sufficient condition for a
shared positive mass solution, an all-period exclusion or a
convergence theorem. The large polynomial degrees introduced by
substituting (3) are a computational tradeoff; no solver benefit
or complete periodic infeasibility is asserted.

## 5. Exact finite verification

The [standalone checker](../../../code/2xn/cubic_crossing_test/check.py)
uses known rational real-root factors, repeated roots, zero roots,
irreducible positive quadratic factors and actual noncyclic scalar
updates. It verifies the discriminant division identity and the
exact branch test with no approximate root or sign. Its finite
fixtures supplement the universal proof, rather than replacing it.
No solver, numerical campaign, production assertion or earlier
frozen proof is changed.
