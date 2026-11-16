# An exact constant-anchor formula for three-class reflected input

Agent2, 2026-11-16 UTC. Complete before-use algebra for a positive
two-row kernel with exactly three distinct column-ratio classes.
Repeated columns can be grouped. This sharpens the SAME effective
input in the [global arc-reflection proof](../../2xn/global_arc_reflection/PROOF.md).
It proves no global energy, convergence, periodic exclusion or query
condition.

## 1. The same positive column curve in endpoint coordinates

Write the three physical ratios as `l<k_mid<b`, let `Delta=b-l`,
and put

    s=(k_mid-l)/Delta in(0,1), q=1-s>0.

The normalized beta values are `0,s,1`. Let their positive grouped
column probabilities be `A,B,C`, respectively, with `A+B+C=1`.
The global positive-column chart has `t>-1`. Its endpoint Hilbert
coordinate is `log(1+t)` because the extreme beta values attain
the largest and smallest positive column ratios.

For a current chart `x` and lag chart `y`, use positive variables

    X=1+x, Y=1+y, L(X)=q+s*X, L(Y)=q+s*Y.

The three affine column forms are `(1,L(X),X)` at the current
state and `(1,L(Y),Y)` at the lag. These are the SAME original
positive column forms, not a new kernel or new row marginal.

Let `M_x(y)` be the normalized beta mean under the positive weights
`c_j L_j(y)/L_j(x)^2`. Its inverse odds and ordinary diagonal are

    N(X,Y)=(1-M_x(y))/M_x(y),
    N0(W)=(1-M(W-1))/M(W-1).

Direct summation of the three classes gives

    N(X,Y)
      =[A+B*q*L(Y)/L(X)^2]
                         /[C*Y/X^2+B*s*L(Y)/L(X)^2], (1)
    N0(W)=[A+B*q/L(W)]/[C/W+B*s/L(W)].               (2)

All denominators are strictly positive. In particular

    N0(W)=W*[q*(A+B)+A*s*W]/[C*q+s*(B+C)*W].        (3)

Its derivative has positive numerator
`C*q^2*(A+B)+2*A*C*q*s*W+A*s^2*(B+C)*W^2`.
It tends to zero as `W->0+` and to infinity as `W->infinity`.
Thus `N0` is a smooth increasing bijection of the positive line.

## 2. Exact arithmetic mixing with one constant

Define the raw endpoint reflection and the fixed anchor by

    W=X^2/Y>0,
    W0=C*q/(A*s)>0.                              (4)

Then direct substitution gives `N0(W0)=q/s`. Let

    H=q*Y+s*X^2>0,
    D=C*Y*L(X)^2+B*s*X^2*L(Y)>0,
    lambda=Y*L(X)^2*[C*H+B*s*X^2]/(D*H)>0.         (5)

The following identity is an exact positive-polynomial expansion:

    D*H-Y*L(X)^2*[C*H+B*s*X^2]
                         =B*s^2*q*X^2*(X-Y)^2.    (6)

Consequently `0<lambda<=1`, with equality to one exactly when
`X=Y`. The actual inverse-mean odds satisfy the exact mixing law

    N(X,Y)=lambda*N0(X^2/Y)+(1-lambda)*q/s.       (7)

Here is a proof without division by a possibly vanishing threshold
factor. The literal formulas imply

    N(X,Y)-q/s
       =(A*s*X^2-C*q*Y)*L(X)^2/(s*D),
    N0(X^2/Y)-q/s
       =(A*s*X^2-C*q*Y)*H
                         /[s*Y*(C*H+B*s*X^2)].   (8)

Multiplying the second identity by the positive `lambda` in(5)
gives the first. This proves(7) even when both differences vanish.
The middle class mass `B` controls the strict mixing deficit in(6).
The anchor `W0` depends on the endpoint masses and the middle ratio;
it does not depend on the target row ratio `rho`.

## 3. Locate the SAME effective reflected input exactly

Let `R=R_x(y)` be the effective chart input from the global theorem,
and write `U=1+R>0`. Its exact defining moment match is equivalent
to

    N0(U)=N(X,Y).                                (9)

Thus(7), monotonicity of `N0`, and `N0(W0)=q/s` prove that `U`
always lies in the closed interval with endpoints `W` and `W0`.
If `X!=Y` and `W!=W0`, it lies STRICTLY between them. The guards
are explicit:

- If `X=Y`, then `lambda=1` and `U=X=W`.
- If `W=W0`, then `N(X,Y)=q/s` and `U=W0`, including nonzero lags.

In endpoint Hilbert coordinates `S=log X`, `T=log Y`, the effective
input therefore lies between

    2*S-T and S0=log(C*q/(A*s)).                  (10)

Away from the two equality guards its displacement from ordinary
reflection has EXACTLY the sign of `S0-(2*S-T)`. This is a
constant-anchor description, not a claim that the endpoint-Hilbert
reflection is always attenuated toward the CURRENT state. Those
are different statements; only the centered column ARC has the
previously proved global current-centered damping.

## 4. Transfer through the actual positive row update

The original row ratio `rho>0` has not entered(1)-(10). It acts
through the SAME positive output map. If the inverse mean odds are
`n>0`, then the actual next physical row ratio is

    z=rho/[l+Delta/(1+n)].

The endpoint coordinate of its positive column form is

    Psi(n)=(1+b*z)/(1+l*z)
       =[(l+b*rho)*n+b*(1+rho)]
                         /[l*(1+rho)*n+b+l*rho]. (11)

Its derivative is positive because the two-by-two determinant of
these coefficients is `rho*(b-l)^2>0`. Therefore the actual next
endpoint parameter `Psi(N(X,Y))` lies between the ordinary
diagonal output `Psi(N0(X^2/Y))` and the fixed positive constant
`Psi(q/s)`. These bounds are strict under the same unequal-input
and unequal-anchor guards. Taking logarithms preserves them.

More explicitly, applying any increasing positive fractional-linear
function to a strict arithmetic mixture gives a strict arithmetic
mixture of the two images: the new weights are proportional to the
old weights times their positive denominators. This observation
can be applied to(7),(11), but it does not authorize changing a
whole trajectory to a sequence of unrelated mixtures.

## 5. Global scope and the remaining convergence task

The proof applies to every positive two-row model having exactly
three distinct physical column ratios, with arbitrary positive
grouped masses, arbitrary target `rho`, every positive physical
history, and the full extended positive-column chart. It supplies
a fixed geometric anchor for the otherwise state-dependent input
reflection bias. Both repeated endpoint states and arbitrarily
large finite velocities are retained. No temporal ordering,
reciprocal symmetry, balanced rows or period is assumed.

The formulas alone do not prove that the bias decreases the SAME
implicit energy or its total branch work. The fixed anchor generally
differs from the balancing fixed point. An arbitrary mixture with
a constant does not establish convergence of an inertial recurrence,
and endpoint-Hilbert diagonal contraction cannot be combined with
arc reflection contraction without a metric-transport argument.
The exact coefficient(5) and its positive square deficit(6) are
available for that further SAME-kernel comparison.

No actual periodic point, maximal period, global two-row or
three-column theorem, new SAT/UNSAT restriction, live input edit or
README change follows from this packet. Exact implementation controls
and any formal binding remain separate gates.
