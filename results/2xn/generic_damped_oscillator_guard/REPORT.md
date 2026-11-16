# Exact generic oscillator guard

The separate assumptions “bounded increasing restoring diagonal” and
“strictly attenuated reflection” permit a locally attracting cycle.
An explicit smooth real scalar pair map has least period sixteen even
after the reflection's first two diagonal jets are made identical to
undamped reflection. Its unique fixed point is also locally attracting.

This is a generic structural example. A physical positive matrix or BDRS
kernel has not been constructed, so unrestricted two-row convergence
remains open. No production query, period constraint, or existing
certificate was changed. The specialized Lean realization is pending.

The complete [construction proof](../../../proofs/2xn/generic_damped_oscillator_guard/PROOF.md)
gives the smooth interpolation, its restoring sign on every interval,
an explicit reflection patch and both local stability arguments. The
standalone [exact checker](../../../code/2xn/generic_damped_oscillator_guard/check.py)
checks all finite rational data. It calls no solver and uses no floating
point or interval approximations.

The positive half-word is

    (10000,10643,10616,10561,10479,10370,10184,28)/10000;

the other half is its negative. Constant inertia `99/100` gives eight
strictly ordered positive input/output knots with positive restoring
gaps. Smooth interpolation preserves every knot; a compactly supported
reflection modification preserves every cycle velocity.

The [exact receipt](exact_check.json) records the independent rational
evaluation at 2026-11-16 20:01:24.586406–20:01:24.603115 UTC. It passed
256 graph order comparisons, 32 recurrence evaluations, all smaller
period tests, the smoothing margins, the reflection support guard and
the rational Jacobian discriminants. The universal smooth existence
argument is the complete analytic construction in the linked proof;
finite sampling is not used to infer its properties.

Provenance is preserved in [SAT_PROPOSAL.json](SAT_PROPOSAL.json) and
[PROPOSAL_SOURCE.py](PROPOSAL_SOURCE.py). Root made one QF_LRA proposal
check with Z3 5.4.1, eight variables and 45 assertions, from
19:52:32.450537 to 19:52:32.497435 UTC, returning SAT. The stored rational
proposal was rounded once to denominator `10000`; all properties of
the resulting [curated data](CURATED_INPUT.json) were checked directly.
The proposal source is preserved rather than executed by the checker.
The mathematical realization depends on the exact graph and explicit
interpolation proof, rather than on a solver verdict.

There is no matrix size, physical marginal, physical starting point or
interval precision for this abstract model. The parameter values are
exact rationals, the period constructed is sixteen, and the smooth
functions use explicit real integrals and exponential bumps. Independent
peer semantic/source audits are recorded separately from this author's
proof and finite checks. The [source manifest](SOURCE_MANIFEST.json)
binds this packet without changing the original proposal bytes.
