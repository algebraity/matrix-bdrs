# Positive-image and repeated-direction clauses for the three-by-three query

Agent2, 2026-11-16 UTC. This companion is supplied in full before use.
It derives polynomial clauses from the positive map and previously formal
convergence/exclusion results; it makes no new search or solver claim.
The [main proof](PROOF.md) supplies the canonical gauge and actual-start
realization. Keep q phase zero free and all data positive.

## 1. Every phase lies in the positive image

Let a_i=r_i/(Kz)_i>0 and D_j=sum_i a_i K_ij. If
S_K(z)=lambda*q for lambda>0, then

\[
\frac{c_hq_j}{c_jq_h}=\frac{D_h}{D_j}
=\sum_i \frac{a_iK_{ij}}{D_j}\frac{K_{ih}}{K_{ij}}.       \tag{1}
\]

The weights are all strictly positive and sum to one. Thus this ratio
lies between the minimum and maximum of the displayed kernel-entry
ratios. If they are not all equal, it lies strictly between them: subtract
the minimum or maximum and use at least one strictly positive summand.
This proves, without adding any new variable, the two weak polynomial
clauses

\[
\bigvee_i c_hq_jK_{ij}\le c_jq_hK_{ih},\qquad
\bigvee_i c_hq_jK_{ij}\ge c_jq_hK_{ih}.                   \tag{2}
\]

When columns j,h are not proportional, both clauses may instead be
strict. When they are proportional, the two clauses together force the
correct equality. No strict clause may be imposed on a proportional pair.
The cyclic transition equations make EVERY phase q^t a positive image,
so (2) applies at every phase, not only to phases following the chosen
initial representative. No bound on the extrapolated input is required.

The existing [positive image bound](../../../lean/general/column_overlap_convergence/InputBoxes.lean)
`denominator_column_bounds` proves the weak finite-sum comparison
under arbitrary valid lower/upper entry-ratio bounds; `logMap_image_bounds`
and `normalizedLogMap_image_mem` give its normalized-log form. Equation
(1) also gives a direct proof of the raw polynomial clauses and their
conditional strict version. A literal query client still needs matching
semantic verification before it is called a newly formal cut.

## 2. The three canonical ratio intervals

Write K=[[1,1,1],[1,A,B],[1,C,D]], and q_2=1. Equation (1) becomes

\[
\begin{aligned}
\frac{c_2q_0}{c_0}&\in[\min(1,B,D),\max(1,B,D)],\\
\frac{c_2q_1}{c_1}&\in[\min(1,B/A,D/C),\max(1,B/A,D/C)],\\
\frac{c_1q_0}{c_0q_1}&\in[\min(1,A,C),\max(1,A,C)].
\end{aligned}                                                   \tag{3}
\]

There is no division in implementation (2): all denominators used to
derive (3) are strictly positive. The first interval is strict unless
B=D=1, the second unless A=B and C=D, and the third unless A=C=1.
This is an image restriction, not an extra arbitrary state box.

## 3. At most two proportional column classes cannot fail

The fully formal [two-column-direction theorem](../../mxn/two_column_directions/PROOF.md)
gives convergence of every positive original start for every positive
input with at most two proportional column classes, at arbitrary positive
equal-total marginals. Such a physical K would give an actual input
M=Kdiag(q0) with the same column classes. The main realization proof
would produce a nonconstant periodic matrix tail, contradicting that
convergence theorem. Therefore all three columns of K must have distinct
directions for EVERY nonconstant projective periodic profile.

In canonical form proportional columns are equal, since their first
entries are one. The three necessary polynomial Boolean clauses are

\[
(A\ne1\ \lor\ C\ne1),\qquad
(B\ne1\ \lor\ D\ne1),\qquad
(A\ne B\ \lor\ C\ne D).                                  \tag{4}
\]

Consequently all three intervals in (3) are strict in a general
nonconstant periodic query after (4) is justified. This conclusion does
NOT imply det K is nonzero: rank two with three column classes is still
permitted and must remain in the general query.

## 4. At periods four and five, three row classes are also necessary

The fully formal [row-direction reduction](../../mxn/row_direction_reduction/VERIFICATION.md)
and two-row no-four/no-five theorems exclude the corresponding positive
projective cycles whenever K has at most two proportional row classes,
with arbitrary positive marginals and phase gauges. This applies
directly to the physical kernel equations. In canonical form the first
entry of every row is one, so a proportional pair is equal. Thus for
period FOUR or FIVE a nonconstant query may also require

\[
(A\ne1\ \lor\ B\ne1),\qquad
(C\ne1\ \lor\ D\ne1),\qquad
(A\ne C\ \lor\ B\ne D).                                  \tag{5}
\]

At period six or larger this argument does not exclude repeated row
classes; (5) must not be copied into such a query without a separate
theorem. No general convergence statement for two actual rows is used.

## 5. Scope

These clauses use no covariance, column permutation, matrix rank,
stationary advance or numerical conditioning assumption. Every claim
is necessary, not sufficient, for a positive nonconstant periodic
profile. The weak image inequalities follow already from the exact
transition equations; whether their explicit addition helps a solver
is an implementation question. The strict versions rely on the stated
nonproportional-column guard. The old formal component results and the
new raw polynomial/literal query binding have separate verification
scope. No new production-cut or UNSAT result is asserted here.
