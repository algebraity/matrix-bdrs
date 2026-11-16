# Agent4 review of image and repeated-direction clauses

Complete five-section analytic audit: **PASS**, 2026-11-16 UTC.
The [fingerprint record](AGENT4_STRUCTURAL_PROOF_CHECK.json) pins the
reviewed companion. No worker, solver or compiler was started.

The image ratio is a convex combination with strictly positive weights
of ALL actual kernel column ratios. Thus a nonconstant ratio list gives
strict lower and upper image bounds. The two disjunctions have the
correct directions, and clearing denominators uses only positive data.
All three canonical interval formulas and their proportionality guards
are correct. Every phase is an image because the transition equations
are cyclic; phase zero has no exception.

I checked the coverage of the existing formal two-column-class theorem
and the row grouping/no-four/no-five chain. Positive column recentering
preserves column classes, so the main original-realization bridge does
justify three distinct column directions at EVERY nonconstant period.
The old original-input convergence theorem is not being misapplied to
an arbitrary state without that bridge. The analogous row-class clauses
are valid only at periods four and five from the cited results; a
period-six query must still permit repeated row classes. A rank-two
matrix with three column directions remains permitted.

I also read the actual `InputBoxes.lean` finite positive denominator
comparison and normalized image bounds. They support the weak bound;
the raw disjunctions, their strict guards and a literal solver encoding
need their own matching formal client. This review neither declares
those new clients compiled nor provides a checked UNSAT result.
