# Agent3 positive-axis cubic crossing audit

**PASS full five-section analytic proof and complete exact checker.**
I read the [complete test](../../../proofs/2xn/cubic_crossing_test/PROOF.md)
and independently checked every zero-leading/zero-constant case,
quadratic vertex sign, cubic discriminant argument and actual
phase-pair transfer. The [fresh exact replay](AGENT3_EXACT_REPLAY.json)
covers 132 factored controls and 18 actual noncyclic response pairs.
It uses the unchanged checker with a separate output path. No root
approximation, solver, compiler or query mutation was used.

The quadratic criterion uses the positive vertex only when the
middle coefficient has the required sign; a zero constant is
handled correctly. Factoring a positive k from a zero-constant
cubic preserves both positive-axis signs. Opposite nonzero endpoint
signs force crossing. For matching nonzero endpoint signs, changing
the global sign reduces to positive leading and constant coefficients.
A negative interval then requires two distinct positive simple roots.
The discriminant division identity gives exactly three distinct
real roots when positive. Their negative product leaves either
three negative roots or two positive and one negative; the middle
coefficient test distinguishes these cases with the stated signs.
Repeated roots and a merely touching double root do not create
crossing and are not silently discarded.

The phase-pair coefficients have the correct orientations in the
positive-denominator clearing identity. The underlying pair-difference
argument forces crossing unless the cubic vanishes identically.
Its zero exception corresponds to identical positive triples: each
response has its negative pole at minus the reciprocal current,
with at most one cancelled denominator factor; equal currents then
force equal previous and next values by the positive product and
linear coefficient identities. In a least-period actual word a
repeated state pair would force a shorter future period, so distinct
phases cannot be that exception. For nonminimal words it remains
explicit.

This is a complete sign test and a necessary actual phase-pair
condition. It proves no feasibility of surviving words, all-period
exclusion, solver benefit or global two-row convergence. Combined
specialized Lean and literal query bindings remain pending.
