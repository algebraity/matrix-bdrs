# Agent4 complete pre-solve campaign audit

**PASS**, 2026-11-16 UTC. I read the entire frozen query builder,
worker and launcher before enabling any solve. The independent finite
[receipt](AGENT4_PRELAUNCH_CHECK.json) passed from
**13:31:10.463252 to 13:31:11.809248 UTC** and contains the exact
`source_hashes` keys used by all twenty waiting workers.

| Source | SHA256 |
| --- | --- |
| query.py | 6d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019 |
| worker.py | 78b0f17a9f5dccae35d6d551d37b9e82ffbd5fcd263877329d0e53896fa709f0 |
| launch.py | c174cae7dcac6b8f62e03fc84e2387d77135b4786dea5dc996182d144c0acc78 |

The standalone [audit script](../../../code/3x3/periodic_smt_campaign/independent_audit.py)
imports the frozen builder to inspect its actual assertions but never
calls a solver check method. It built all twenty configurations with
the installed Z3 5.4.1.0, checked all twenty waiting status hashes, and
evaluated twelve exact fixed-ray fixtures by complete rational
substitution and simplification. The non-rank-one general fixture has
NONUNIT phase zero in canonical gauge; no hidden unit phase-zero
restriction is present. Across cubic, factored and cleared forms the
constant fixtures satisfy every base equation; requiring nonconstancy
rejects precisely that additional clause. The separate family fixtures
also verify its physical-kernel and marginal association. The script
does not infer a universal identity merely from those finite tests.

## Query semantics

Every free physical kernel, marginal, phase and reciprocal variable is
strictly positive. Free marginals sum to one; fixed uniform marginals
are exactly1/3. General kernels have canonical first row and column
equal to one, with phase zero free except for its anchor. This is the
complete diagonal gauge in the separately reviewed
[polynomial-cut proof](../../../proofs/3x3/polynomial_periodic_cuts/PROOF.md).
Optional bounds apply only to their explicitly configured region. A
bounded canonical box is not falsely identified with every raw box.

The cubic and factored forms enforce z_j*qprev_j=qcur_j^2 and the
positive row reciprocal equation. Their only distinction is whether
the actual positive column denominator has its own equality variable.
The cleared form multiplies the input by the positive product of the
previous coordinates, then uses the positive product of row
denominators to eliminate reciprocals. Its normalized output equations
are therefore exactly the same. Each phase wraps modulo the chosen
period. Nonconstancy is the disjunction that some current phase differs
from phase zero; no pairwise-current-separation premise is imposed.

For general kernels the six ratio spreads have all six oriented cross
comparisons and a genuine attaining equality. Symmetry and the unit
diagonal are correct. The attained g-squared maximum is the exact
global spread. The family uses its exact arrays directly: its global
spread is L^2, so g=L for L>=4. Positive overlap variables have the
correct row and squared-column denominators. All FOUR hybrid
complements are non-strict, preserving the unexcluded equality case.
The separately proved convergent real-family region is negated in
canonical variables; the physical-family workers search its explicit
threshold complement.

The column-direction clauses are valid at every nonconstant period by
the completed two-column-class convergence theorem and original
realization. Row-direction clauses occur only for periods four and
five, as required by the proved row grouping/no-four/no-five results.
Ordinary rank-two kernels with three column directions remain allowed;
there is no general nonzero determinant assertion. One explicitly
labeled worker restricts to determinant zero using the exact canonical
determinant polynomial. It is a search subclass, not a universal
necessary cut.

I also read the full [optional pair-product proof](../../../proofs/3x3/polynomial_periodic_cuts/PAIR_PRODUCT.md).
The finite weighted-square identity has the stated direction and is
non-strict. Cubic/factored D is the actual gradient; cleared D is a
positive phase-dependent scalar times it. Both the independently
scaled gradient and input gauges cancel from the pair product. Thus
the optional H assertions are valid in all three encodings, including
singular matrices and boundary equality.

The initial allocation is four period-four, four period-five, ten
period-six, one period-eight and one period-twelve process. Subsequent
attempts rotate the documented period palette and widen configured
finite bounds. A nonconstant solution at period eight, ten or twelve
can have a smaller least period; no general least-period claim is made
by the raw configuration. The existing no-two/no-three results supply
the divisor reasoning for periods four, five and six.

## Process, gate and reporting semantics

The launcher starts exactly twenty direct Popen children and signals
only children it owns on cleanup. It records actual process liveness
from Popen.poll. Worker and library thread settings are one; no hidden
worker or compiler was started by this audit. The user explicitly
authorized these twenty additional root-owned SMT host processes.

Each worker waits before construction/solve for a PASS gate matching
its captured immutable source hashes. Our receipt checked every
waiting worker against the frozen files, and checked the files again
after finite fixtures. The implementation uses a four-hour monotonic
budget from process startup, fifteen-minute solver slices, explicit
memory limits and per-attempt exact configurations. Timeout/unknown
answers remain unknown; other reasons and attempts are recorded.

SAT output is labeled `SAT_CANDIDATE_UNVERIFIED`, even after exact
solver-model evaluation of all assertions. Exact algebraic sexprs and
260-digit decimal renderings are retained for independent fixed-data
root/original-start verification. Decimals are not silently treated as
exact rational roots. UNSAT is explicitly `UNSAT_UNVERIFIED`; no solver
proof is stored or falsely called checked. Source/configuration/query
digests make each attempted finite query reproducible, while later
attempts cannot turn earlier unknowns into exclusions.

This gate approves the reviewed implementation and analytic necessity
of its constraints for exploratory search. Existing formal component
theorems do not silently certify a new combined literal query client.
No full formal query binding, checked UNSAT certificate, global3x3
convergence or new nonconvergent matrix is asserted by this audit.
