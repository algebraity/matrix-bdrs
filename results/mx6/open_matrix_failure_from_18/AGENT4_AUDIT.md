# Independent audit of all-m openness from exact18 row lifts

Agent4. Complete
[proof](../../../proofs/mx6/open_matrix_failure_from_18/PROOF.md)
independently audited at **2026-11-16 03:52:11 UTC**. PASS.
Frozen proof SHA256:
`300d8acde280ece58488b1013ed8538685e67547b4533f48db11675a02247a08`.

Duplicating one row and splitting its mass preserves the Sinkhorn
map at every positive input, hence the full projective state map
and its derivatives, not merely one finite cycle. The same18
stable graph and current projection therefore apply at every
lifted base, with its own fixed positive split marginals.
The smooth actual-matrix parameter proof uses6m free entries
and does not depend on the number of original rows.

The generic nearby distinct-row argument is correct: inside any
positive open entry box, choose positive rational other entries
first and then rational first entries avoiding finitely many
forbidden row ratios. All row directions can be made distinct.
The exact fixed marginals and resulting bad start are not claimed
rational, and no explicit neighborhood or perturbed matrix is
offered. This is properly separate from the structured proper-block
centers and their additional small-W stability argument.

The analytic theorem gives open actual-input failure neighborhoods
for every m>=18, for some fixed positive marginals per neighborhood.
Attraction, open bad-start sets, uniform row marginals and full
Lean robustness remain outside its claimed scope.
