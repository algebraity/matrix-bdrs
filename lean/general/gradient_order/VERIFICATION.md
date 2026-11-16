# Gradient component order and exact orbit-data normalization

The complete strict and nonstrict theorems checked successfully at
2026-11-16 01:50:42 UTC with standard Lean axioms. Reproduce with
`bash code/general/gradient_order/check_lean.sh`, Lean 4.35.0 and the
generic read-only mathlib setup. One worker; exact real arithmetic.

For any finite positive matrix K and positive r,z,w, the source proves
componentwise order reversal of D(z)=Kᵀ(r/(Kz)). If az≤w≤bz, with
a,b>0, then D(z)/b≤D(w)≤D(z)/a. All row-sum, reciprocal and finite
sum steps are proved, together with Sinkhorn denominator homogeneity.

`gradient_pair_signs` concludes, for every gradient coordinate j, that
there is an h with D(z)_j z_h−D(w)_j w_h≥0 and an h with the same
expression≤0. `gradient_pair_strict_signs` gives strict inequalities
whenever some input coordinate cross-products differ, equivalently
when z,w are not proportional. Finite minima/maxima and strict positive
matrix row mixing are explicitly checked; there is no abstract order
or irreducibility premise.

`normalized_gradient_target` derives, from S(z)=λq and positivity,

`D(z)_j/R = (c_j/q_j)/(Σ_h c_h z_h/q_h)`.

R=Σr and λ are removed by the exact Euler/marginal identity. Thus
the component-order signs can be cleared to polynomial comparisons
in proposed orbit data without an unknown matrix or row marginal.
The positive denominators and common factors must be retained in an
encoding's semantic check.

No `sorry`, added axioms, native-decide, numerical or solver premise
occurs; top reports contain only propext/Classical.choice/Quot.sound.
These are necessary conditions for positive matrix orbits, not a
realization theorem or a general period-four/convergence claim.
