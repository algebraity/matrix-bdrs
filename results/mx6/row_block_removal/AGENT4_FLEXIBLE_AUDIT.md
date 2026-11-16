# Agent4 flexible block-removal evaluator and resume audit

**PASS**, recorded **2026-11-16 06:45 UTC**. This is an audit of
numerical guidance code, not an endpoint or nonexistence certificate.
I read the original removal source, the full exported flexible source,
its imported analytic response derivatives and the damped corrector.
No corrector or continuation worker was invoked by this audit.

The [independent auditor](../../../code/mx6/row_block_removal/audit_flexible.py)
uses exact Fraction forward differentiation of the raw row quotients,
with logarithmic variable derivatives initialized by their physical
values. It does not use posterior-covariance identities in the reference.
The production residuals and Jacobians were compared at180 decimal
digits over48 cases: all four retained-block sets, both4/5-q modes,
source/perturbed physical data and homotopy parameters0,1/3,1.
All312 residual entries and4692 Jacobian entries match, maximum
relative-plus-absolute error below2.13e−180. The final replay passed
**06:43:14.004950–06:43:22.642507 UTC**; the
[record](AGENT4_FLEXIBLE_REPLAY.json) pins every source/import hash.

The six main equations are weighted block posterior sums minus the
normalized z/q target, divided by a fixed positive center scale.
Retained seeds have first entry1 and five positive log coordinates;
retained masses have independent positive log coordinates. Removed
seeds remain fixed and their masses are(1−parameter) times the source
center masses. Their q derivatives are included. The target derivative
subtracts both normalization and the extra log-q denominator term.
The six equations imply total block mass1 at an exact root.

At parameter0, all three full blocks reproduce the original certified
model's positive center data, up to seed scaling which leaves responses
unchanged. Centers are approximate root data; the initial numerical
correction is required and is not treated as a certified identical
physical root. At parameter1 the removed masses vanish and are dropped,
leaving6 or12 physical rows. No row distinction is inferred there.
Any prospective endpoint still requires independent root, original-start
and distinct-phase/row checks.

Four free q coordinates fix q4=1 and source q5=4, so an exact root has
nonconstant direction. Five free coordinates fix q4=1 and add the
residual sum(q)/anchor−1, with a serialized anchor>6. Its Jacobian
row is zero in seed/mass columns and q_j/anchor in controlled q columns,
as checked against the exact reference. This also excludes the constant
direction at an exact root. Full period6 is a separate certification
obligation, or follows from a nonconstant exact covariant profile plus
the formal universal period2/3 exclusions.

The eight mappings from the four stopped three-q traces to each new
mode preserve every seed/mass log, the physical q vector and the
homotopy parameter. Newly freed coordinates begin at their prior fixed
values. Source hashes and retained-block order are checked. The main
routine preserves an existing five-q anchor or defines it from the
resumed physical profile, so adding that row does not intentionally
move the starting profile. A previously free coordinate may be dropped
only when its stored value agrees with the new fixed source value;
arbitrary5-to4 remapping is not promised.

The source hash is captured at module import. The replay records the
frozen flexible source7a4cd3e1, original source3b46555f, both derivative/
corrector imports and the source18 packet e2d7735a. All checks are
read-only finite evaluations. Solver variables/assertions0/0; the exact
reference and high-precision comparison give no matrix-scaling result.
No convergence, exclusion or certified smaller counterexample is
claimed from an unsuccessful or approximate continuation path.
