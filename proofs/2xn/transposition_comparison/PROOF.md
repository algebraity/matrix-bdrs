# Exact comparison with the transposed inertial recurrence

Agent2, 2026-11-16 UTC. Complete proof supplied before use in response
to the user's request to extend all-two-column convergence to all
two-row matrices. This identifies a concrete difference between the
two recurrences. It is not a counterexample to two-row convergence.

## 1. The two positive updates being compared

For any positive m-by-n K and positive r,c, define

\[
C(a)=c/(K^Ta),\qquad
B(a)=K\operatorname{diag}(c/(K^Ta)^2)K^T.
\]

The exact [row-coefficient reduction](../../mxn/row_coefficient_reduction/PROOF.md)
gives the actual row update

\[
H(a,b)=r/[B(a)b]
=r/[K(c\odot(K^Tb)/(K^Ta)^2)].                         \tag{1}
\]

If one instead ran the projective inertial recurrence on the
TRANSPOSED physical kernel K^T, with marginals c,r, the corresponding
row-space update at the same positive current/previous pair would be

\[
S_{K^T}(a^2/b)=r/[K(c/[K^T(a^2/b)])].                  \tag{2}
\]

The weighted sums in (1) and (2) occur in different orders. For two
actual rows, (2) belongs to the already proved two-COLUMN class;
(1) is the row recurrence whose global convergence is still the
requested unresolved step. No equality between them is assumed.

## 2. An exact one-sided Cauchy comparison

For each column j write U_j=sum_i K_ij a_i,
V_j=sum_i K_ij b_i and W_j=sum_i K_ij a_i^2/b_i. Every term is
positive. Expanding and pairing off-diagonal terms gives

\[
V_jW_j-U_j^2
=\sum_{i<l}K_{ij}K_{lj}b_ib_l
       (a_i/b_i-a_l/b_l)^2\ge0.                        \tag{3}
\]

Thus c_j V_j/U_j^2≥c_j/W_j. Positive summation against each row of
K and positive reciprocal multiplication by r yield

\[
\boxed{\ H(a,b)\le S_{K^T}(a^2/b)\ }
\quad\text{componentwise}.                            \tag{4}
\]

If a,b are not proportional, some squared difference in (3) is
strictly positive. Because every K entry and b coordinate is positive,
the inequality is then strict at EVERY column and hence at EVERY
output row. If a,b are proportional, (3) is zero and the two updates
agree. This proof needs no matrix-rank or marginal-total assumption.

For independent positive rescalings a↦s a and b↦t b, both sides
of (4) scale by the same factor s^2/t. This does not turn their
generally different projective directions into equal ones. An
entrywise inequality of positive vectors is not, by itself, an
inequality in a normalized row-ratio direction.

## 3. A positive two-by-three example with different directions

Take

\[
K=\begin{pmatrix}1&2&4\\1&1&1\end{pmatrix},\quad
r=(1/2,1/2),\quad c=(1/3,1/3,1/3),\quad
a=(1/2,1),\quad b=(3/2,2).
\]

Direct rational arithmetic gives

\[
H(a,b)=(27/137,54/133),\qquad
S_{K^T}(a^2/b)=(35/171,35/83).
\]

Their first/second coordinate ratios are respectively 133/274 and
83/171. They are unequal because

133*171-83*274=1.

Both current/previous row ratios 1/2 and 3/4 lie strictly in the
attainable interval (rho/max k,rho/min k)=(1/4,1). The distinction
therefore survives restriction to positive attainable row states.

It also occurs on an explicit valid original update. Put

\[
M=\operatorname{diag}(a)K\operatorname{diag}(C(a))
=\begin{pmatrix}1/9&1/6&2/9\\2/9&1/6&1/9\end{pmatrix},\quad
v^{-1}=C(a)/C(b)=(7/3,5/2,8/3).
\]

M is positive and has column totals c. The original first row factor
is r/[M v^{-1}]. Multiplying it by the input row factor a gives
exactly H(a,b), by (1); directly it is
(54/137,54/133), yielding relative row factors
(27/137,54/133). The next column normalization produces the actual
column-feasible matrix at that same scalar ratio 133/274. No
unreachable-state assumption is needed for this identity comparison.

## 4. What this establishes and what remains

The two-column theorem cannot be transferred merely by transposing
the displayed recurrence: the actual row update differs even in
projective direction on a positive two-by-three valid-start example.
The comparison (4) supplies a precise missing Cauchy gap, which may
be useful in a future energy or domination proof, but it is not such
a proof. Normalizing the two vectors destroys a common componentwise
order unless an additional argument is supplied.

No original divergence, periodic orbit, failure of the two-column
theorem, impossibility of a different proof, or universal two-row
convergence conclusion is asserted. All-start two-row convergence
still requires a genuine global theorem for the exact scalar map,
with its positive marginals and arbitrary positive starts.
