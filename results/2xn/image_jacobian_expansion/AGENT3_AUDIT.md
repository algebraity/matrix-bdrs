# Agent3 full analytic/source audit

2026-11-16 UTC. Full three-section proof and complete checker review
PASS on proof `bfc2b7b3b69d18a5c8a98e9f1a1e63509cf48ff917aadd55411188289a55c932`.
See the [proof](../../../proofs/2xn/image_jacobian_expansion/PROOF.md).

The fixture uses the unchanged five-column physical data and computes
current x from the positive older/previous pair, rather than choosing
an unrelated incoming pair. All four states are inside the physical
image interval. Its inverse predecessor and one literal original
matrix/auxiliary update are checked exactly with equal marginal
totals. Thus this is a genuine first-history-image derivative.

The current-first logarithmic Jacobian has first row x*(Nx/N-Dx/D),
y*(Ny/N-Dy/D), with all four rational derivatives correctly stated.
The exact a>37/20 and 7/10<b<3/4 imply characteristic polynomial
negative at 1 and 5/4, positive at zero and at positive infinity.
Hence there is a real expanding eigenvalue greater than 5/4 even
though determinant b is strictly between zero and one. No full
original-state Jacobian or invariant state is substituted for this
two-dimensional transient derivative.

The own exact replay passed at 16:46:30.979992–16:46:30.982114 UTC.
See [AGENT3_EXACT_REPLAY.json](AGENT3_EXACT_REPLAY.json). All three
frozen files match the [source receipt](AGENT3_SOURCE_CHECK.json).
This rejects image-wide pointwise Jury stability as a shortcut; it
establishes no orbit, asymptotic expansion, periodic failure or
global convergence result. Specialized formal binding is separate.
