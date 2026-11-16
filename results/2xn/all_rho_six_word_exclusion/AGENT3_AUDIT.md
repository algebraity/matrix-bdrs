# Agent3 all-rho open six-word exclusion review

**PASS full five-section analytic proof and complete exact checker.**
I read the [before-use derivation](../../../proofs/2xn/all_rho_six_word_exclusion/PROOF.md)
and checked the minimal numerator coefficients, strict positivity
region, physical reciprocal transformation and all-rho split.
The [fresh exact replay](AGENT3_EXACT_REPLAY.json) uses the unchanged
standalone convolution checker with its own output path. No solver,
compiler or query mutation was used.

The phase-zero minus phase-four numerator has zero constant term;
its four remaining coefficients are exactly the stated expressions
and are affine in rho. Thus positivity of the rho=0 and rho=1
endpoint polynomials implies strict positivity for every 0<rho<=1.
The zero endpoint is algebraic only and introduces no zero-marginal
physical example. A strictly positive response difference contradicts
the two common positive-mass zero sums.

The coefficient test is sufficient for strict positivity: a negative
middle coefficient is controlled by the strict quadratic discriminant,
while a nonnegative middle coefficient is harmless. Under the three
strict outer sign conditions the union is open, including C1=0
because that point already satisfies the strict discriminant branch.

The physical row exchange gives reciprocal phases and rho^{-1}.
Rotation by three and multiplication by d yield precisely
(1,d/e,d/f,d,d/b,d/c), with positive new column ratios 1/(d*k_j).
The transformation is involutive and preserves the actual equations.
It therefore covers all rho>=1 using the mirror endpoint tests.
The common denominator b^2*c*e positively clears all mirror
coefficient denominators and preserves the discriminant comparison.

All three displayed endpoint rows and discriminants match exact
convolution. Both given words lie strictly in the open region,
so each has a positive neighborhood excluded at every rho>0 and
every finite positive column measure. No state-distinctness,
extremum ordering or time-reversal symmetry is assumed. The abstract
likelihood-survivor control remains valid as a control; its physical
nonrealizability is a separate result.

This excludes explicit open families of scalar six-words. It does
not exclude every period-six word, another complete period, or
nonperiodic behavior, and proves no global two-row convergence or
actual-input openness. Specialized Lean and literal production-query
bindings remain pending; no solver effect is claimed.
