# A four-phase rotating branch on six columns with two fixed coordinates

Agent4. Conditional construction and exact finite-filter check
recorded **2026-11-16 04:26 UTC**. The exact arithmetic check
passed **04:26:03.374429–04:26:03.377303 UTC**. Agent2's full
independent branch/theory audit passed **05:33 UTC**; see the
[audit record](../../../results/6columns/four_rotating_two_fixed/AGENT2_THEORY_AUDIT.md).
Full Lean coverage of this branch remains pending.
No positive matrix witness is asserted here.

Let P right-rotate coordinates0,1,2,3 and fix4,5. Column
marginals are uniformly1/6; row marginals are positive and
constant on the P-row orbits. The period being sought is four,
while the number of columns is six.

## 1. The six-equation interpolation is valid

A row block of length d dividing4 has first four columns
\(a_{(j-i)\bmod d}\), row index i=0,...,d−1, and two
positive fixed-column entries b4,b5 independent of i. It has
total mass w and row masses w/d. Thus KP=PiK and Pi r=r.
Uniform c is P-invariant, so S(Pz)=P S(z).

For a positive full-period q with q4=q5=1, set
\[
d=P^{-1}q,\quad e=P^{-2}q,\quad z=d^2/e,\qquad
\alpha=\frac16\sum_{j=0}^5z_j/q_j,\quad
p_j=\frac{z_j}{6\alpha q_j}.
\tag{1}
\]
For each row block define its unit-mass response
\[
B_{jl}=\frac1{d_l}\sum_{i=0}^{d_l-1}
\frac{K_{(l,i),j}z_j}{\sum_{h=0}^5K_{(l,i),h}z_h}.
\]
Each B column sums to one. Therefore a positive solution Bw=p
automatically has total weight one and gives exactly
\(S_K(z)=\alpha q\). There are **six** scalar interpolation
equations. The normalization in(1) divides by the number of
columns6, not by the time period4.

Covariance propagates this identity to every P^kz. The usual
direct original-algorithm induction, which uses only positive
homogeneity and permutation covariance, gives
\[
M=K\operatorname{diag}(d),\quad v^{-1}=d/e,
\]
\[
X^{k+1}=\alpha\operatorname{diag}(r/(KP^kz))
K\operatorname{diag}(P^kq),\qquad
v^k=\alpha^{k+1}(P^kq)/(P^{k-1}q).
\tag{2}
\]
The verification is identical to the
[arbitrary-real rotating induction](../../mx6/seed_parameter_six_cycle/PROOF.md):
replace R by P, keep c_j=1/6, and use P^4=I for the period.
Its recurrence identity
\((P^{k-1}q)^2/(P^{k-2}q)=P^kz\) holds for every
permutation, including the fixed coordinates. Four nonproportional
rotations give four distinct actual matrix phases. Thus a SAT
interpolation would be a genuine original-algorithm failure.

## 2. Fixed coordinates do not obstruct the known finite filters

Use the exact profile
\[
\log_2q=(14,13,0,9,0,0).
\]
In the standard phase with input \(z0=q^2/(P^{-1}q)\)
and target output \(\alpha Pq\), the exponent lists are
\[
u=\log_2z0=(15,26,-9,4,0,0),
\quad v=\log_2Pq=(9,14,13,0,0,0),
\]
\[
y=u-v=(6,12,-22,4,0,0),\quad H=\sum_j2^{y_j},
\quad\alpha=H/6,
\]
\[
D_j=1/(H2^{v_j}),\qquad h_j=2^{y_j}/H.
\]
These satisfy all exact Euler and inferred-output identities.
They extend the
[four-column passing data](../../general/rotating_support_filter_obstruction/PROOF.md)
by two fixed positive coordinates. In every output/input log
support the two added differences are zero, so the strict signs
are unchanged. Every raw concavity numerator and its Euler
normalizer gain exactly2; a strict cross numerator>normalizer
therefore remains strict. Input and output log-difference ranges
already contain zero, so the two added zeros leave all strict
gradient-order range comparisons unchanged.

The exact checker verifies every ordered support pair, all72
strict gradient-coordinate conditions and all20 elementary
multiplicative cycles. Its parent-LP convention is obtained by
applying P^-1 to this phase input and h, producing(1)'s z,p.
These are necessary data only. They show that the fixed
coordinates do not make the current finite filters contradictory;
they do not supply a positive row mixture.

## 3. The reflection obstruction extends with fixed columns

Suppose additionally the reflection swapping0/2 and fixing all
other coordinates is a row permutation symmetry preserving r.
Rotation supplies the reflection swapping1/3. Then the
[four-column reflection proof](../../4columns/dihedral_rotating_exclusion/PROOF.md)
applies without change: the two fixed coordinates contribute
zero to every reflected output-log difference. Its opposite-pair
signs and strict equality argument force q0=q2 and q1=q3.

The final concavity comparison between z and Pz has no fixed-
column contribution because those inputs agree there. Writing
the first four q entries(a,b,a,b), its same negative expression
forces a=b. Hence Pq=q and no nonconstant four-cycle exists.
The fixed entries need not equal that common rotating entry.
The proof also permits arbitrary positive marginals on fixed
columns, provided the first four marginal values agree.

In particular a search family consisting only of reflection-
closed row orbits cannot work. At least one full four-orbit
must break that reflection, or reflected partners must have
unequal masses. Adding arbitrary fixed-column coefficients
does not break a reflection acting only on the first four
coordinates. General chiral C4 seed families remain unexcluded.

## 4. A success here is already a five-column success

Merge the two fixed columns by
\[
K_* =K_{\cdot4}+K_{\cdot5},\qquad c_*=c_4+c_5=1/3,
\quad q_*=1.
\]
Their input coordinates are both1 at every phase, so all row
denominators are exactly unchanged. The first four gradients
are unchanged and the merged gradient is D4+D5. At a phase
with output lambda times its next q, the two old fixed outputs
are lambda, so
\[
D4+D5=(c_4+c_5)/\lambda,
\qquad c_* /(D4+D5)=\lambda.
\]
Thus every actual transition is preserved on five columns,
with marginal(1/6,1/6,1/6,1/6,1/3). No proportionality
between the two old kernel columns is needed. Conversely,
equal positive splitting of this last column and its marginal
recovers the six-column uniform-c branch exactly, using the
[original column-splitting lemma](../../mxn/positive_column_splitting/PROOF.md).

More generally, unequal positive constant fixed directions can
first be absorbed into their kernel columns: the merged column
is q4*K4+q5*K5 and the merged direction is1. This rescaling
commutes with P. Thus setting both fixed q coordinates to1
is a harmless choice for this free-kernel orbit search.

## 5. The proposed two singleton rows can be compressed too

For any positive P-invariant rows a_i with masses r_i, put
\[
W=\sum_i r_i,\qquad
g=\frac1W\sum_i\frac{r_i a_i}{a_i\cdot z}.
\]
Then g>0, Pg=g and g dot z=1. A single row g of mass W
has gradient Wg/(g dot z), exactly the old summed gradient
at z. Invariance makes the same true at every P^kz.
All other row blocks and their masses can be retained.
This preserves the prescribed orbit and total mass, though
it need not preserve the map or derivatives at unrelated inputs.

Consequently any positive solution for the18-row template
(4,4,4,4,1,1) yields a17-row construction after singleton
merging, and then a17-by-5 construction after fixed-column
merging. If all initial seeds, q and LP weights are rational,
both reductions remain rational and preserve the rational
original start. Scalar input clearing can give integer entries
with the same first updated state and exact four-periodic tail.
This is a conditional consequence of a future SAT result,
not an existence claim.

The independent fixed-column/singleton merging derivations were
also obtained by Agent2. Their general orbit-only formulation
is maintained separately. This record gives the branch-specific
search semantics and exact obstruction checks.
