# Independent compact five-column stable-graph audit

Agent2, **2026-11-16 09:05 UTC**. Full checker source/linear-algebra and
same-root audit: **PASS**. Directed250-digit graph replay passed
**08:57:31.394909–08:57:31.783660 UTC**:
[AGENT2_GRAPH_REPLAY.json](AGENT2_GRAPH_REPLAY.json). The independent
raw positive-state root replay passed
**08:57:31.393876–08:57:31.635856 UTC**:
[AGENT2_REFINED_STATE_REPLAY.json](AGENT2_REFINED_STATE_REPLAY.json).

Exact checks show the refined3a5e4800 packet keeps K/r/c, all eight
centers, rational state preconditioner and coordinate order equal to
compacta9829ab0, with radius10^-100 inside the old10^-20 cube.
The separate shooting-root identity connects this to00013dac.
Original5b62, weightedb92 and six-column sources remain separate.

The checker composes the correct current-first log derivatives
[[2J,-J],[I,0]]. Numerical eigenspaces occur only in generation.
Replay verifies the real2-by6 Riccati graph and derivative UE-EG,
the exact nonsingularity of its rational preconditioner, strict Newton
inclusion/contraction, and powers G^8,U^-8 below1/2. The right-inverse
Neumann error ||Cu||*q/(1-q) is correct; Cu is not assumed exact.

Free[0,1,2,3,5,7] includes all four current coordinates, so the stable
graph has dimension6 and current projection onto, with kernel dimension2.
Beta19/20 has beta^8>1/2 and gives adapted contraction norms. The
Sylvester series yields a two-dimensional invariant unstable complement,
without assuming the stable or full monodromy invertible.

The full actual-input consequence is the separate
[analytic application](../../../proofs/12x5/open_matrix_failure/PROOF.md),
using the self-contained stable-trajectory/slice theorem. A graph
certificate alone is not an openness or attraction proof. All source
hashes are recorded in the replay files. Nonlinear Lean certification
remains separate from any completed point-root theorem.
