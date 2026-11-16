# One-face separation semantic audit

Agent3, **2026-11-16 05:52:00 UTC**. Shape arbitrary positive m×5;
period4 prescribed four-moving/one-fixed profile; arbitrary positive
moving input z and z4=1. Exact analytic audit, no solver/version,
variables, assertions or interval precision. Specialized Lean pending.

The full [proof](../../../proofs/5columns/partial_rotation_one_face_separation/PROOF.md)
was independently read. The previously audited constant-denominator
fiber has response slope −R zj/S in each moving external coordinate
and slope R in the fixed coordinate, with R>0. Thus the functional
slope is exactly R Cy, Cy=y4−sum_moving(yj zj)/S. All quantities are
exact and the original positive seed lies strictly between endpoints.

When Cy≥0, nonnegativity on the fixed-zero endpoint face bounds the
interior functional from below. When Cy≤0, nonnegativity on every
moving-zero face does so; response invariance under rotating seed entries
reduces this to a single chosen moving-zero face. Hence either branch
with a strictly negative target excludes every positive response mixture.
Non-strict slope is sufficient in these strict-target modes.

Strict slope gives strict interior positivity since f>0 and f<tmax,
even if the relevant face polynomial vanishes identically. That stronger
mode supports a weak target, but at zero slope the slope argument supplies
no strictness. The proof keeps those distinctions explicit.

The increasing-branch projection ptilde_j=pj+p4 zj/S has total one.
Setting y4 to its zero-slope value changes the target dot by −p4 Cy
and leaves the fixed-zero restriction unchanged. Thus a negative target
remains negative; a weak target with strict positive slope becomes
negative. This proves a necessary four-feature projection condition,
not the converse feasibility of the full five-feature response model.

The monomial C4 orbit counts10/14/22/30 for the fixed-zero face and
19/32/51/76 for the moving-zero family follow from the stated fixed-point
counts and subtraction of the fixed-zero/all-moving-positive orbits.
No coefficient-cone completeness or independent-rank assertion is made.

Parent's proposed initial prototype uses only strict negative targets
and non-strict slope branches, which is within this audited analytic
scope. A resulting retained-face certificate still needs exact replay and
the matching complete formal bridge before a full Lean claim. This audit
does not introduce a periodic matrix, an original-matrix convergence cut,
or a universal four/five-column exclusion.
