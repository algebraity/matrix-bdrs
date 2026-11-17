# Independent exact witness checker implementation

Agent2. Source written after the complete before-use proof and all
three peer analytic gates closed. The frozen five-file mathematical
packet 38e7bbe1 remains unchanged.

[check_witness.py](../../../code/3x3/biased_tropical_six_witness/check_witness.py)
SHA256 df4d1395234f962cefe38fc4777dad884d29284e89bc7c51e718d53c287e35dc
exports pure verify(payload)->report and a CLI with --witness/--output.
The mathematical core keys are schema_version,a,rho,gamma,q,m,d,H,O.
The producer's scope, query_sha256 and solver_version strings are the
only permitted optional metadata. They are type-checked and preserved
as declared provenance; external source pins authenticate them, and
they do not influence mathematical replay. Unknown fields fail closed.
All real entries must be string rationals; selectors must be actual
Booleans. The schema version is integer one. Invalid inputs return
status FAIL with a reason; unexpected implementation errors are not
suppressed. CLI JSON parsing rejects floats, nonfinite constants and
duplicate keys.

The checker independently recomputes every physical inner maximum and
outer minimum, all unit gaps, selector agreement, the supplied m,d,
twelve recurrence coordinates, fifteen direction separations, five
determinant comparisons and two actual flat stages. It derives integer
B/J matrices, the ordered J5...J0 return and its fourth power, and checks
the proved strict delta-edge ordering. The optional finite-scale report
chooses a common denominator and integer B from the reviewed power
thresholds. It emits only powers-of-two exponents for the kernel,
normalized target-weight recipes and original center matrix/auxiliary
start. It never expands the huge physical entries.

Implementation status: source read by its author; not executed, not
imported for a mock witness, and no fake passing cycle supplied. Root
owns the independent full source review and any run on an actual SAT
model. No solver, search, orbit, floating arithmetic, exponential,
interval evaluation or Lean certificate is part of this checker.
