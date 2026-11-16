# Agent2 full transposition-comparison Lean audit

**PASS complete source/semantic/hash review, 2026-11-16 UTC.**
All seven Lean modules/nine files match manifest
`1be8b3e0a61748dbf0a50059229a2517c3100502a938283d6189697542e2e049`.
[Frozen receipt](AGENT2_LEAN_FROZEN_CHECK.json). No Agent2 compiler
was run. The full new source was read, including its literal fixture.

The defined rowMap is exactly r/[K(C(a)²/C(b))]. Its positive
input identity and weighted variance give the correct Cauchy bound
against the ordinary transposed INPUT-inertial Sinkhorn map. Strictness
is at every output coordinate if any a_i/b_i differs; positive
proportional representatives give equality, including degenerate
cases. Every reciprocal comparison has established positive
denominators. No rank or marginal-total condition is silently needed
for these algebraic results.

The actual original-relative-row identity uses precisely
M=diag(a)Kdiag(C(a)),v=C(a)/C(b). The literal fixture sets the same
positive K,r,c,a,b as the analytic proof. Exact kernel arithmetic proves
the actual direction 133/274 and transposed direction 83/171 differ,
and separately proves M and v positive. This binds a valid original
update rather than an uninstantiated scalar formula.

The formal tops neither order normalized directions nor infer
convergence or divergence. The output-extrapolation/differential
companion and quadratic velocity-gap bound are not promoted by this
closure; their separate analytic scope is retained.
