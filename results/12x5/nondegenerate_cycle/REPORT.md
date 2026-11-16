# Same-root hyperbolic graph for the compact five-column cycle

Root, **2026-11-16 09:05 UTC**. A directed250-digit certificate proves
six stable and two unstable directions at the compact12×5 six-cycle.
Its stable space projects onto all four current coordinates. The
nonlinear [actual-input openness application](../open_matrix_failure/REPORT.md)
is analytic; no full nonlinear Lean theorem is claimed.

The [refined state packet](state_refinement_certificate.json), SHA256
`3a5e4800b3b67637078d298909359bb53fbbf33cf002c408e7b9aebfcc65076c`,
keeps every fixed K/r/c entry, all eight centers and the rational
preconditioner identical to compacta982. It replaces the radius10^−20
by10^−100. Directed root verification and nested-cube uniqueness
identify the same exact state. The compact shooting formulation is
associated through the explicit root-identity proof; the original
uniform5b62680 and weightedb92fa32d models stay separate.

The [graph packet](stable_graph_certificate.json), SHA256
`f965b9af345d02031ca0e0cc3bcb831c9a339a10646d1baa6e63761132c780c7`,
uses twelve Riccati unknowns in a2-by-6 graph H, radius10^−70, with
free coordinates(0,1,2,3,5,7) and dependent coordinates(4,6). Current
coordinates come first. An exactly nonsingular rational preconditioner,
strict contraction below1/2 and strict self-map inclusion prove the
invariant graph uniformly over the actual monodromy enclosure.

For G=A11+A12H and U=A22−H A12, the directed bounds are
||G^8||∞<1/2 and ||U^−8||∞<1/2. The U inverse is enclosed through an
independently checked rational approximate-inverse residual and a
Neumann bound. These inequalities prove the6+2 hyperbolic splitting;
approximate eigenvalues are not proof premises. Because the free set
includes all four current coordinates, its stable projection is onto.

The [canonical checker](../../../code/12x5/nondegenerate_cycle/check.py)
ran **08:54:47.304359–08:54:47.824029 UTC**, mpmath1.4.1,250 directed
decimal digits. It replays the positive state certificate first.
Agent2's [independent graph replay](AGENT2_GRAPH_REPLAY.json) and
[same-root check](AGENT2_SAME_ROOT_CHECK.json) pass. Agent4 also supplies
a genuinely different
[raw-derivative monodromy implementation](../../../code/12x5/nondegenerate_cycle/independent_raw_replay.py),
importing no graph/posterior code:
[its replay](AGENT4_INDEPENDENT_RAW_GRAPH_REPLAY.json) passed
**09:03:44.212229–09:03:44.659348 UTC**. It reconstructs the log
monodromy from the raw positive-state derivatives and checks the
Riccati and both eighth-power inequalities again.

There are12 graph unknowns and no SMT queries/assertions. The full
[analytic application](../../../proofs/12x5/open_matrix_failure/PROOF.md)
explains the invariant complement, adapted norms, original-slice
transversality and valid bad starts. No stability result from a
different root is used.

```sh
python code/12x5/nondegenerate_cycle/check.py
```
