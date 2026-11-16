# Agent 2 full cyclic-quartic proof and checker audit

Full proof/source audit and exact replay: **PASS**, recorded
**2026-11-16 06:05 UTC**. The checker passed independently at
**06:05:42.938854--06:05:42.944242 UTC**, Python3.14.8,
unbounded integer/Fraction arithmetic, no solver or rounding.
Checker SHA-256:
`7722f53cad92cc031a25945e2b58071143a21c13ca22e33f45f52aeba2f99321`.

I read the complete proof, including the fixed-power slice extension
and its clarified actual-profile interface. The elementary fourth-power
identity expands exactly. All its right-side terms are nonnegative;
fourth-power monotonicity then proves the required four-term inequality
without importing AM-GM. Every cyclic moving quartic monomial orbit
has product M^4 when counted with all four rotations. Dividing its
repetition multiplicity gives the distinct-orbit lower bound. The
possibly negative central coefficient is used with equality, so no
negative multiple of a lower bound is taken.

Consequently noncentral coefficient positivity plus the one uniform
moving evaluation gives full polynomial nonnegativity. The10 pure
moving orbits and20 total quartic orbits, with the stated sizes and
constraint counts, are correct. These are sufficient coefficient
conditions and do not characterize every nonnegative polynomial.

For the actual response polynomial the generating identity with
arbitrary positive z4 and scale is exact. The coefficient of the
exceptional f^d slice is the moving quartic required by the proof.
For d>=1, its only potentially negative central coefficient leaves
all f=0 coefficients nonnegative, forcing A>=0; the pure fixed
coefficient forces y4>=0. This proves the needed slice sign. The
d=0 case correctly keeps A>=0 as an explicit additional condition.
The weak-target strictness qualifications are retained.

The checker independently verifies the SOS identity, all cyclic
quartic exponent products/counts, and the literal original/strict
degree-five packets at the second profile. Their only negative term
is the central f*M term; both have a strictly positive uniform
quartic-slice sum and the correct negative target. The direct
polynomial argument therefore applies to them independently of the
affine-fiber proof. It does not change their specialized Lean status.

Actual phase exclusion uses the full four transitions with invariant
column marginal, giving the analytically proved common positive row
mixture. No covariance assumption on the old kernel is hidden. No
universal C4 or general convergence claim follows. New Lean coverage
and any separate literal degree-zero query certificates remain
separate verification work.

## Literal degree-zero profile update

At **2026-11-16 06:06 UTC** I also read the full root profile checker
and the new independent sparse-convolution branch. Root's raw625-term
replay passed **06:06:54.068192--06:06:54.072130 UTC**; the separate
convolution/SOS checker passed **06:06:54.087572--06:06:54.097252 UTC**.
Both fixed profiles have57 positive/12 zero noncentral quartic
coefficients, one negative central coefficient, a positive uniform
moving coefficient sum, exact negative target and zero fiber slope.
The computations reproduce every value by the two different expansion
methods. They supply alternative degree-zero certificates at already
excluded profiles, without a new positive matrix or universal claim.

- Profile packet SHA-256:
  `03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b`.
- Root profile checker SHA-256:
  `80be055c37ac55d8da9b9a41407461390d5e9aa05221e3432f2449447fe09e8a`.
- Extended independent checker SHA-256:
  `ba4e1ad400e9e434aba1b73a87e4be309e75741e2464230935672169f2bb452b`.

The previously audited7722f53c core is preserved in the earlier audit
scope; the appended branch and current file are pinned separately here.
