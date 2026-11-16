# Agent4 full same-input row-deletion response audit

Recorded **2026-11-16T11:37:24.139102+00:00**. All three sections
of [ROW_DELETION_RESPONSE.md](../../../proofs/general/phase_advance_structure/ROW_DELETION_RESPONSE.md),
SHA`f8baa92c0e5d59fd2775adbed5484c30783f781e0f2075c0da8c3e8b9d8f21ba`, and the complete
standalone checker3d0835ec: **PASS**. Main mechanism source/proof/data
remain unchanged.

For totalR, the positive denominator1-theta*r_i/R correctly renormalizes
the attenuated row and every other marginal. At theta1 the old row is
discarded and remaining masses/rows stay positive; no zero row marginal
is claimed for a positive-input counterexample. Exact cancellation gives
Dtheta/D=(1-theta*w)/(1-theta*alpha) and the stated Sinkhorn response.
Taking the range of log removes the common numerator and gives the
EXACT Hilbert distance, not a derivative approximation.

Bounds using maxw<=beta or maxw>1-epsilon/minw<=epsilon have the
correct direction and remain strict where claimed. The compact7 three
rare rows have another near-total posterior competitor at the displayed
comparison column; positivity and column sum1 give minw<=1/1024.
Hence full deletion at the SAME phase input changes direction by more
than log1023 throughout the certified cube. Compact12x5 row1 has all
w<=31/512, giving at most log512/481 for every attenuation and phase,
strictly below log16/15 by the exact integer comparison.

The fixed-total guidance reparameter theta=t/[1-(1-t)alpha] is correct
and lies in[0,1]. It reproduces the prescribed removed probability and
old conditional retained proportions. The code's additional live kernel
and conditional-mass changes are expressly outside that unchanged-input
response identity. No conclusion is drawn about a new trajectory, root,
endpoint success/failure, required row count or kernel compensation.
Positive column recentering preserves the stated probabilities and
Hilbert response.

Own exact raw binding replay passed **11:36:55.155606–11:36:55.371300 UTC**,
144 rational response specializations and every full-cube posterior
envelope, no logarithm evaluated. See
[AGENT4_ROW_DELETION_CHECK.json](AGENT4_ROW_DELETION_CHECK.json).
The continuous-theta formula is proved algebraically in Section1;
finite specializations are a physical-data binding check, not a proof
by sampling. All source packet hashes and local proof links resolve.
No new solver query, search worker or compiler was used; exact
Fractions/positive integer comparisons, period6 applications, and the
generic proof itself requires no period. Specialized Lean is separate.
