# Strictifying the direct quartic certificate

Agent4. Complete analytic corollary recorded **2026-11-16 06:09 UTC**.
This uses the independently audited [central-quartic theorem](PROOF.md)
and actual phase-mixture interface. No new solver query or numerical
box is part of this corollary. Independent audit and specialized Lean
formalization are pending; the proof is sent before production use.

Use the notation L_i,N_j,P_y,B of Section4 of PROOF.md, with positive
inputs and fixed scale. Suppose all noncentral coefficients of P_y are
nonnegative, A=sum_{j<4} y_j z_j≥0, and y dot p=−eta<0. The normalized
target p is a probability vector. For 0<epsilon<eta put

\[
 Y=y+\varepsilon\mathbf1.
\]

Euler's polynomial identity sum_j N_j=4 product_i L_i gives

\[
 P_Y=P_y+4\varepsilon\prod_iL_i,
 \quad Y\cdot p=-\eta+\varepsilon<0,
 \quad A_Y=A+\varepsilon S>0.
 \tag{1}
\]

Every coefficient of the product of the four positive full-support
linear forms L_i is strictly positive. Thus every noncentral
coefficient becomes strictly positive. The central coefficient can
have either sign and is not required. The uniform moving evaluation
is4*scale^4*S^3*A_Y>0. The quartic theorem gives P_Y≥uniform*M>0
for every strictly positive moving seed; its positive denominator
then gives Y dot B>0. The negative target contradicts any actual
positive row mixture.

Taking epsilon=eta/2 is an exact rational construction for rational
data. Positive denominator clearing gives an integer vector without
changing any sign. No feasibility solver or slope inequality is needed.

Keep this Y fixed. Its69 noncentral coefficients and A_Y are
continuous functions of the positive input z, and the target dot is
continuous in positive normalized q and invariant c. All these center
inequalities are strict. They therefore persist in some relative open
neighborhood of the prescribed profile parameters. At every parameter
in that neighborhood the direct quartic theorem and generic phase
averaging exclude all positive kernels and row counts. This is an
open forbidden profile region, not an actual-matrix convergence claim.

## An optional exact sufficient radius formula

At c=(1/6,1/6,1/6,1/6,1/3), keep q4=z4=1, allow relative changes
by delta in the four moving q entries and a=1/6, and impose
c=(a,a,a,a,1−4a). For each noncentral monomial m let F_jm≥0 be
the coefficient of N_j at the center and put

\[
 C_m=\sum_jY_jF_{jm}>0,\quad B_m=\sum_j|Y_j|F_{jm}>0,
 \quad\kappa=\min_{m\ne M}C_m/B_m>0.
\]

Also put

\[
 A=\sum_{j<4}Y_jz_j>0,\quad B_A=\sum_{j<4}|Y_j|z_j>0,
\]
\[
 T=\sum_jY_jc_jz_j/q_j<0,\quad
 U=\sum_j|Y_j|c_jz_j/q_j>0,\quad\tau=-T/U>0.
\]

The exact sufficient bound is

\[
 0<\delta\le\min\left(\frac1{100},\frac\kappa{40},
                         \frac A{8B_A},\frac\tau{16}\right).
 \tag{2}
\]

Indeed the elementary positive-ratio estimates in the
[boundary robustness proof](../partial_rotation_boundary_reduction/ROBUSTNESS.md)
give relative z changes≤4delta, feature changes≤20delta and target
summand changes≤8delta. Thus the noncentral coefficients remain at
least C_m/2, the moving uniform numerator remains at least A/2,
and the target numerator remains at most T/2<0. The central
coefficient is neither bounded nor needed. These are sufficient
bounds; no concrete new quartic radius is asserted without its
separate exact calculation.

Scope: five-column C4 profiles and their fixed-column extensions,
arbitrary positive row counts. Solver/version none, variables/assertions0/0;
exact algebra and continuity, no interval rounding or external theorem.
Specialized Lean binding and any eventual literal box remain separate.
