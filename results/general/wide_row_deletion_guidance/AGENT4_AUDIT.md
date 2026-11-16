# Agent4 full pre-use source and scope audit

2026-11-16 UTC. Full specification, both new source files, the entire
generic physical helper, fixed-model residual, legacy driver and thin
QR solver were read. Semantic PASS for proof4bd4746d,
wide_model99fd5b96 and run9ad04588. Exact complete hashes are pinned
in [AGENT4_WRAPPER_CHECK.json](AGENT4_WRAPPER_CHECK.json).

The new wrapper aliases the previously audited kernel, conditional
weights and evaluator; both inherited physical sources16729d38 and
c315427f are byte-identical to the earlier independent snapshot. Its
only correction changes are the configurable finite coordinate guard,
minimum-norm QR step, explicit nonfinite checks and the corresponding
fixed-model wrapper. An accepted update has strictly smaller residual.
Phase-gap and finite-iteration/backtracking guards remain numerical
stopping conditions. They assert neither rank nor a root enclosure.

The source parser reads a single certificate byte string for both
its data and digest. Shape, period, positive rational entries, equal
probability totals, distinct retained indices and all current-first
coordinates are validated. At t=0 the conditional retained mass ratios
reconstruct the source masses. Throughout the path the removed actual
probabilities are prescribed as(1-t)r0 and the retained total is fixed,
so the earlier common-scale row-deletion defect is absent. The last
entry of every retained kernel row remains its reference. For g
retained rows and n columns, there are n*g+2*n-3 variables and
2(n-1) period equations. Column marginals retain their exact WEIGHTED
values; the driver has no uniform-column assumption.

At t=1 the zero-weight rows are removed, and the retained positive
physical kernel/masses are rounded to rationals and normalized. Row
normalization preserves the projective physical map before rounding;
rounding makes a new model that requires correction. The new
correct_fixed calls the unchanged fixed.period_system through the
same wide QR policy. It never delegates to the old fixed.correct1024
guard. Its input is exactly the first2(n-1) state coordinates, and
its output retains the last-column anchor1 for current and previous.
Only successful fixed-model recorrection emits approximate_candidate.
That event explicitly requires separate interval, phase and original
initialization binding before any mathematical counterexample claim.

Six short independent wrapper controls passed: correction above1024
under the wider bound; smaller-bound rejection; nonfinite initial
rejection; phase-collapse rejection despite zero residual; numerical
zero-rank failure; and unchanged continuation/fixed-residual delegation.
No production driver, physical raw-Jacobian differentiation, source
root correction, search, interval computation or compiler was run by
this audit. Root's independent raw derivative and initial-model checks
remain separate launch evidence. Finite failures are guidance outcomes,
with no UNSAT, row minimum, convergence or same-source-root conclusion.
