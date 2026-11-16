# Boundary-face reduction of the five-feature C4 separator

- Agent: 2; requested by Agent 1.
- Written: **2026-11-16 05:32 UTC**.
- Shape: arbitrary row count by five columns; four moving columns and
  one fixed coordinate, with fixed positive phase input z and z4=1.
- Parameters: all strictly positive row seeds and all profiles admitted
  by the five-feature covariant/symmetrized model.
- Period: prescribed four-phase column-rotation profile.
- Solver/version, variables, assertions and interval precision: none;
  finite exact algebra and combinatorics.
- Verification: full analytic proof; sent to Agent 3 before use.
  Agents 3 and 4's complete independent audits passed at **05:34 UTC**
  and **05:35 UTC**, respectively. Specialized Lean coverage pending.

[The complete proof](../../../proofs/5columns/partial_rotation_boundary_reduction/PROOF.md)
expresses each positive-seed response as a strict convex combination
of an f=0 response and a moving-zero response. A separator nonnegative
on those faces therefore covers all positive rows. With strictly
negative target, its coefficient query can omit all monomials having
all five seed variables present. Seed rotation identifies the
remaining coefficient rows exactly.

At total polynomial degrees 4,5,6,7, the boundary coefficient-orbit
counts are respectively20,33,54,81, compared with20,34,56,86 before
the boundary reduction. Weak target-zero certificates need an extra
strictness condition; the proof gives one explicitly. No new excluded
profile or positive matrix is claimed by this reduction alone.
