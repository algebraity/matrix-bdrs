# Open six-word families excluded for every positive row ratio

Complete analytic proof before use; full Agent3/4 reviews of the
open-family proof and exact checker pass. Specialized Lean binding
remains pending. No running solver or old artifact changed.

The words `(1,3,10,18,6,2)` and `(1,4,16,32,8,2)` each belong to
an explicit open semialgebraic region of positive scalar six-words
that cannot occur for any positive row ratio, any finite positive
column support or any positive column masses. The region uses strict
endpoint cubic tests on the word and its exact reciprocal normalization.
There is no numerical radius and no amplitude or marginal box.

See the complete [proof](../../../proofs/2xn/all_rho_six_word_exclusion/PROOF.md).
The exact [checker](../../../code/2xn/all_rho_six_word_exclusion/check.py)
independently reconstructs minimal pair-response polynomials and all
endpoint certificates; it imports no search generator or solver.
[Receipt](exact_check.json): **2026-11-16
15:18:30.116601–15:18:30.118986 UTC**, unbounded Fraction arithmetic,
zero solver variables/assertions. The fixed-rho examples discovered
by the coordinator remain separately preserved.

These are excluded profile families. They do not exclude every
six-word, other periods or nonperiodic failure and do not establish
global two-row convergence or actual-input openness.

Both literal points also have simpler direct phase-one/phase-four
positive-coefficient identities, valid for every positive rho without
case splitting. See [point appendix](../../../proofs/2xn/all_rho_six_word_exclusion/SIMPLER_POINT_CERTIFICATES.md)
and [independent direct receipt](direct_exact_check.json), passed
**15:20:16.693600–15:20:16.695029 UTC** with exact rational
convolution. The genuine open region around the second word still
uses the strict mirror tests; its direct point identity has a zero
highest coefficient. The original mirror proof/checker packet
remains unchanged.
