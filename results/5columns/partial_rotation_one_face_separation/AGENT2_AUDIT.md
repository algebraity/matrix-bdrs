# Agent 2 complete one-face proof audit

Full proof/source semantics: **PASS**, including the four-feature
projection in Section6. Recorded **2026-11-16 05:41 UTC**.
Standalone exact count/endpoint/slope replay passed
**05:41:36.308514--05:41:36.312805 UTC**, with unbounded Fraction/integer
arithmetic and no solver. Checker SHA-256:
`1c01f38caf86e5da6edef3ca50ae53c2d374618fa0d9f6cbe656cf24cc4bdc48`.

The proof correctly retains the strict interior inequalities
0<f<t_max. Its scalar slope is independent of the position along
the constant-denominator fiber, and after multiplication by S its
sign is one linear condition on y. Nonnegative slope makes the
f=0 endpoint minimal; nonpositive slope makes a moving-zero endpoint
minimal. Seed rotation reduces every moving-zero face to a0=0.

Strict slope gives strictly positive response for every positive
seed even if its minimizing endpoint value is zero. Thus weak
target<=0 is valid in that case without any nonzero polynomial
assumption. Zero slope alone does not give this strictness. The
normalizations of strict slope or strict target preserve the other
homogeneous inequalities.

The exact feature coefficient invariance justifies all displayed
C4 orbit counts: fixed-zero10/14/22/30, moving-zero19/32/51/76 at
degrees4/5/6/7. It does not turn the coefficient sufficiency test
into a characterization of nonnegative face polynomials.

I independently derived the four-feature projection identity and
provided it before reading this final proof. Replacing y4 by its
z-weighted moving mean leaves the fixed-zero polynomial unchanged
and lowers the target by p4*C_y. Hence the increasing branch can
use zero slope and the stated effective target; strict positive
slope with weak target becomes strictly negative target. The
necessary-only caveat is essential: the projection need not lift
through the available fixed-response intervals. The proof states it.

This is an analytically audited separator reduction for prescribed
C4 data. Specialized Lean coverage and every eventual query's
exact certificate binding remain separate.
