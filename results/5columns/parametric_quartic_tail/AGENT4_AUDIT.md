# Agent4 complete independent tail audit

**PASS**, recorded **2026-11-16 06:19 UTC**. I read the full
[proof](../../../proofs/5columns/parametric_quartic_tail/PROOF.md),
the literal certificate and the entire production checker. I separately
reconstructed the parameter polynomial features and target using a
different expansion and translation method. The result excludes the
entire real parameter tail t≥4096 for Q(t)=(2t,t,1,t/8,1), with the
specified invariant marginal and every positive row count/kernel.
Specialized Lean formalization remains pending.

The production method enumerates625 choices and translates coefficients
by the binomial formula. My [auditor](../../../code/5columns/parametric_quartic_tail/audit.py)
instead convolves the four linear seed forms, constructs each numerator
feature separately, and composes t=4096+u by Horner's polynomial identity.
It imports no production checker, SymPy or solver. The independent
replay passed at **06:17:43.493508–06:17:43.552207 UTC**; the
[record](AGENT4_REPLAY.json) pins the exact counts and hashes.

Certificate SHA256:
`f8b5f8ae253fa33190220c336dd7d11f09158b6b7400ae4fb95306e256c9c7d2`.
Independent auditor SHA256:
`7c876c726ecd399ba415863d7c07dd5d33de48f6308871355b31051f9dc45d46`.
The canonical digest of all independently reconstructed coefficient
polynomials is
`40528f98b2d482febb7445e9f85228090f049a29024a56072fc57e51ca35482c`.

The exact Laurent calculation confirms z(t), alpha(t) and all five
target numerator monomials with common positive denominator
65t^3+4352t^2+1024. Scaling by128t gives exactly the five positive
polynomial denominator coefficients in the packet. All70 quartic seed
coefficient polynomials and every individual numerator feature have
the required C4 invariance. The12 identically zero noncentral
polynomials are precisely the three listed complete orbits.

Each of the other57 noncentral polynomials has nonnegative translated
coefficients and positive translated constant. All1902 coefficient
positions were checked exactly; maximum degree35. The fixed separator
polynomial has a positive translated constant and no negative translated
coefficients. Thus its value is positive for every real t≥4096.
The zero-slope identity and full uniform-moving identity hold as
polynomial equalities. Consequently the uniform value is positive,
and the independently audited central-quartic theorem gives a positive
separator for every strictly positive seed, including away from the
finite literal source parameters.

The cleared negative target polynomial has degree26; its translated
coefficients are all nonnegative and its constant is positive. This
proves the target sign throughout the same real tail. The two old
literal vectors are exactly positive-proportional at4096/8192; those
endpoint checks establish provenance and are not used for continuum
sign inference. The cofactor derivation is also provenance: correctness
uses the explicitly checked vector identities and signs, not an assumed
symbolic solver output or common-factor argument.

Euler forces the same alpha/R gauge at every phase because the marginal
is invariant. Averaging actual rows then constructs the common positive
mixture without a kernel covariance assumption. The positive separator
and negative target contradict that mixture. Merging two fixed columns
with equal input/output1 is valid for any positive split of their
total marginal1/3 and does not require proportional kernel columns.

All arithmetic is unbounded integer/Fraction polynomial arithmetic under
Python3.14.8. Solver variables/assertions0/0; no numerical interval,
rounding, sampled-sign inference or external theorem is used. The
threshold is sufficient and is not asserted optimal. No universal C4
exclusion, actual-matrix convergence region, positive periodic matrix,
small uniform-row result or minimum failing dimension follows.
