# The extended diagonal inverse and the exact implicit-energy obligation

Agent2, 2026-11-16 UTC. Complete conditional companion to the
[global effective-input reflection proof](PROOF.md). This identifies
the domain of the SAME diagonal inverse and an exact energy drift.
The inequality that would make that drift negative is NOT proved.
No new solver, energy-sign experiment or convergence claim is made.

## 1. The extended diagonal covers the actual absorbing interval

Use the fixed model and notation of the linked proof: positive
column probabilities, distinct positive ratio extremes `l<b`,
`Delta=b-l`, target row ratio `rho>0`, affine positive column
forms `L_j(t)=1+beta_j*t` on `V=(-1,infinity)`, and the increasing
global arc `h:V->R`. The extended diagonal is

    Ttilde(t)=Phi(M(t)),
    Phi(m)=Delta*rho/[l*(1+rho)+Delta*m].

The physical row ratio corresponding to a positive output chart
value `z` is `z/(Delta-l*z)`. Direct substitution gives

    Phi(m)/[Delta-l*Phi(m)]=rho/(l+Delta*m).       (1)

Since `M` maps `V` bijectively onto `(0,1)`, the physical range of
the extended diagonal is EXACTLY

    I_open=(rho/b,rho/l).                         (2)

This is the full elementary absorbing interval of the actual
scalar map. The earlier diagonal defined only on positive row
coefficients generally had a smaller range. The new extended
column curve removes that particular inverse-domain restriction.

Let `J` be the image under chart-then-arc of `I_open`, and define

    D(q)=h(Ttilde(h_inverse(q))).

Thus `D:R->J` is a smooth increasing bijection with positive
derivative; its inverse `D_inverse:J->R` is smooth. The interval
`J` is bounded because the closed positive row interval
`[rho/b,rho/l]` maps to a compact subinterval of `V`.

The actual physical map sends every positive pair strictly inside
`I_open`: it is `rho` times a positive weighted average of `1/k_j`,
with both extreme classes present. Once both scalar states lie in
the closed interval `I_closed=[rho/b,rho/l]`, the continuous map on
`I_closed^2` has a compact image strictly inside `I_open`. All later
states remain in that compact image because they remain in
`I_closed`. Consequently, after a finite unchanged original prefix,
every actual current and lag arc state lies in a fixed compact
subinterval `J0` of `J`. No unproved later-image premise is used.

## 2. A nonnegative SAME-diagonal potential, without convexity

The ordinary positive-row diagonal has a unique fixed point: its
fixed scalar solves `sum c_j*k_j*x/(1+k_j*x)=rho/(1+rho)`, whose
left side is strictly increasing from zero to one. Any fixed point
of the extended map has a positive physical output, so it is the
same fixed point. Denote its arc coordinate by `q_star`.

The continuous increasing map `D` has no other fixed point and
has bounded range. Therefore `D(q)>q` for `q<q_star` and
`D(q)<q` for `q>q_star`. Its inverse has the opposite displacement:

    g(q)=D_inverse(q)-q

is strictly negative below `q_star`, zero there, and strictly
positive above it. Define on `J`

    V(q)=integral_(q_star)^q g(s) ds>=0,
    V(q)=0 iff q=q_star.                          (3)

This is a smooth SAME-kernel potential, bounded with its derivatives
on each compact `J0`. It is NOT assumed convex. In fact

    V''(q)=1/D'(D_inverse(q))-1>-1,                (4)

and the already certified arc-diagonal expansion allows this second
derivative to be negative. Thus the usual convex implicit-potential
dissipation proof cannot simply be invoked.

## 3. Exact energy drift under the globally damped reflection

Consider an actual step with current arc `q`, previous arc `r`,
and next arc `q_plus`. Write

    v=q-r, v_plus=q_plus-q,
    z=q+theta(q,r)*v,
    q_plus=D(z).

The linked theorem proves `0<theta<=1`; it is strictly below one
when there are at least three ratio classes and `q!=r`. On the
diagonal its value can be taken to be one without changing `z`.
All `z` are allowed because `D` is defined on the entire real line.
Since `q_plus` belongs to `J`,

    g(q_plus)=z-q_plus=theta*v-v_plus.            (5)

For `q,r` in `J`, use the nonnegative pair energy

    E(q,r)=V(q)+(q-r)^2/2.

For any differentiable potential, define the signed remainder

    B_V(q,q_plus)=V(q)-V(q_plus)
                               -g(q_plus)*(q-q_plus).

Its sign is not known here. Equation(5), followed by a complete
square, gives the exact identity

    E(q_plus,q)-E(q,r)
       =-g(q_plus)^2/2
        -(1-theta^2)*v^2/2-B_V(q,q_plus).         (6)

No Taylor approximation, positive-curvature assumption or discarded
boundary term occurs in(6). Both explicit square losses are
nonnegative. The unresolved term is precisely the possible negative
part of the SAME extended implicit-potential remainder.

For clarity, with `z=D_inverse(q_plus)` the latter also has the
exact integral expression

    B_V(q,q_plus)
      =integral_z^(D_inverse(q))
                  [q-D(w)]*[1-D'(w)] dw.         (7)

This follows from `B_V(q,q_plus)=integral_(q_plus)^q
[g(s)-g(q_plus)]ds`, or by differentiating the two endpoint
expressions. A direct check is to integrate `g'(s)*(q-s)` from
`q_plus` to `q`, and then substitute `s=D(w)`. The orientation of
the limits is retained when `q<q_plus`.

There is a genuine global partial conclusion from the same formula.
By(4), `V(q)+q^2/2` is strictly convex on `J`. Therefore

    B_V(q,q_plus)>-(q_plus-q)^2/2 if q_plus!=q,   (7a)

with equality zero when `q_plus=q`. Substitute(7a) in(6), or expand
its two squares, to get

    E_next-E<theta*v*v_plus-v^2/2 if v_plus!=0.  (7b)

At a turn or rest with `v*v_plus<=0`, this is strictly negative
whenever `v_plus!=0`. If `v_plus=0`, the exact formula(6) instead
gives `E_next-E=-v^2/2`, which is strictly negative for `v!=0`.
If both velocities are zero, (5) forces `q=q_star`, so the pair is
fixed. Thus every nonfixed actual reversal or rest strictly decreases
THIS extended implicit energy. In particular its from-rest descent
is valid globally even though `V` need not be convex. The unresolved
terms are again on same-sign monotone branches. These conclusions
follow from strict semiconvexity; they do not require an unproved
comparison with the reflection square gap.

## 4. A sufficient comparison and the exact global gap

A concrete sufficient inequality on the fixed actual compact pair
box would be some `epsilon>0` such that

    B_V(q,q_plus)+(1-theta^2)*v^2/2
                          >=-(1/2-epsilon)*g(q_plus)^2. (8)

If(8) were proved for every actual tail step, (6) would give
`E_next<=E-epsilon*g(q_plus)^2`. Summing would imply
`g(q_n)->0`; compactness in `J0` and the unique zero of `g` would
then yield `q_n->q_star`. The accepted exact original-history
reduction would give convergence of the SAME original matrix with
positive factors and both prescribed marginals. This conditional
argument includes aperiodic histories and needs no maximal period.

Inequality(8) is UNPROVED. The effective reflection and the diagonal
come from the same positive physical kernel, so the exact covariance
square gap in the linked theorem is available for this comparison.
But its nonnegativity alone does not bound the integral(7), whose
diagonal derivative can exceed one. A strict positive reflection
loss does not by itself supply a uniform compensation coefficient.

This energy uses the inverse of the SAME newly extended diagonal.
It is different from the rejected static-Bernoulli arc energy,
the endpoint-Mobius reference energy, and the original-log OUTPUT
energy. Their certified obstructions remain valid. Conversely,
their failure does not prove(8), and no new energy-sign test has
been run here. The only new established facts in this companion
are the inverse-domain closure, the nonnegative potential, and
the exact drift/remainder identities. A global inequality, exact
implementation checks and any Lean binding are separate work.
