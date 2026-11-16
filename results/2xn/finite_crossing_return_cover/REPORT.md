# A finite return-cover convergence certificate

Agent4, 2026-11-16 18:00 UTC. Complete before-use analytic proof,
independent reviews requested. No interval cover, numerical experiment,
solver, new process or Lean client has been produced here.

The [five-section proof](../../../proofs/2xn/finite_crossing_return_cover/PROOF.md),
SHA2567dcad967df0cca65dd484505f82775a19f8951618a16d06926bbe7ed6484154a,
uses the exact fixed-model absorbing square and a certified local
convergence square. The latter need not be forward invariant: once
an orbit reaches it, its local convergence guarantee is invoked.

The closed crossing section includes both opposite-sign and axis
states outside the local square, and excludes the fixed point by a
strictly positive distance. The proven finite excursion bound gives
a safe earliest next crossing/basin event horizon R=2B+2. A finite
cover of that section and a verified outer graph covering ALL avoiding
first-return branches are additional explicit certificate obligations.
If the graph is acyclic, finite rank descent forces every scalar pair
into the local basin within2+(M+1)R steps, where M is the number of cells.
The exact original two-row reduction then supplies matrix convergence.

No reduction of this section to one real coordinate is assumed. The
argument handles finite periodic and aperiodic/Cantor itineraries
uniformly through graph descent, without inferring separation from
temporal winding. Conversely cycles in an outer graph can be spurious
and certify neither a real cycle nor divergence. Unknown signs or
return times must retain all branches or trigger subdivision.

This is a sufficient fixed-model certificate theorem. Neither the
existence/practical discovery of an acyclic cover for every positive
model nor a periodic-obstruction theorem follows from the current
topological hypotheses alone. Universal positive2xn convergence
remains open. No production query or running source is changed.
