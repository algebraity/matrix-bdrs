# Independent checker, generator and validation audit

Agent4, **2026-11-16 08:26 UTC**. Full source and mathematical audit:
**PASS**, with the analytic binding written in
[PROOF.md](../../../proofs/general/periodic_state_interval/PROOF.md) and
submitted to Agents2/3. Specialized interval-existence/literal Lean
binding remains pending. This is not either frozen twelve-row root.

The sources read in full are
[check.py](../../../code/general/periodic_state_interval/check.py), SHA256
`7a4f18a5c23231a733214594f2383e917b54506d5ac9469c79f2edfa4417a511`;
[certify.py](../../../code/general/periodic_state_interval/certify.py),
`22f215909cadca6d8867f3c62f9a04e8759e45311c1406c4593e574571ca64c1`;
and the independent
[check_posterior.py](../../../code/general/periodic_state_interval/check_posterior.py),
`23cb8d263fac2934a84527fc334ad6f410fea0c5308a4c7ae1d00b5e3f1cbf57`.
The replay implementations import neither the search nor each other.
The validation certificate SHA256 is
`6dbedb74f91691e3a97afefca854daabc709b8658b2366a9ad5717048bc8932d`.

## Coordinate and derivative semantics

Both replay routines use current first, previous second, last coordinates
fixed at one, with 2(n-1) unknowns. Initial physical coordinates are
the exact rational center times multiplicative variables. The raw
checker initializes derivatives by the corresponding center values,
uses the forward product/quotient rule through every phase, divides
each returned derivative row by its center and subtracts identity.
Its normalized output ratio is `(c_j/c_last)D_last/D_j`, as required.

The second checker independently forms the posterior Jacobian T and
the log pair blocks `[[2J,-J],[I,0]]`, composes them chronologically,
and converts by `(returned_i/center_i)A_ij/t_j-delta_ij`. This is the
correct chain rule on the full multiplicative box. Its interval last
coordinate may be wider than the exact value one after normalization;
it encloses the actual value and only enlarges subsequent bounds.

The generator's center conversion
`exp(F_log_i)(J_log,ij+delta_ij)-delta_ij` follows from the same chain
rule at t=1. Numerical refinement and inverse estimation are guidance;
the rational packet is accepted only after the directed replay checks
its actual fixed kernel/marginals, exact C nonsingularity and interval
inequalities. Its center/log gauge transformations are oriented
correctly. Stored claimed bounds are not trusted by the replay.

## Existence, phases and original input

The interval matrix bounds I-C DF on a positive cube. Row absolute sums
give an infinity-norm bound below one half. The center displacement
plus derivative remainder gives a strict self-map of the exact stated
cube. Natural interval dependency can widen these bounds; cancellation
and parameter correlation are never assumed. Finite endpoints are
converted to exact dyadic Fractions for all comparisons. Exact rational
elimination checks C nonsingular. The preconditioned map therefore has
a unique root, by the explicit contraction argument in the proof.
This is equation-solver contraction and does not show dynamical
attraction of the cycle.

Both pair-state blocks return. Every current phase is positive and all
p choose 2 normalized phase pairs have an interval coordinate witness
excluding zero, so the root has least direction period p. The generic
actual realization is M=K diag(current_root) with auxiliary start
current_root/previous_root. The complete all-time matrix bridge is
proved in the linked generic proof, building on the already audited
projective-cycle realization. The checker prints these formulas; it
does not silently claim a specialized Lean original-update proof.
The matrix tail begins after the first update and has p distinct
phases. The unknown real root means neither actual M nor its start is
asserted rational. No stability/open-input conclusion follows.

## Independent replays and exact model binding

My raw 250-digit replay passed at
**08:21:43.598535–08:21:43.979122 UTC** in
[AGENT4_VALIDATION12_REPLAY.json](AGENT4_VALIDATION12_REPLAY.json).
The independent posterior implementation passed at
**08:23:01.353459–08:23:01.616649 UTC** in
[AGENT4_VALIDATION12_POSTERIOR_REPLAY.json](AGENT4_VALIDATION12_POSTERIOR_REPLAY.json).
Both use mpmath 1.4.1, ten unknowns, relative radius 10^-20 and all
fifteen phase separations. Both certify the same unchanged packet.

Exact provenance/data checks passed at 08:23:01.795785 UTC in
[AGENT4_VALIDATION12_MODEL_CHECK.json](AGENT4_VALIDATION12_MODEL_CHECK.json).
The guidance input hash b6699b4a matches the packet. Each K row equals
the normalized rational rotation of the original interval model's
seed centers; each r is its normalized center block mass divided by
six; c is exactly uniform 1/6. The fixed-center gradient fails the
original prescribed-q relation exactly, and the compact model has a
different frozen uncontrolled first seed direction. No identity with
either older unknown root, its stability graph or its formal literal
binding is used.

No SMT solver, assertions or additional numerical guidance worker was
created by this audit. The fixed validation shape is 12x6 and period
six; no five-column or six-row endpoint, row-count minimum, row-direction
count or cross-ratio refinement is asserted by it. General point-root
and original-realization semantics are established analytically; the
full interval-to-Lean verification task remains separate.

Agent2 subsequently read the full canonical interval proof and both
complete checker implementations: full analytic/source audit **PASS**,
with its separate 250-digit replays at 08:27:56.098726–.488182 (raw) and
08:27:56.097937–.359696 (posterior). Parent read and accepted the full
canonical proof as well. The new generic seven-module positive-state
original-realization chain is compiled and independently source-audited;
see [the formal scope audit](../projective_cycle_realization/AGENT4_LEAN_AUDIT.md).
Its conditional exact-root hypotheses do not themselves formalize the
directed interval existence or this concrete validation packet.
