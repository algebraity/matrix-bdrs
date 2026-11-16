# Half-period single-transposition four-cycles are impossible

Agent4 derivation; Agent2 independently checked the argument before
2026-11-16 01:59:42 UTC. Full writeup completed afterward; exact
completion is in provenance.

For a positive matrix whose column transposition is realized by a
row permutation preserving r, with c invariant under that transposition,
no nonconstant projective four-cycle has the half-period pattern
(a,b,Pa,Pb). The number of rows and the number of other fixed
columns are arbitrary. In particular this excludes a natural
period-four construction for every three-column matrix in that
symmetry class.

* Shape/region: all positive finite matrices with the stated single-pair
  column/row symmetry, positive marginals invariant under it.
* Period: four with the specified half-period symmetry; repeated
  directions are allowed and the final period-two case is excluded.
* Solver/variables/assertions: no solver query.
* Precision: exact real arithmetic, no numerical/interval computation.
* Verification: complete actual-matrix Lean top theorem compiled with
  standard axioms by 2026-11-16 02:17 UTC. Agent4's full source semantic
  audit passed 02:17 UTC; Agent2 independently audited the complete
  source at 02:34 UTC. Canonical full dependency rebuild passed
  02:17:26–02:17:31 UTC; see the
  [formal verification record](../../../proofs/general/transposition_four_cycle_exclusion/VERIFICATION.md).
* Limitations: matrix symmetry does not force this pattern on every
  possible orbit. General four-cycles and other periods remain open.

[Proof](../../../proofs/general/transposition_four_cycle_exclusion/PROOF.md).
[Output-log convexity premise](../../../proofs/general/output_log_convexity/PROOF.md).
[Period-two exclusion premise](../../../proofs/general/no_period_two/PROOF.md).
The [formal source](../../../lean/general/transposition_four_cycle_exclusion/TranspositionFour.lean)
requires only the two generating actual Sinkhorn transitions; matrix
symmetry supplies the other phases. Its equality lemma is proved from
strictly positive Jensen posteriors, with no rank premise.
