# Agent4 uniform-row continuation source audit

Recorded2026-11-16 10:16 UTC. **PASS** after reading the complete
[uniform_row_mass_continuation.py](../../../code/general/uniform_row_mass_continuation.py)
source8f869eb8 and rechecking its binding to the unchanged generic
modelc9d18f7f and fixed correctorc315427f. All source hashes are in
[AGENT4_SOURCE_SNAPSHOT.json](AGENT4_SOURCE_SNAPSHOT.json).
The work is numerical guidance only, period6, with no new endpoint,
solver certificate or convergence/absence conclusion.

An actual m×n uniform-column source is embedded into m×(n+1) by
splitting its anchor kernel column and marginal in halves. Both
new direction coordinates equal the old anchored coordinate. The
generic physical model is evaluated at its exact duplicate-pair
parameter1. Its supplied column marginal equals that endpoint target,
so compression always restores the original uniform c=1/n.

At continuation parameter t, the row log ratios are fixed to
(1−t)theta0. Softmax therefore gives the source r at0 and exactly
uniform probabilities at1, without a free common-scale direction.
They are not Newton unknowns: the wrapper inserts this block and
projects the full Jacobian to only state and kernel columns. The
projection indices skip exactly m−1 mass controls. Parameter t is
held fixed during each corrector call, so no omitted mass-path
derivative is required in this Jacobian.

There are2n computational pair-state coordinates and m(n−1) kernel
controls, with2n equations. Reference column0 removes each row scale.
The free duplicated column contributes its derivative to both halves,
which supplies every original m×n positive row-ratio direction.
For the two advertised sources these dimensions give684+580=1264
Jacobian entries, agreeing with the parent's independent raw audit.
No derivative computation or new worker was launched by this review.

The two additional state coordinates have no genuine periodic degree
of freedom: equal physical columns with equal marginal weights make
the next duplicate log ratio zero, and the previous duplicate coordinate
is then shifted out. They are nilpotent directions. At an exact return
the directions agree on both copies. Finite guidance guards do not
substitute for the final actual-width phase/root certification.

At t=1 the endpoint sums the equal physical columns, normalizes the
positive rational row data, and changes the state gauge by subtracting
the merged-column current/previous logs. It freezes exact rational
r=1/m and c=1/n and runs a fixed-data corrector at the actual width.
Only a successful corrected endpoint is emitted as an approximate
candidate. Independent state/phase/original-start verification is still
required. No small uniform-row counterexample is claimed.

The import-time adapter and model hashes are logged. A provenance
suggestion was sent before launch to include the fixed evaluator's
import-time hash as well; any resulting metadata-only source version
should retain the8f869eb8 audit lineage. Positivity and source shape
checks, output preservation and exact endpoint marginal formulas pass.

The parent added that single metadata field before launch, producing
runtime c50466bf. An independent full-module AST comparison confirms
that removing only `base_evaluator_sha256` makes the entire syntax
tree equal to the archived8f869eb8 version; expand/evaluate/correct
are individually unchanged. Exact old/new hash and AST checks passed
10:16:43.901567 UTC in
[AGENT4_METADATA_DELTA_CHECK.json](AGENT4_METADATA_DELTA_CHECK.json).
The numerical paths still require independent final certificates.
