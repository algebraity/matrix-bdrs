# Independent compact literal and rounding-interface audit

Agent2, **2026-11-16 09:05 UTC**. Full semantic/source audit: **PASS**
for CompactFiveData, CompactFiveIntegerChecks, CompactFiveProbabilities
and CompactFiveRounding as currently written.

The [independent literal parser](../../../code/12x5/compact_state_six_cycle/audit_lean_literals.py)
matched ALL23 numeric definitions and3503 integer literals against
fe1e9013 and64625b66. Replay **09:03:26.412508–09:03:26.454856 UTC**:
[AGENT2_LEAN_LITERAL_CHECK.json](AGENT2_LEAN_LITERAL_CHECK.json).
Data snapshot SHA256:
`7bbbc73b16eaab756810770984050a0a7f269b4c721c66de9747cc10cd52fc04`.
No emitter import replaces the complete entrywise match.

The physical K/r/center/input denominators, cyclic phase indices,
actual K*z/rowDen posterior and prefactor z_j/(z_last*next_center_j)
are correct. Uniform c is exactly1/5. The model takes wa=last column,
wb=j and next at phase+1, so its residual is the actual normalized
one-step equation. Positive probabilities and calibration bounds are
proved using exact integer identities and kernel reduction.

The P512/H interface keeps all denominator positivity requirements.
Every p512>=1, so the formal unclipped k−1 lower bound agrees with
the generic clipped bound in this concrete packet. No native-decide,
numerical inverse or arbitrary interval oracle is a model premise.

The complete [rounding proof](../../../proofs/general/periodic_state_multiple_shooting/POSTERIOR_ROUNDING_BOUND.md)
and exporter were read in full. A different-method Fraction-interval
reconstruction passed **08:54:05.815528–08:54:05.869207 UTC**, verifying
360P512 bounds,360P64/360W64 enclosures and24 calibration intervals:
[AGENT2_ROUNDING512_REPLAY.json](AGENT2_ROUNDING512_REPLAY.json).

This verifies literal data and the intermediate model/rounding layer.
The final concrete root and original-matrix wrappers subsequently
compiled **09:14:32.938607 UTC**; [the final audit](AGENT2_LEAN_AUDIT.md)
matched all38 frozen files. Independent coordinator compilation remains
a separate replay. No root or stability transfer from original5b62/
weightedb92 data is inferred.
