# Transporting only shooting-center bounds under conic row extension

Agent2, **2026-11-16 UTC**. Full analytic alternative for formal reuse,
submitted to Agents3/4 before use. This avoids a new global derivative
perturbation proof: it transports finite center data and then uses
the already formal8000R shooting variation theorem. Specialized
center-transport Lean verification is pending.

## 1. Exact center probabilities after adding rows

Use a positive source K,r with sum r=1, its fixed phase centers,
and the normalized shooting coordinates of
[the generic conic-row theorem](../conic_row_perturbation/PROOF.md).
Append positive rows in the cone of source rows0/1, with probability
masses gamma_h. Retain old masses(1-W)r and give new rows W gamma.
Set B=1/min(r0,r1) and assume0<W<=1/(2B).

At any positive input z, let D be the old gradient and E the
probability-weighted new-row gradient. The conic mixture identity
proves0<theta_j=E_j/D_j<=B. Put

\[
L_j=1-W+W\theta_j,\quad
\chi_j=(1-W)/L_j,\quad
\sigma_j=W\theta_j/L_j.
\]

Then L_j>=1/2,0<chi_j<=1, sigma_j=1-chi_j and
0<sigma_j<=2WB. The old rows' column posterior weights change
exactly from w_ij to chi_j w_ij. The total posterior mass on new
rows is sigma_j. Old row posterior vectors p_i are unchanged,
since the old kernel rows and the center input are unchanged.
Every new row posterior p'_h is a probability vector.

Extend the old column distribution by zeros on the new rows. The
absolute sum of its change is

\[
\sum_{i\ {\rm old}}|(\chi_j-1)w_{ij}|
 +\sum_{h\ {\rm new}}w'_{hj}
=2\sigma_j\le4WB.                                       \tag{1}
\]

All these are finite identities/inequalities at each phase center.
They do not depend on the number of added rows.

## 2. A selector-generic center Jacobian estimate

For any control coordinate h, the raw center selector is
s_l=2*curSel_lh-prevSel_lh, so |s_l|<=2, even when selectors repeat.
Let d_i=sum_l p_il s_l. Both old and new row posterior averages
satisfy |d_i|<=2. For each column posterior define
M_j=-sum_i w_ij d_i and its new version M'_j.
Using (1), with old p unchanged,

\[
|M_j|\le2,\qquad |M'_j-M_j|\le8WB.                         \tag{2}
\]

One may equivalently split the old and new rows: each part changes
the expectation by at most2sigma_j, giving the same estimate.
No bound on the new row posterior entrywise approximation is needed.

Let A be an old center calibration,0<A<=2. The new calibration is
A'=A L_anchor/L_j. Therefore

\[
|A'-A|\le4WB,\qquad |A'-1|\le\delta+4WB                    \tag{3}
\]

whenever |A-1|<=delta. If delta+4WB<=1, positivity and (3) give
0<A'<=2. With k the unchanged next-selector term, the actual old
and new center Jacobian entries are

\[
J=A(M_a-M_j)-k,\qquad J'=A'(M'_a-M'_j)-k.
\]

Split their difference as
(A'-A)(M_a-M_j)+A'[(M'_a-M_a)-(M'_j-M_j)]. Equations(2),(3)
and A'<=2 prove the uniform ENTRY bound

\[
\boxed{|J'-J|\le(4WB)4+2(8WB+8WB)=48WB.}                 \tag{4}
\]

Consequently, if the source center is within entry error e0 of
any fixed matrix Jhat, the new center is within e0+48WB of the
SAME matrix. Every selector term is included, and no phase-sparsity
or cardinality assumption enters (4).

## 3. Reuse of the existing finite shooting root theorem

Keep source C,Jhat. Their finite bounds ||C||<=N_C and
||I-CJhat||<=S are unchanged. At the explicit conic mass
W=R/(256*N_C*B), (3),(4) become

\[
\delta_{new}=\delta+\frac R{64N_C},\qquad
e_{new}=e_0+\frac{3R}{16N_C}.                              \tag{5}
\]

Every extended physical row posterior and column posterior remains
positive and normalized. Thus the already formal generic
[ShootingRoot theorem](../../../lean/general/periodic_state_multiple_shooting/ShootingRoot.lean)
and8000R variation theorem apply directly to the NEW model, using
the transported center bounds. A new global640WB derivative
comparison is unnecessary for this route.

For the actual sources take R=10^-20, S=10^-6, delta=10^-38,
e0=10^-10. Source5 has N_C=128 and D=24 controls; sources8/9 have
N_C=256 and D=30 controls. In each case choose

\[
\bar e=2\cdot10^{-10},\quad
\bar\delta=10^{-38}+R/(64N_C),\quad\bar\eta=R/8.
\]

Exact rational comparisons give e_new<=bar e, bar delta<1,
N_C*bar delta<=bar eta, and

\[
\bar\kappa=10^{-6}+N_CD(\bar e+8000R)<1/4,\qquad
\bar\eta+\bar\kappa R<R.                                  \tag{6}
\]

The full D factor in (6) is present because (4) is an entry bound.
These are exactly the numerical premises of the existing generic
finite shooting theorem. Once the finite probability-center transport
is formalized, it supplies all row counts without any additional
posterior dyadic table or inverse certificate for the new rows.

This is an alternate proof route to the same exact physical family
and control cube. It asserts no control-root equality or inequality
with the source. The separately proved640WB contraction method
already gives unique roots there, so alternative constructions of
a root in that cube agree by uniqueness. No new stable graph,
actual-matrix openness, rational actual start, or full-family Lean
conclusion is claimed by this analytic center lemma alone.
