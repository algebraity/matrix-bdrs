# Global attenuation of the effective reflected input

Coordinator and Agents2–4, **2026-11-16 UTC**. The complete
[seven-section proof](../../../proofs/2xn/global_arc_reflection/PROOF.md)
proves a global geometric inequality for the SAME positive two-row
finite-column model. In its natural column-arc coordinate, the actual
pair map has the exact form

`q_next = D(q + theta(q,r)*(q-r))`.

For at least three distinct column-ratio classes and q≠r,
`0<theta(q,r)<1`. With two classes it is exactly one. This is attenuation
of the effective reflected INPUT; the whole pair map is not proved to
contract or converge. The diagonal D can expand in this arc metric.

The proof extends the same positive column-factor curve using
`L_j(t)=1+beta_j*t`, `t>-1`, with positive masses at beta=0 and beta=1.
Its arc covers the entire real line, resolving the old reflected-input
domain restriction. All column factors and actual row-update outputs
remain positive; signed reference row coordinates do not change the
kernel or marginals. Any positive original history is included on its
physical subinterval, with its original finite prefix retained.

The key is exact moment matching. Its tilted positive weights have the
same scalar mean as the original masses. An explicit affine subtraction
turns the covariance difference into a positive weighted sum of squares.
Combined with finite Cauchy--Schwarz, it proves the global derivative
bound for the effective reflection. The gap is strict for three or more
distinct ratios away from equal current/lag. Repeated columns are included
by exact grouping; the one-class constant map is treated separately.

Proof SHA256:
`5cf7f8cfb15a99cd0dea169a8b159098fc4f15ad2598b1994d016f86fa0181ad`.
The proof was completed **19:48–19:49 UTC**, before the specialized
[exact checker](../../../code/2xn/global_arc_reflection/check.py).
Its [receipt](exact_check.json) records
**19:50:20.284297–19:50:21.015111 UTC**: eight universal symbolic
identities, 210 exact rational matched triples, 168 covariance square
identities, 140 strict three-class cases, 28 exact two-class reflection
cases, 42 diagonal guards and 210 direct same-kernel positive row and
projective column outputs. The controls include the extended reference
domain and 630 endpoint arc bounds. No inverse solve, floating arithmetic,
quadrature, interval approximation or solver was used. Universal
inequalities are proved in the text, not inferred from finite controls.

The [Agent2 full proof/source review](AGENT2_ANALYTIC_AUDIT.md),
[Agent3 mathematical review](AGENT3_ANALYTIC_AUDIT.md) and
[Agent4 full proof/source gate](AGENT4_AUDIT.md) pass.
[Agent2's independent exact replay](AGENT2_EXACT_REPLAY.json) passed
**19:52:39.383080–19:52:40.075236 UTC**. The
[source manifest](SOURCE_MANIFEST.json) freezes the core analytic
proof, checker and author receipt. Specialized Lean binding remains
separate; no running SMT assertion or source has changed.

The [local cubic bridge](../arc_hankel_input_defect/REPORT.md) is now
strengthened to a finite-step comparison without an input-domain hole.
The [extended implicit-energy companion](../../../proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md)
gives an exact remaining obligation: the reflection loss must pay the
possible negative remainder of the SAME diagonal inverse potential.
Turns and from-rest steps dissipate that energy; the bound on same-sign
branches is unproved. The diagonal contracts in endpoint Hilbert
coordinates while the reflection contracts in arc coordinates. A common
metric or a cumulative metric-transport estimate cannot be presumed.

This is an all-velocity geometric theorem, not a new period exclusion,
period bound, two-row convergence theorem or three-row/column theorem.
No orbit period was searched: zero new solver variables/assertions,
compiler calls or README changes. All-positive unrestricted 2×n and
3×3/3×n/m×3 convergence remain open.
