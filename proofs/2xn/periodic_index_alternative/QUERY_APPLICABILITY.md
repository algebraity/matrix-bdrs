# Where the existential index alternative can justify a search restriction

Agent4, 2026-11-16 UTC. Complete before-use applicability proof for
[the planar index alternative](PROOF.md). Its topological Lean binding
and every new query emitter remain pending. None of the statements
below changes or authorizes editing an existing live query.

## 1. A cut on some orbit is not a cut on the supplied orbit

For each fixed physical map G, the proved analytic implication is

    some nonconstant p-word exists
       => some nonconstant p-word has det(I-DG^p)<=0.           (1)

The new word uses the SAME physical data but can be a different
orbit or have a smaller least period dividing p. Repeated scalar
values are allowed. Thus a future query retains existential
completeness under this restriction only if its word class still
contains a suitable alternative, or a separate symmetry-adapted
index argument is proved for that class. An actual sink or flip
saddle can have det(I-DG^p)>0; (1) does not reject that given word.

Physical parameter constraints alone are preserved in (1), since
G is unchanged. Extra bounds on the chosen word's phases, strict
node distinctness or anti-periodicity are not automatically preserved.
Changing the chosen period, padding a word or changing an encoding
must likewise have its own exact map/monodromy bridge.

## 2. Complete finite Stieltjes queries: compress first, apply index second

The [finite completeness proof](../stieltjes_periodic_search/FINITE_COMPLETENESS.md)
shows that any finite-column physical nonconstant p-word has a
realization with at most p+1 original column ratios. Its diagonal
Stieltjes function then has at most p positive poles. Positive
repeated-pole splitting pads this to exactly N=p terms, preserving
the entire scalar map. The existing Stieltjes domain permits equal
poles, repeated state values, all positive masses, arbitrary positive
parameters and only excludes a constant word.

The correct order when adding an index condition is:

1. Start from any proposed physical p-cycle.
2. Apply the EXISTING phase-preserving compression, obtaining a
   physical model with at most p+1 distinct column ratios and an
   actual nonconstant p-word.
3. Apply (1) to THIS compressed physical map, obtaining an alternative
   word with the weak monodromy sign in the same compressed model.
4. Express its same entire diagonal function by its at most p
   positive Stieltjes poles, pad repeated poles to N=p if needed,
   and rotate/scale the new word to the existing minimum-phase gauge.

The derivative sign then belongs to the compressed model itself.
It is NOT inferred to survive the first compression: that argument
preserves the finitely many phase equations, not in general the
current derivatives at their nodes. Applying index before compression
and silently transporting its multiplier sign would leave a gap.

Padding preserves the entire function and map, so also its derivative.
Positive coordinate scaling and row exchange are smooth conjugacies
and preserve the monodromy spectrum. Rotating a periodic point gives
similar p-return monodromies because the physical one-step map has
invertible derivative. The query allows all p-words with a smaller
least period, so this possible change of orbit does not leave its
word domain. Consequently the analytic index theorem can support a
future existentially complete N=p Stieltjes restriction, after a full
new derivative/emitter/AST and formal theorem binding.

The same-map argument applies to a complete fixed-shape two-row
physical query which allows every nonconstant p-word. It supplies
no planar claim for arbitrary three-row/four-dimensional queries.

## 3. Strict Hermite witnesses: no automatic necessary cut

The existing strict Hermite query is a SUFFICIENT witness family,
not the complete semidefinite interpolation model. It requires a
strictly ordered scalar six-word and positive definite interpolation
matrices. The alternative in (1) stays in the same finite physical
map, but can have repeated scalar phase values. Then divided
differences and the strict Gram representation can become singular.

The universal no-two/no-three results imply a nonconstant physical
six-word has least period six; they do not imply that all six scalar
values differ. Tied extrema remain explicitly possible in the
proved temporal ordering. Neither positive physical pole weights
nor nondegenerate return alone has been shown here to eliminate
those ties or supply the required strict interpolation data for the
alternative orbit.

It follows that (1) does NOT yet prove that every feasible strict
Hermite family has a feasible strict-Hermite tuple with the weak
index sign. An extra perturbation/transversality or closure theorem
would be needed. One may intentionally search a narrower sufficient
subfamily, but any UNSAT result would then have only that narrower
scope. It must not be labeled a sound necessary cut for the entire
original strict family or for all physical six-cycles.

## 4. Anti-four/eight family: a different map keeps the symmetry

There is a separate symmetry-adapted argument for the CURRENT
[reciprocal-symmetric anti-eight family](../../2x3/symmetric_antiperiodic_eight/PROOF.md).
It is not an application of (1) that assumes the alternative G^8
orbit remains anti-four.

For its balanced reciprocal-symmetric physical map, the log map
commutes with R(t,u)=(-t,-u): G R=R G. The absorbing square D is
symmetric about zero. Put

    H=R composed with G^4.

Then H is smooth, maps D into its interior, has determinant in (0,1)
and has the distinguished fixed point zero. Its derivative at zero
is -A_mu^4, whose eigenvalues have modulus mu²<1. A large centered
ball containing D therefore meets every hypothesis of the general
index alternative for H; its total image lies in D.

A nonzero H-fixed point v satisfies

    G^4(v)=R v,  G^8(v)=v.                       (2)

Conversely any anti-four state cycle satisfies the H fixed equation.
Commutation shows its entire orbit has the same anti-four relation.
It cannot have a least period dividing four, since (2) would give
v=R v=0; every other divisor of eight divides four. It therefore
has least period eight.

If one nonzero H-fixed point exists, the general alternative applied
to H gives another (possibly the same) nonzero H-fixed point w with

    det(I-DH(w))=det(I+DG^4(w))<=0.              (3)

This alternative DOES retain anti-four symmetry because that is the
fixed-point equation of H itself. It also retains exactly the same
M,eta and physical kernel/masses.

Let L=DG^4(w). Oddness gives DG^4(R w)=DG^4(w), so at this point

    DG^8(w)=L², 0<det L<1.

From (3), 1+tr L+det L<=0, hence
det(I-L)=1-tr L+det L>0. Therefore

    det(I-DG^8(w))=det(I-L)*det(I+L)<=0.          (4)

Thus either the half-return condition (3) or its weaker full-return
consequence (4) has an existential alternative within the anti-four
class, once the index theorem is formally bound.

The current five-variable family contains that alternative. Rotate
its word to a scalar minimum m. Anti-four gives maximum 1/m, and
nontriviality gives m<1. Write d=1/m, and let a,q,p be the next three
phases. Then

    1/d<=a<1, 1/d<=q<=d, 1/d<=p<=d.

The weak inequalities come from the minimum/maximum definition.
For the strict a<1, the predecessor is at least m and F decreases
in its lag, so a<=F(m,m)<1 by the proved strict diagonal squeeze.
Every scalar output lies in (1/M,M), hence d<M. The same positive
eta gives G0<0 and P0>0 under the already proved lossless elimination.
All thirteen current family guards and four physical transitions
are therefore preserved after reparameterization of this alternative.

Rotating w does not change the sign in (3), since H commutes with G
and its derivatives at consecutive H-fixed points are conjugate by
the invertible DG. The full-return sign is likewise invariant.
The present weak endpoint bounds matter: tightening them or adding
arbitrary phase boxes would require a new argument. No strictly
ordered anti-eight subfamily closure is claimed.

## 5. Required gates before any future solver use

The algebraic identities and subset logic above are analytic work,
not a solver implementation. A production restriction still needs:
the full topological theorem's Lean binding, the exact physical
monodromy formula for the selected encoding, positive-denominator
clearing, phase/conjugacy indexing, and an independently audited
new source/input snapshot. A fixed-point index argument never turns
an unchecked solver UNSAT into a certified theorem.

The live uninterrupted campaign and the live anti-eight query remain
byte unchanged. No existence of a cycle, strict saddle, global
convergence, or forward-simulation completeness is inferred here.
