# The reflection damping pays an exact amount of the SAME implicit energy

Agent2, 2026-11-16 UTC. Complete conditional algebra supplementing the
[implicit-energy target](IMPLICIT_ENERGY_TARGET.md). This proves that
the established reflection damping always improves that energy relative
to undamped reflection. It does NOT prove that the remaining excess is
nonpositive. No test, new energy candidate, solver or implementation
result is asserted.

## 1. A globally defined convex dual without an outside theorem

Use the SAME extended arc diagonal `D:R->J` and the potential
`V'(q)=D_inverse(q)-q` from the linked proof. Set

    A(q)=V(q)+q^2/2, q in J.

Then `A'(q)=D_inverse(q)` is a smooth increasing bijection from
`J` to the entire real line, and `A''>0`. For every real `w`, the
strictly concave function `q->w*q-A(q)` therefore has its unique
maximum at `q=D(w)`: its derivative is positive below that point
and negative above. Define its finite maximum explicitly by

    Astar(w)=w*D(w)-A(D(w)), w in R.             (1)

Direct differentiation gives `Astar'(w)=D(w)` and
`Astar''(w)=D'(w)>0`. The maximality also proves, without any
duality theorem, that for every `q in J` and `w in R`,

    A(q)+Astar(w)>=w*q,

with equality exactly when `w=D_inverse(q)`. In particular

    W(q)=A(q)+Astar(q)-q^2>=0,                  (2)

and its only zero is the unique fixed point of `D`. This `W` is
a static nonnegative gap; it is not a claimed decreasing function.

## 2. Exact dual-remainder expression for one actual energy step

For the actual step write `v=q-r`, `w=theta(q,r)*v` and
`q_plus=D(q+w)`. The SAME pair energy is

    E(q,r)=V(q)+(q-r)^2/2.

For the strictly convex function `Astar`, its nonnegative remainder
with the displayed orientation is

    Bstar(q,q+w)=Astar(q)-Astar(q+w)+w*D(q+w).

Equation(1) at `q+w` gives, by literal substitution,

    E(q_plus,q)-E(q,r)=Bstar(q,q+w)-v^2/2-W(q). (3)

For example the next energy equals
`w*D(q+w)-Astar(q+w)+q^2/2`, whereas the current energy equals
`A(q)-q^2/2+v^2/2`; subtracting proves(3). No sign of `V''`
has been used. The exact integral form is

    Bstar(q,q+w)=integral_0^w s*D'(q+s) ds>=0.   (4)

This follows either by integration by parts or by differentiating
both sides in `w`, with common value zero at `w=0`. For negative
`w`, both the integrand and the integration orientation reverse,
so the same nonnegative expression is obtained.

## 3. Strict energy improvement from the actual reflection damping

Hold the CURRENT and PREVIOUS arc states `q,r` fixed and vary an
auxiliary real number `lambda` from zero to one. The next state
`D(q+lambda*v)` belongs to `J` for every such `lambda`, because
the extended diagonal is defined on the entire real line. Direct
differentiation, or(4), gives

    d/dlambda E(D(q+lambda*v),q)
                         =lambda*v^2*D'(q+lambda*v)>=0. (5)

Consequently the actual damped-reflection output has no larger
energy than the undamped reference `D(q+v)`. Its EXACT improvement
is

    E(D(q+v),q)-E(D(q+theta*v),q)
          =v^2*integral_theta^1 lambda*D'(q+lambda*v) dlambda.
                                                               (6)

This is strictly positive when `v!=0` and `theta<1`. The global
reflection theorem supplies precisely those conditions for at
least three distinct physical column-ratio classes and unequal
inputs. For exactly two classes `theta=1` and this improvement
vanishes, consistently with exact reflection. These are global
finite-velocity comparisons, not local Taylor expansions.

Thus the favorable INPUT reflection is favorable for this specific
implicit energy even when its potential is nonconvex. The statement
does not require a new comparison between raw and projective matrix
ordering or an assumption that the diagonal arc derivative is at
most one.

## 4. The unproved SAME-kernel comparison is still essential

Combining(3) and(6) shows that nonincrease of the actual energy
would follow exactly from

    Bstar(q,q+v)-v^2/2-W(q)
      <=v^2*integral_theta^1 lambda*D'(q+lambda*v) dlambda. (7)

The left side is the undamped reference's energy excess; it is not
assumed nonpositive. The right side is the actual physical damping
gain. Both arise from the SAME kernel through `D` and the moment-
matched `theta`. The established square-gap formula controls that
`theta`, but no bound proving(7), strictness off the fixed pair, or
a uniform cumulative version has been obtained here.

The already accepted from-rest/turn result remains valid because
`A''>0`. Formula(7) isolates the remaining task on same-sign
branches or complete excursions. A bound for an arbitrary monotone
bounded restoring `D` would be false: those bare assumptions do not
impose the physical coupling. No such shortcut is used.

This is an exact reduction of the existing SAME implicit-energy
target, rather than a new proposed potential. No global two-row
theorem, finite-return decrease, maximal period, solver cut, energy-
sign test or alteration of a live source follows from this file.
