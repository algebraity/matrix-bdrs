# Independent full analytic audit

Agent4, **2026-11-16 08:07 UTC**: **PASS** after reading all six sections
of [PROOF.md](../../../proofs/3x6/no_rotating_six_cycle/PROOF.md).
The result covers m<=3 positive rows and six columns, uniform positive
column marginals, arbitrary positive row masses and a full literal
rotating-six direction profile. The all-input row-coalescence identity
extends it to at most three proportional row classes. No unrestricted
three-row cycle or all-rank-three theorem is asserted.

Euler summation makes all six phase gauges equal without requiring
kernel covariance, uniform row masses or equality of marginal totals.
The gradient factorization puts the positive reciprocal orbit span W
inside the row space and bounds its dimension by m. The positive DC
line belongs to W. The primitive theorem makes
`y=(I+R)(I-R^3)h` nonzero, and the identity
`(R^2-R+I)y=(I-R^6)h=0` gives independent y,Ry. Their coordinate sums
are zero, so W has dimension exactly three and equals the complete row
space when m<=3. This also rules out m<3.

The three independent kernel rows make K^T injective, giving a linear
inverse on W and hence constant-plus-first-harmonic row coefficient
sequences. Each kernel row itself belongs to W; moving rotation to it
in the denominator inner product gives the same temporal harmonic form
for every denominator. The inverse action satisfies the same quadratic
relation. In particular, no premise that z belongs to W is needed.

The displayed u,v sequences satisfy the recurrence and span all its
solutions by their independent initial two coordinates. Their products
and the five-vector Gram table give separate zero coefficients in the
second harmonic. The squared identity
`(3bd-ce)^2+3(be+cd)^2=(3b^2+c^2)(3d^2+e^2)` then forces one first
harmonic part to vanish. Positivity of the constant product forces both
factors constant. Applied to each coefficient/denominator pair, this
makes all actual gradients constant and contradicts full six-period h.

The use of exactly three independent rows is correctly limited: a
larger redundant rank-three kernel does not give an injective K^T.
The proportional-class extension instead uses exact coalescence, with
positive aggregated masses and the same S map on every positive input.

This is an exact universal analytic review, using no numerical search,
SMT solver or outside spectral theorem. No interval precision or solver
variables/assertions enter. The linked finite harmonic checker had not
yet been saved at the time of the initial full-text audit. Its completed
source was subsequently read in full: all 25 Gram entries, pointwise
products, complete symbolic second-harmonic projections and the
squared product identity are checked by exact Fraction polynomial
dictionaries. My replay passed at
**08:12:13.923544–08:12:13.924457 UTC**, checker SHA256
`0c105dbf997f9dd189e01d5f95dc4652921cd637f28c7d9f5854320714dedd38`.
See [AGENT4_HARMONIC_REPLAY.json](AGENT4_HARMONIC_REPLAY.json).
Specialized Lean remains pending.
