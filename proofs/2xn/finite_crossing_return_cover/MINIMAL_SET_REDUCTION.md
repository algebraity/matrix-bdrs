# The remaining minimal-set alternative

Agent4, 2026-11-16 UTC. This is a complete compactness reduction for
the actual two-row map, following the [area obstruction](../planar_invariant_set_obstruction/PROOF.md)
and [finite return-cover criterion](PROOF.md). It imports no planar
classification theorem and supplies no new solver assertion.

## 1. The precise setting

Assume the column ratios are not all equal. Let G be the actual
logarithmic pair map, D its compact forward-invariant absorbing
rectangle, and z the unique locally attracting fixed point. The
already proved physical facts are that G is a continuous injection,
every orbit eventually enters D, and entry into a suitable local
neighborhood of z implies convergence to z. Constant column-ratio
data have a constant scalar output and are treated separately.

For an absorbed orbit, its omega set Omega is nonempty and compact.
The equality G(Omega)=Omega follows by taking convergent predecessor
subsequences in D. If the orbit does not converge to z, then z is
not in Omega: a subsequence approaching z would enter its local
attracting neighborhood. Restricting G to Omega therefore gives a
homeomorphism of a compact space with no fixed point. Surjectivity
here is only on Omega; no plane-surjectivity assumption is used.

## 2. A minimal invariant subset always exists

Consider the nonempty compact subsets K of Omega with G(K)=K.
This family is nonempty because it contains Omega. A decreasing
chain has a nonempty compact intersection K by the finite
intersection property. This intersection is invariant. For the
nontrivial reverse inclusion, G restricted to Omega is a bijection;
the unique predecessor in Omega of a point belonging to every K
belongs to every member of the chain as well. Hence G(K)=K.

The usual minimal-element form of Zorn's lemma now gives a nonempty
compact invariant M contained in Omega with no proper nonempty
compact invariant subset. In particular M does not contain z.
This is an existence argument, not a finite algorithm or a
description of M's topology.

For every x in M, its omega set under G is a nonempty compact
invariant subset of M, so it equals M. Thus every forward orbit
in M is dense in M. This argument avoids assuming in advance that
a forward orbit closure is invariant in both directions.

## 3. What finite and infinite minimal sets imply

If M is finite, G acts on it as a permutation. Each permutation
cycle is a nonempty compact invariant subset. Minimality therefore
makes M one cycle. Because M excludes the unique fixed point, its
least period is at least two. This is an actual periodic orbit of
the SAME physical map, without any claim about a prescribed search
period, strict phase ordering, or interpolation witness family.

If M is infinite, it has no isolated point. Indeed, suppose x were
isolated in M, so {x} were relatively open. The dense-forward-orbit
conclusion says the sets G^{-n}({x}), n>=0, cover M. They are open
in M. Compactness supplies a finite subcover. Since G is injective,
each of these sets is a singleton, forcing M to be finite.

Consequently the currently unexcluded alternative is an infinite
compact minimal set with no isolated points. It has not been shown
to be connected, locally connected, a Jordan curve, or a Cantor
set. The area and separation results impose additional restrictions
but do not by themselves identify one of those types. No such set
is asserted to occur for the actual map.

## 4. Bounded return gaps also hold in an aperiodic minimal system

Let O be any nonempty relatively open subset of M. Density of all
forward orbits implies that the open sets G^{-n}(O), n>=0, cover M.
Choose a finite subcover, and let N be its largest exponent. For
every x in M and every j>=0, some n in {0,...,N} satisfies

    G^{j+n}(x) in O.

Applying this at j+1 gives a strictly future visit within N+1 steps.
This is uniform bounded recurrence to O. Its proof nowhere assumes
that M is finite or periodic.

This observation explains a logical limit of bounded crossing
gaps. Such gaps can be useful to bound the lengths of return
branches, but bounded recurrence alone is not a criterion that a
minimal set is finite. In particular a finite alphabet of visited
cells does not supply a periodic-point theorem: a recurrent symbolic
itinerary need not determine a repeating real state.

## 5. What would close the global proof

For this actual map, global convergence is equivalent to the
absence of a compact minimal invariant set disjoint from z.
The forward implication is immediate. Conversely, a nonconvergent
orbit would supply exactly such an M by Sections1-2.

A theorem excluding all finite nonconstant periodic words would
remove the finite alternative in Section3. It would still require
a proof excluding every infinite minimal M, or a new actual-map
classification theorem reducing those M to previously excluded
objects. Neither a temporal winding picture nor an unspecified
annulus/continuum theorem supplies that step.

The finite return-cover criterion offers a different sufficient
route. Its universal branch inclusions and finite strict rank
eliminate every avoiding itinerary, including an infinite minimal
one, without classifying its topology. No actual universal cover,
topological classification, or positive2xn global convergence
theorem is established here. The compactness/Zorn clients above
also remain analytic until separately formalized.
