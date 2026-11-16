# Opposite reciprocal contrasts must straddle zero

Agent2. Full analytic strengthening recorded **2026-11-16 07:48 UTC**,
submitted to Agent3/4 before use. It strengthens the primitive-component
condition by excluding entire weak ordering cones, with equality cases
handled without assuming full rank. The full opposite-order theorem,
ordinary-q version, quadratic consequence and both boundary examples
now have a complete Lean proof, compiled **08:06:00.866329 UTC** with
standard axioms. [Agent2's full source audit](../../../results/6columns/rotating_gradient_rank/AGENT2_ORDER_LEAN_AUDIT.md)
matched all twelve frozen source-chain files. The separate three-row
harmonic theorems are not part of this formal chain.

## 1. Statement

Let K>0,r>0,c>0 on six columns and assume only c_j=c_(j+3). Let q>0,
h=1/q and \(Z_j=h_{j+2}/h_{j+1}^2\). Suppose the two opposite actual
phase equations hold:
\[
S_K(Z)=\lambda q,\qquad S_K(R^3Z)=\mu R^3q,
\qquad\lambda,\mu>0.
\]
Define the three oriented opposite contrasts
\[
A=h_0-h_3,\qquad B=h_4-h_1,\qquad C=h_2-h_5.
\tag{1}
\]
If A,B,C are all nonnegative, or all nonpositive, then A=B=C=0.
Consequently a full rotating six-direction profile necessarily satisfies
\[
\boxed{\min(A,B,C)<0<\max(A,B,C).}
\tag{2}
\]
Because q>0, each reciprocal contrast has the same sign as, respectively,
q3−q0, q1−q4 and q5−q2. Thus (2) equivalently requires those three
ordinary q differences to straddle zero; no reciprocal evaluation is
needed to test this necessary ordering.

No covariance, equality of the two gauges or equal marginal totals is
needed. This is a necessary condition on this prescribed rotating
mechanism, not unrestricted six-phase states.

## 2. Strictness in the gradient values, even at a singular kernel

For any positive inputs x,y, direct algebra gives
\[
(D_K(x)-D_K(y))\cdot(x-y)
=-\sum_i r_i\frac{((Kx)_i-(Ky)_i)^2}{(Kx)_i(Ky)_i}\le0.
\tag{3}
\]
If the pairing is zero, every positive-weight square in this finite
sum is zero. Thus Kx=Ky, and substituting in the gradient formula
proves D_K(x)=D_K(y). In particular DIFFERENT gradient vectors give
strictly negative pairing. No injectivity of K or full-column-rank
assumption is used; strictness is stated in gradient values.

## 3. The ordered contrasts make every pair nonnegative

Put \(\delta_j=h_j-h_{j+3}\). Its six entries are
\((A,-B,C,-A,B,-C)\). If A,B,C have either common weak sign, then
\[
\delta_j\delta_{j+2}\ge0,\qquad
\delta_j\delta_{j+1}\le0\quad(0\le j<6).
\tag{4}
\]
For each j write \(v=h_{j+1}>0\), \(u=h_{j+4}>0\), and
\(w=h_{j+5}>0\). Exact fraction subtraction gives
\[
Z_j-Z_{j+3}
=\frac{\delta_{j+2}}{v^2}
 -\frac{w\delta_{j+1}(v+u)}{v^2u^2}.
\tag{5}
\]
Indeed h_(j+2)=w+delta_(j+2) and v−u=delta_(j+1).
By (4), multiplying (5) by delta_j produces two nonnegative terms:
\[
\delta_j(Z_j-Z_{j+3})\ge0\quad\text{for every j}.
\tag{6}
\]
Pair j and j+3 in the actual gradient pairing, as in
[PAIR_IDENTITY.md](PAIR_IDENTITY.md). Equal paired column masses give
\[
\begin{aligned}
&(D_K(Z)-D_K(R^3Z))\cdot(Z-R^3Z)\\
&=\sum_{j=0}^2 c_j(1/\lambda+1/\mu)
\delta_j(Z_j-Z_{j+3})\ge0.
\end{aligned}
\tag{7}
\]
Combining (3) and (7) forces equality. Section2 then gives equal
gradients. The phase equations imply
\(c_jh_j/\lambda=c_jh_{j+3}/\mu\) for all j. Cancelling positive c
and summing over j yields \(\lambda=\mu\), since sumh>0 and opposite
rotation preserves that sum. Hence h_j=h_(j+3) for all j and
A=B=C=0. This proves the first assertion, including all boundary cases.
If q has full projective period six, that conclusion is impossible,
so both a strictly positive and a strictly negative contrast must occur.

The equality step is essential. With only one of A,B,C nonzero,
all coordinate products in (6) can be zero; an argument claiming a
strict coordinate product in every nonconstant case would be false.
Equation (3) still forces equal gradients and gives the contradiction.

## 4. A quantitative algebraic consequence

Let T=A+B+C be the alternating reciprocal component and let the primitive
forms from the earlier proof be E=2A−B−C,F=C−B. Condition (2) implies
\[
\boxed{T^2<E^2+3F^2.}
\tag{8}
\]
To see this, direct expansion gives
\[
E^2+3F^2-T^2=3(A^2+B^2+C^2-2AB-2AC-2BC).
\]
After a permutation and, if needed, common sign reversal, a mixed-sign
triple has a>0,b≤0,c≤0 with b+c<0. The parenthesis equals
\(a^2+(b-c)^2-2a(b+c)>0\). These operations preserve the symmetric
expression, proving (8). This inequality is a weaker consequence of
the complete ordering restriction, not an equivalence.

## 5. Examples beyond the earlier primitive-component obstruction

The positive full-period profile h=(8,3,4,5,5,3) has A=3,B=2,C=1.
Its primitive forms E=3,F=−1 are nonzero, and its reciprocal circulant
has rank six. Thus both the ordinary rank bound and primitive-nonzero
condition leave it possible at sufficient row count; (2) excludes it
for every positive kernel under half-turn-invariant marginals.

The boundary profile h=(2,1,1,1,1,1), likewise rank six and full period,
has A=1,B=C=0. Its raw opposite gradient-shape pairing is zero, rather
than positive. The strict-gradient-value argument above nevertheless
excludes it. This same h is used only as a nonzero-determinant example
in the rank theorem; an example of full reciprocal rank need not be
an actual periodic realization.

All these are exact direction-data exclusions. The
[finite checker](../../../code/6columns/rotating_gradient_rank/check_order.py)
verifies the rational identities, rank and equality boundary examples;
the proof for all positive data is (3)--(7). No solver or sampled
positivity argument is used.
