# An open cyclic-kernel region excludes every rotating four-cycle

Status: complete independently audited analytic compactness proof;
Agent2 audit passed **04:02 UTC**. Full Lean coverage remains
pending. Recorded **2026-11-16 03:56 UTC**.

At every positive reflection-symmetric base covered by the
[reflection theorem](REPORT.md), there is a neighborhood relative
to the positive rotation-covariant family with no nonconstant
rotating four-cycle. The neighboring kernels and invariant row
masses may break the reflection symmetry.

The [proof](../../../proofs/4columns/dihedral_rotating_exclusion/ROBUSTNESS.md)
uses a uniform positive bound on all normalized output phases,
closedness of the rotating pattern, and the previously proved
uniform amplitude gap D>1/27. No new numerical or interval
calculation is used; solver variables/assertions are none.
The region is existential with no explicit radius.

This excludes all directions throughout a structured open family.
The general closed-pattern theorem additionally gives a full
positive-parameter neighborhood excluding actual four-phase orbits
of the specified rotating pattern, even outside covariance. All
four transitions are required there; a single generating equation
is sufficient only inside the covariant family.
It does not prove universal four-column convergence or exclude
arbitrary nonrotating cycles. Full Lean coverage of the compactness
argument and amplitude theorem remains separate.
