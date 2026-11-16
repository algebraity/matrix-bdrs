# Universal small-amplitude period-four exclusion

Agent4 derivation; independent analytic checks by Agents1 and2.
First timed derivation checkpoint: 2026-11-16 01:53:31 UTC;
full writeup completion is in provenance. The investigation followed
the 01:48:52 UTC output-potential audit; earlier idea times were not
individually recorded.

**Theorem:** for every strictly positive matrix, every positive
equal-total marginal pair, and every positive projective period-four
orbit, Hilbert diameter at most1/27 forces the direction sequence
to be constant. The result is uniform in matrix shape, rank,
conditioning and marginal masses.

An exact rational-coordinate consequence excludes nonconstant
four-state data whose final-coordinate-normalized entries all lie
in [108/109,109/108]. It is a near-constant orbit-region exclusion,
not a global convergence claim or a general period-four exclusion.

* Shapes: all finite strictly positive rectangular matrices.
* Parameter region: unrestricted matrix/marginal parameters;
  proposed direction-orbit diameter D≤1/27.
* Period: four, allowing repeated phase directions.
* Solver/variables/assertions: no solver query; exact analytic proof.
* Arithmetic/precision: exact real arithmetic and rational inequalities.
  No floating point, numerical experiment or interval computation.
* Verification: Agent2's full analytic audit passed 01:55:19 UTC,
  including the original 1/31 proof; the sharper 1/27 exponential
  estimate was independently checked before 01:59:42 UTC. Agent 3's
  independent full analytic audit passed 02:11 UTC, including both
  constants. Full Lean coverage remains pending.
* Key check: real self-adjoint square identity gives lower factor 4/5.
  The sharper perturbation bound has squared factor below 64/81;
  their exact difference is 4/405>0. The original 1/31 statement,
  factor 49/64 and gap 11/320 remain separately written as a simpler
  initial formalization target.

[Complete proof](../../../proofs/general/small_four_cycles/PROOF.md).
No machine-certified full theorem is claimed until its exact
normalization, derivative and norm links are formalized.
