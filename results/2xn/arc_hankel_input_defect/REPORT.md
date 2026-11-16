# A local curvature bridge toward the two-row global energy problem

Coordinator, **2026-11-16 UTC**. The complete
[six-section proof](../../../proofs/2xn/arc_hankel_input_defect/PROOF.md)
identifies the SAME positive Hankel determinant in two different
physical calculations: the leading error of reflected input in the
known column-arc coordinate, and the fixed-current output lag transport.
The arc coordinate was already known; no global contraction property
of it is assumed.

For current scalar x, set q=h(x), where h'(x)=sqrt G(x) is the arc
density. Let D=h∘T∘h⁻¹ be the conjugated actual diagonal and P the
conjugated actual two-row recurrence. For a sufficiently small incoming
arc velocity v, the exact expansion is

`P(q,q-v)-D(q+v) = -D'(q) H(x)/G(x)^3 * v^3 + o(v^3)`.

Here H is exactly the diagonal conditional-moment Hankel determinant,
not one chosen from a reference model. A unit-determinant Gram
congruence proves that identification. H is positive for three or more
distinct column ratios, giving strict local damping in both velocity
orientations; it vanishes in the two-class case. The positive one-class
map is constant and is treated separately.

The [exact checker](../../../code/2xn/arc_hankel_input_defect/check.py)
passed **19:34:24.856682–19:34:25.097159 UTC**. Its
[receipt](exact_check.json) records five universal symbolic identities:
the first three lag-jet comparisons, the physical Schwarzian identity
and the unit-determinant Gram congruence. Twenty-one exact finite Gram
controls include the older arc-expansion and compact-image energy
obstruction models, with explicit one/two-class guards. Arithmetic is
exact Sympy 1.14.0 polynomial/rational expansion and unbounded Fractions;
no quadrature, floating arithmetic, search or solver is used.

[Agent2](AGENT2_AUDIT.md) and [Agent3](AGENT3_ANALYTIC_AUDIT.md) have fully
read the proof and complete checker source and passed the analytic
review. [Agent4](AGENT4_AUDIT.md) also completed the full proof/checker review.
The [source manifest](SOURCE_MANIFEST.json) freezes the analytic core;
specialized Lean remains separate. The later [global finite-step theorem](../global_arc_reflection/REPORT.md)
strengthens the damping comparison and resolves the reference-domain issue.
This report makes no claim of a uniform local radius, global D'≤1,
convex global pulled-back potential, safe reflected input outside h's
positive domain, finite-step source budget or convergence. INPUT and
OUTPUT corrections remain distinct. The next mathematical obligation
is to combine curvature and damping over finite excursions; another
individual period exclusion does not address that obligation.
