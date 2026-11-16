# Independent audit of both actual18-matrix openness applications

Agent4. The complete
[proof](../../../proofs/18x6/open_matrix_failure/PROOF.md)
was independently read at **2026-11-16 03:52:11 UTC**. PASS.
Frozen proof SHA256:
`5db34468398d72da269260e68fb51c2a5b74b2f6057d409a47690f382a505f2b`.

The [independent stability audit](../nondegenerate_cycle/AGENT4_AUDIT.md)
already pins both separate models, same-physical-root refinement,
all four250digit replays and their source/certificate hashes.
The analytic application correctly keeps these two base matrices
and their fixed marginals separate.

The normalized state uses(current,previous), phase product A5...A0,
and the actual input M=Kdiag(d) is related by translation of both
log coordinates. Thus the graph's identity current projection
applies to the actual current=0 initialization slice.

The Riccati graph gives contracting G and inverse-power bound
on U. The beta=.99 norm over j<13 contracts U^-1 because
beta^13>.5. The Z-series converges and solves ZU=GZ+A12,
giving the stated invariant direct sum. This proves I−A
invertible; full A invertibility is not required or claimed.

The existing self-contained weighted-sequence stable-chart proof
therefore applies with fixed source r,c and all108 actual input
entries varied. It supplies an original positive auxiliary start
without rescaling the selected actual matrix afterward. Six
distinct matrix phase limits persist under shrinking the full
open neighborhood. This is actual-matrix nonconvergence for some
start at every nearby input, with saddle stability; attraction
and open bad-start sets are correctly not asserted.

The result remains an analytic/interval application. Full Lean
root/stability/nonlinear persistence coverage must be stated
separately from conditional orbit and scalar primitives.
