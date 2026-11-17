# Global convergence from quantitative transport of the column-arc speed

Agent2, 2026-11-16 UTC. Complete before-use sufficient convergence
theorem for positive two-row data. It uses the proved
[global effective reflection](../global_arc_reflection/PROOF.md)
and extends the [arc-minimum-aligned class](../../2x3/arc_minimum_convergence/PROOF.md).
It gives explicit off-anchor and arbitrary-column-count classes.
It does NOT prove unrestricted two-row convergence.

## 1. SAME physical column curve and its global Hilbert contraction

Fix a positive two-row finite-column kernel, positive equal-total
prescribed marginals and any positive original auxiliary start.
Normalize column masses to probabilities `c_j` for scalar analysis.
Assume the physical ratios `k_j=K_0j/K_1j` are not all equal, and put

    l=min k_j, b=max k_j, Gamma=b/l>1,
    beta_j=(k_j-l)/(b-l) in[0,1].

Both extreme classes have positive probability. In the full
positive-column chart use

    X=exp(w)>0, L_j(w)=1-beta_j+beta_j*exp(w),
    P_j(w)=beta_j*exp(w)/L_j(w) in[0,1].

The low and high classes attain `P=0` and `P=1`. The ordinary
column-map output has endpoint Hilbert coordinate `S(w)`.
The normalized kernel here is `Kbar=(k,1)`. Fixed original column
factors cancel when the input forms and output forms are divided
by the SAME positive original column gauge; no target mass or
original start is changed by the scalar analysis.

There is a global elementary bound independent of column count:

    0<S'(w)<=kappa:=1-l/b<1.                     (1)

For completeness, put `u_i=r_i/sum_j Kbar_ij*c_j/L_j`. Its log
derivative is a positive probability average `v_i` of the numbers
`P_j(w)`, so `0<=v_i<=1`. If `z=u_0/u_1`, direct differentiation
of the output endpoint ratio gives

    S'(w)=[b*z/(1+b*z)-l*z/(1+l*z)]*(v_0-v_1).

The positive bracket equals `(b-l)z/[(1+l z)(1+b z)]` and is at
most `(b-l)/b`. The same physical mean chart makes `S'>0`.
This proves(1) on the entire positive-column curve, including
points with signed reference row coefficients.

The global column arc in these coordinates is the increasing
bijection `H:R->R` with speed

    a(w)=H'(w)=sqrt(Var_c(P_j(w)))>0.             (2)

Let `D=H composed with S composed with H_inverse`. The global
reflection theorem gives the SAME actual arc recurrence

    q_next=D(q+theta(q,r)*(q-r)), 0<theta<=1.     (3)

This identity, all inputs and every reflected arc point are
globally defined. In the constant-ratio case the scalar map is
constant and convergence is already immediate; that case is
separate and does not require an arc inverse.

## 2. A quantitative speed-transport theorem

Suppose a finite number `R>=1` satisfies

    a(S(w))/a(w)<=R for every real w,
    lambda:=kappa*R<1.                          (4)

The chain rule and(1) give

    0<D'(H(w))<=lambda<1.                       (5)

This is a SAME-metric estimate, not a combination of contractions
in different norms without accounting for their transport.

Here is the full convergence implication. The extended diagonal
maps onto the arc image `J` of the full physical absorbing interval
`(rho/b,rho/l)`, where `rho=r_0/r_1`. Every positive scalar history
enters a compact subinterval of `J` in both arc coordinates after
the elementary finite prefix. The inverse diagonal is smooth on
`J`. At its unique balanced fixed point `q_star`, define

    g(q)=D_inverse(q)-q,
    V(q)=integral_(q_star)^q g(s) ds,
    E(q,r)=V(q)+(q-r)^2/2.

Equation(5) makes `V''>=m:=1/lambda-1>0`. Hence

    (m/2)(q-q_star)^2<=V(q)<=g(q)^2/(2m).         (6)

The upper bound follows from the strong convexity tangent
inequality at `q_star` and completing a scalar square.
For an actual step let `v=q-r`, `v_next=q_next-q`. From(3),
`g(q_next)=theta*v-v_next`. The exact potential/kinetic identity
and the strong convexity remainder give

    E_old-E_next
      >=g(q_next)^2/2+(m/2)*v_next^2
      >=m*E_next.

Thus `E_next<=lambda*E_old` after that finite prefix. Nonnegative
energy tends geometrically to zero, and(6) forces every actual
arc state, hence every actual positive scalar state, to its unique
balanced limit. The already proved single-history original-input
transfer gives convergence of the SAME matrix sequence, positive
scaling factors, and both ORIGINAL equal-total prescribed marginals.
No one-sidedness, velocity decay, summability, period, or invariant
return-map premise remains in this sufficient theorem. The explicit
rate is for scalar arc-pair energy after the prefix.

## 3. Arbitrary column counts: an endpoint-mass criterion

Let `A>0` and `C>0` be the total probabilities on the low and high
ratio classes, and let `B=1-A-C>=0` be the total interior mass.
The finite variance pair expansion and the extreme values `0,1`
in(2) give for every `w`

    a(w)^2>=A*C,
    a(w)^2<=1/4.                                (7)

The upper bound follows directly from
`Var(P)<=E(P)(1-E(P))<=1/4`. Consequently

    a(S(w))/a(w)<=1/[2sqrt(A*C)].

Section2 therefore proves all-positive-start convergence whenever

    kappa^2<4*A*C.                              (8)

This is valid at every finite column count, for arbitrary positive
interior ratio locations and masses, and for every positive target
row ratio. It makes no fixed-point/arc-minimum alignment assumption.

A sharper bound is useful when the endpoint masses are unequal.
The contributions to the pair-variance expansion are

    A*C,
    sum_(interior j)c_j[A*P_j^2+C*(1-P_j)^2],
    sum_(interior i<j)c_i*c_j*(P_i-P_j)^2.

The middle line is at most `B*max(A,C)`: its bracket is a convex
quadratic on `[0,1]`, whose maximum is the larger endpoint value.
If `B>0`, the last line is `B^2` times a probability variance and
is at most `B^2/4`. If `B=0`, both lines vanish directly. Thus

    a(w)^2<=U:=A*C+B*max(A,C)+B^2/4.              (9)

Taking `R=sqrt(U/(A*C))` in Section2 proves convergence under

    kappa^2*[A*C+B*max(A,C)+B^2/4]<A*C.          (10)

This tends to the unconditional requirement `kappa<1` as the
interior mass tends to zero with positive limiting endpoint
masses. At `B=0`, the ratio of actual arc speeds is exactly one;
the theorem includes the known two-class convergence case.

An explicit unbounded-contrast, arbitrary-column-count subfamily
is obtained by taking any `Gamma>1`, any finite number of distinct
interior ratios in `(l,b)`, arbitrary positive interior masses
with total `B<1/Gamma`, and endpoint masses `A=C=(1-B)/2`.
Then `kappa=1-1/Gamma<1-B=2sqrt(A*C)`, so(8) applies. Every
positive row target and original start is allowed. For example
`B=1/(2Gamma)` supplies a positive such mass for every contrast
and every nonempty finite collection of interior columns. This
is an explicit sufficient class, not the unrestricted theorem.

## 4. Three classes: localize every possible speed increase

Now suppose there are exactly three ratio classes, with grouped
probabilities `A,B,C>0`, and normalized middle ratio `s in(0,1)`.
Write `P(w)=s exp(w)/(1-s+s exp(w))`. The exact speed is

    a(w)^2=B*(A+C)*(P(w)-P0)^2+a_min^2,
    P0=C/(A+C), a_min^2=A*C/(A+C).

It strictly decreases to its unique minimum at
`w0=log[C*(1-s)/(A*s)]` and strictly increases after it.
Let `w_star` be the unique balanced fixed point of `S`. This
section imposes NO equality between `w_star` and `w0`.

Every increasing contraction `S` moves toward its fixed point
without crossing it. Suppose first `w_star<w0`. A possible speed
increase `a(S(w))>a(w)` can occur only when the OUTPUT point
`z=S(w)` lies in `(w_star,w0)`:

- If `z<=w_star`, monotonicity and attraction give
  `w<=z<=w_star<w0`. Speed decreases along that interval.
- If `z>=w0`, attraction gives `w>=z>=w0`. Speed again decreases.

The case `w_star>w0` is the reflected order argument. The equality
case is the previously proved aligned class. In every case, at
any possible speed increase the output lies between the fixed
point and the arc minimum, where `a(z)<=a(w_star)`. The input
speed is always at least `a_min`. Since this ratio is at least
one, this proves the GLOBAL bound

    a(S(w))/a(w)<=a(w_star)/a_min.               (11)

This also identifies the location of possible nonconvexity of
the extended implicit potential without incorrectly identifying
its input and output variables. Outside the open ARC interval
between `H(w_star)` and `H(w0)`, its curvature satisfies
`V''>=1/kappa-1`; negative curvature is possible only inside
that interval (intersected with its actual domain `J`). It is
not asserted to be negative throughout that interval.

## 5. An explicit off-anchor global convergence condition

Evaluate the preceding speed formula at the balanced fixed point.
Equation(11) yields

    R_star^2=1+[B*(A+C)^2/(A*C)]*(P(w_star)-C/(A+C))^2.

Section2 therefore proves all-positive-original-start convergence
under the strictly weaker-than-alignment requirement

    kappa^2 *
      [1+B*(A+C)^2/(A*C)*(P(w_star)-C/(A+C))^2] < 1. (12)

At exact alignment the bracket is one. For every fixed positive
aligned model, continuity makes(12) true on a nonempty open
neighborhood in its positive THREE-CLASS parameters, including
nonzero fixed-point/anchor offsets. For a genuine `2×3` matrix
with three distinct ratios this is an ordinary open neighborhood
of its positive data. Splitting repeated equal ratios at a larger
width is not covered by this particular three-class argument.
The continuity here is elementary:
the scalar balancing equation has strictly positive derivative,
and its unique root varies continuously by strict monotonicity,
finite bracketing, and continuity of the finite sums. No unproved
open-set assertion about a nonlinear periodic orbit is involved.

In original scalar terms

    X_star=(1+b*x_star)/(1+l*x_star),
    P(w_star)=s*X_star/(1-s+s*X_star).

Thus all terms of(12) have explicit positive rational expressions
when the balanced scalar is supplied as an exact rational value;
otherwise the unique positive root is part of the stated premise.
The condition is independent of the original auxiliary start.

## 6. What remains open

Equations(8),(10),(12) are sufficient quantitative SAME-metric
conditions, with complete all-time convergence arguments. They
are not claims that every positive two-row model satisfies them.
The endpoint-mass conditions allow arbitrarily many ratio classes
and unbounded contrast; the off-anchor condition gives a genuine
open extension of the new three-class aligned family. Neither
proves all positive `2×3` or unrestricted `2×n` convergence.

When these bounds fail, the exact same-kernel reflected-input
square gaps, constant three-class anchor and localized possible
negative implicit curvature remain available. Their full branch
or excursion compensation is still unproved. No maximal period,
new periodic exclusion, solver condition, live source edit,
numerical convergence experiment or README change is asserted.
Independent exact controls, peer reviews and any complete Lean
binding are separate gates.
