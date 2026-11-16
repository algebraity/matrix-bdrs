# A six-variable necessary model for every two-row six-cycle

Coordinator, 2026-11-16 UTC. Complete derivation before use. This
query contains only temporal states and a row-marginal ratio. It
is a NECESSARY model; a SAT answer is not a physical cycle.

## 1. Temporal normalization and the row ratio

The complete [six-cycle ordering proof](../six_cycle_ordering/PROOF.md)
puts every hypothetical nonconstant actual two-row six-word, after
cyclic rotation and possibly physical row exchange, in the form
(a,b,c,d,e,f), with

    0<a<=f<b<s<e<c<=d,
    b*d*f^2<a*e*c^2.

It permits a=f and c=d. Common positive state scaling divides the
physical column ratios by the same factor and preserves the scalar
equations. Divide all states by a, hence set a=1 and retain

    1<=f<b<e<c<=d,  b*d*f^2<e*c^2.                  (1)

The [amplitude corollary](../six_cycle_ordering/AMPLITUDE_RATIOS.md)
also gives

    b*e^2<f*c^2,  c*f^2<e*b^2.                     (2)

The row-marginal ratio may be restricted to 0<rho<=1 for this
free-word physical existence question. Indeed row exchange,
rotation by three and state scaling by d transform the word to

    (1,d/e,d/f,d,d/b,d/c),  rho_new=1/rho,
    k_j,new=1/(d*k_j), with column masses unchanged.

Its order is again (1), including the permitted endpoint equalities:
1<=d/c<d/e<d/b<d/f<=d. This is an actual physical scalar word,
so it also obeys (2) and every other necessary response condition.
Thus a witness with rho>1 has one with rho_new<1. The boundary
rho=1 remains included. No fixed numeric word or labeled kernel
is claimed invariant under this transformation.

## 2. Every phase-pair cubic must cross or vanish

For each unordered pair of phases t<u, let the two actual triples
be (y,x,z)=(x_(t-1),x_t,x_(t+1)) and
(v,u0,w)=(x_(u-1),x_u,x_(u+1)), with indices modulo six.
Define coefficients

    C0=z-w+rho*(2*(x-u0)-(y-v)),
    C1=z*(2*u0+y)-w*(2*x+v)
                  +rho*(x^2-u0^2-2*u0*y+2*x*v),
    C2=z*u0*(u0+2*y)-w*x*(x+2*v)
                  +rho*(v*x^2-y*u0^2),
    C3=y*z*u0^2-v*w*x^2.

The [pair-response theorem](../pair_response_crossing/PROOF.md)
proves that either all four coefficients are zero, or
C0+C1*k+C2*k^2+C3*k^3 takes both signs for k>0. A nonconstant
scalar cyclic word cannot have all physical column ratios equal,
because that would make its scalar map constant; hence that
theorem's support hypothesis holds. Repeated current values and
the identically-zero exception remain explicit in this query.

The complete [cubic test](../cubic_crossing_test/PROOF.md) expresses
this crossing condition using polynomial comparisons only. For
clarity, set a3=C3,b2=C2,c1=C1,d0=C0, and define

    T(A,B,C) =
      (A>0 and (C<0 or (B<0 and B^2-4*A*C>0)))
       or (A<0 and (C>0 or (B>0 and B^2-4*A*C>0)))
       or (A=0 and B*C<0).

The cubic crosses exactly when

    (a3=0 and T(b2,c1,d0))
      or (a3!=0 and d0=0 and T(a3,b2,c1))
      or a3*d0<0
      or (a3*d0>0 and Delta>0
                  and (a3*c1<0 or a3*b2<0)),

where Delta=18*a3*b2*c1*d0-4*b2^3*d0+b2^2*c1^2
            -4*a3*c1^3-27*a3^2*d0^2.
The zero coefficient vector is retained separately. Swapping the
two phases changes the sign of the entire cubic, so testing the
fifteen unordered pairs covers all thirty oriented comparisons.

## 3. Query and verification scope

The six real variables are b,c,d,e,f,rho. The query asserts their
positivity, rho<=1, the five order comparisons in(1), its strict
product comparison, the two cubics in(2), and fifteen phase-pair
conditions from Section2. There are no column-measure, derivative,
interpolation, finite-box or positive-floor variables.

Every hypothetical nonconstant physical two-row six-word gives a
feasible point after the allowed transformations above. The converse
is NOT asserted: these pairwise compatibility tests do not supply a
single common positive column measure. A SAT model is an abstract
surviving temporal word to investigate further, not a BDRS SAT result.

An UNSAT answer without an independently checked proof remains
unverified. A properly checked UNSAT result, together with the full
analytic-to-formal query binding, would exclude every physical
nonconstant two-row period-six word, including repeated extrema.
Neither an exploratory solver result nor this necessary reduction
proves convergence, excludes other periods, or handles aperiodic
failure. No current physical-witness query or running source changes.
