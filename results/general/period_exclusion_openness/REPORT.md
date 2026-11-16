# Fixed-period direction-orbit absence is an open parameter condition

Status: **complete independently audited analytic proof**;
Agent2 audit passed **04:02 UTC**. Full Lean coverage remains
pending. It uses the previously audited uniform
small-periodic-orbit amplitude gap, not a numerical experiment.

For any fixed positive m-by-n shape and fixed p≥4, existence
of a nonconstant projective p-periodic direction orbit is relatively
closed in positive probability parameters(K,r,c). Least period
may divide p. Hence absence is relatively open. For p=4,5,6,
the existing universal no2/no3 results also make this an
exact-least-period statement.

* Recorded: **2026-11-16 03:56 UTC**; analytic derivation,
  no solver or numerical search.
* Shape: every fixed finite positive m,n. Period: every fixed p≥4.
* Region: all strictly positive entries and positive probability
  marginals, in their relative Euclidean topology.
* Solver variables/assertions: none. Exact compactness and
  symbolic inequalities; numerical/interval precision not used.
* Mechanism: every phase is a Sinkhorn image with uniform local
  positive ratio bounds, giving a compact normalized phase set.
  The gap D>64/(27p^3) prevents collapse to a constant orbit.
* [Full proof](../../../proofs/general/period_exclusion_openness/PROOF.md).

Closed phase patterns such as pure rotations may also be imposed.
The [four-column application](../../4columns/dihedral_rotating_exclusion/ROBUSTNESS.md)
gives reflection-breaking neighborhoods with no rotating four-cycle.
No explicit radius, original-initial-slice reachability, closed
bad-start set, all-period result or global convergence follows.
