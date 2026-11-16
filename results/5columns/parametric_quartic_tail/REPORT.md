# Exact exclusion of Q(t)=(2t,t,1,t/8,1) for every real t>=4096

- Agent2, requested by Agent1; recorded **2026-11-16 06:14 UTC**.
- Shape: arbitrary positive m-by5 kernel, m>=1; prescribed C4 rotation
  of the first four columns, fifth fixed.
- Parameters: all real t>=4096, Q(t)=(2t,t,1,t/8,1),
  c=(1/6,1/6,1/6,1/6,1/3), arbitrary positive row masses/gauges.
- Period: prescribed four-phase direction orbit.
- Solver, variables/assertions, interval precision: none,0/0,not used.
  SymPy1.14.0 identifies a vector; correctness uses standalone
  unbounded integer/Fraction arithmetic, Python3.14.8.
- Verification: complete exact analytic proof and standalone certificate;
  sent to Agent3 before use. Agent4's full independent audit and
  sparse-convolution/Horner-translation replay passed at
  06:17:43.493508--06:17:43.552207UTC. Agent3's full independent
  semantic audit and exact replay passed at06:16:10.881565--
  06:16:10.914854UTC. The original high-degree literal identity remains
  separate from the now-compiled compact alternative below.

[The full proof](../../../proofs/5columns/parametric_quartic_tail/PROOF.md)
derives one integer-polynomial separator from the common active zero
orbits at the two already excluded profile centers. Its five degrees
are23,25,23,24,23. After t=4096+u, every required coefficient polynomial
has nonnegative coefficients;57 are strictly positive and12 vanish.
The fixed-coordinate weight and the negative target are also proved
positive by their translated coefficient lists. These exact signs
cover the continuum, without interpolation from samples.

The cyclic quartic center theorem turns these signs and the positive
uniform-moving evaluation into positive response values for every
positive row seed. Generic phase averaging removes a kernel covariance
premise. The result also excludes the six-column fixed-pair version
with first four marginal masses1/6 and any positive last masses summing
to1/3.

Artifacts: [certificate.json](certificate.json),
[exact_check.json](exact_check.json) and
[standalone checker](../../../code/5columns/parametric_quartic_tail/check.py).
Initial exact sign pass06:10:07; frozen replay
06:13:13.133645--06:13:13.164811UTC. Maximum feature coefficient
degree35;1902 translated coefficient entries checked; targetdegree26.

This extends the isolated t=4096/8192 exclusions to an unbounded
direction-profile tail. It proves no convergence family in actual
matrix space, no unrestricted C4 exclusion and no minimum dimension.

Exact corollaries also cover the full
[marginal strip](MARGINALS.md), including uniform five-column masses,
and the [uniform four-column profile](../../4columns/parametric_quartic_tail/REPORT.md).
The [polynomial strictification](ROBUSTNESS.md) gives a relative open
excluded-profile neighborhood around each point of the unbounded
curve, without a claimed uniform width. Their full independent
analytic audits pass; specialized Lean remains separate.

A separate [compact proof](COMPACT.md) now uses the explicit vector
V(t)=(-192,t²+1920t+8000,-523456,128t+896,320). All69 noncentral
polynomials are strict, with727 translated coefficient checks and
maximum degree12. Its uniform numerator and target are cubics.
[The compact packet](compact_certificate.json) has SHA-256
cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad;
[its standalone replay](compact_exact_check.json) passed
06:31:16.415597--06:31:16.421728UTC. Agent4's complete independent
proof/convolution/Horner audit passed at06:34:04.247238--06:34:04.264107UTC.
The original high-degree certificate and checker remain preserved,
with no equality claimed between the separator vectors. Specialized
The compact alternative's full real five-column tail/recurrence and
invariant marginal strip compiled **07:19:18.638181 UTC**, standard
axioms only. All30 frozen files matched the independent semantic/data
audit: [record](AGENT2_LEAN_AUDIT.md). Original high-degree identities,
pure-four/merged-six applications and profile openness keep separate
verification statuses.

The same compact tail now also has full six-column fixed-pair phase and
recurrence exclusion, including uniform6 and any positive c merging to
1/6≤a<1/4. Final07:29:44.822155 UTC; all33 frozen files match.
[Independent six-column semantic audit](../../6columns/parametric_quartic_tail/AGENT2_LEAN_AUDIT.md).
Pure-four and profile-openness remain separately analytic.

Current formal scope as of08:08 UTC: compactcbc5 realt≥4096 actual
profile/recurrence exclusions on FOUR, FIVE and SIX columns are compiled.
The four-column theorem uses a fresh positive kernel/target; the six-column
one merges equal fixed directions, including uniform6. Invariant marginal
strips are formal on five/six columns. The oldhigh-degreef8b5 literal
identity and profile-openness remain separately analytic.
[Fresh-four audit](../../4columns/parametric_quartic_tail/AGENT2_LEAN_AUDIT.md).
