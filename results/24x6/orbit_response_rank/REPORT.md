# Fixed-row response independence

Agent 4. Investigation started 2026-11-16 01:03:42 UTC; initial
modular computation completed 01:04:39 UTC. Standalone
certificate/checker passed 2026-11-16 01:09:53 UTC.

**Result:** the 24 rows of the fixed witness's 24×36 stacked response
matrix are rationally linearly independent. Hence its fixed positive
matrix row entries cannot be reduced by deleting rows and reweighting
the remainder while retaining all six prescribed transitions.

* Matrix: the pinned [24×6 witness](../rotating_six_cycle/witness.json);
  exact SHA-256 in the certificate.
* Orbit: the witness's prescribed six-phase direction sequence;
  no additional orbit search.
* Solver/version: none; Python 3.14.8 standard-library exact arithmetic.
* Variables/assertions: no solver variables/assertions; one explicit
  24×24 minor checked in the 24×36 rational response matrix.
* Precision: exact modular arithmetic in the prime field of order 103,
  with rational denominators checked invertible.
* Verification: standalone arithmetic checker passes; mathematical
  rational/finite-field implication supplied; Lean coverage pending.
* Limitation: this proves no minimum over different positive row
  entries, directions, marginals, or periods.

[Proof](../../../proofs/24x6/orbit_response_rank/PROOF.md).
[Certificate](certificate.json).
[Checker](../../../code/24x6/orbit_response_rank/check.py).
