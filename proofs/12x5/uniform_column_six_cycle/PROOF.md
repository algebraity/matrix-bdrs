# A positive twelve-by-five matrix with uniform column masses has an actual six-cycle

Agent2. Complete concrete analytic binding recorded
**2026-11-16 08:40 UTC**, submitted to Agents3/4 before use. The point
root is certified by directed intervals; the generic original-realization
theorem is fully Lean-certified and independently rebuilt. A full literal
Lean root-existence binding for this packet remains separate work.
Agent4's complete independent application audit passed; see
[its full record](../../../results/12x5/uniform_column_six_cycle/AGENT4_AUDIT.md).

## 1. Exact fixed data and the eight-variable state problem

Take exactly the rational arrays K,r,c,s,C and radius in
[the frozen certificate](../../../results/12x5/uniform_column_six_cycle/interval_certificate.json),
SHA256
`5b62680cf3ee741a3dc7f6ee309f63b3120498500b0431ed7f3fffaa07954a7f`.
Here K is12-by5, all its entries are positive, r is a positive
rational probability vector, and

\[
c=(1/5,1/5,1/5,1/5,1/5).
\]

The actual original input will be a positive column scaling of this
fixed kernel K. It need not have rational entries. No fixed marginal
or kernel is varied in the eight-variable interval equation.

For current and previous positive vectors u,v, both anchored by
u4=v4=1, define

\[
z=u^2/v,\quad D_j(z)=\sum_i\frac{r_iK_{ij}}{(Kz)_i},\quad
\Phi(u,v)=\left(\operatorname{normalize}(c/D(z)),u\right),
\quad\operatorname{normalize}(y)=y/y_4.                     \tag{1}
\]

The free coordinate order is current0..3, previous0..3. With the exact
eight positive rational centers s from the certificate and
rho=10^-20, use t in the closed cube |t-1|_infinity<=rho and the
residual

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(\operatorname{diag}(s)t)-t.
                                                               \tag{2}
\]

Appending and omitting the two final ones in (2) is understood. Every
state in this cube is positive, and (1) is smooth there. A root of (2)
is exactly a positive normalized return of the pair state after six
steps.

## 2. What the directed certificate proves

Both independent standalone checkers recompute all data and derivatives:

- [Raw quotient replay](../../../code/general/periodic_state_interval/check.py),
  propagating the direct forward rational derivatives.
- [Posterior replay](../../../code/general/periodic_state_interval/check_posterior.py),
  composing the algebraic logarithmic Jacobians and converting back to
  the multiplicative residual.

Exact rational elimination checks that the stored rational8-by8 C is
nonsingular. Directed250-digit arithmetic encloses F(1) and DF on the
whole cube. Both replays verify

\[
\|I-CDF(t)\|_\infty<1/2,
\qquad
\mathbf1-CF(\mathbf1)+(I-CDF(Q))[-\rho,\rho]^8
\subset\operatorname{int}Q.                                \tag{3}
\]

The latter expression denotes the recomputed interval matrix-vector
enclosure. The complete [generic interval proof](../../general/periodic_state_interval/PROOF.md)
shows that (3) makes H(t)=t-CF(t) a contraction and self-map of Q.
Iteration from the center is Cauchy, its limit t* is the unique fixed
point in Q, and nonsingularity of C gives F(t*)=0. This is a root
existence proof for fixed exact data, not an inference from the earlier
continuation or a small numerical residual. The contraction is for H,
not for the dynamical period map.

Both replays enclose the six current vectors at times0..5 over the
whole cube and separate every one of their fifteen pairs. In this
packet the free coordinate0 suffices for each pair. At the root,
therefore, all six normalized positive current vectors are distinct.
They have anchor one, so they are also distinct projective directions.
The pair returns after six steps, making the initial previous vector
equal to the time5 current vector. Thus the least direction-sequence
period is exactly six.

Generation passed **08:32:26.063345–08:32:26.426813 UTC**.
Agent2 independently replayed the two algorithms at:

- Raw quotient: **08:33:35.947163–08:33:36.186050 UTC**, in
  [AGENT2_QUOTIENT_REPLAY.json](../../../results/12x5/uniform_column_six_cycle/AGENT2_QUOTIENT_REPLAY.json).
- Posterior: **08:33:35.949449–08:33:36.103564 UTC**, in
  [AGENT2_POSTERIOR_REPLAY.json](../../../results/12x5/uniform_column_six_cycle/AGENT2_POSTERIOR_REPLAY.json).

Both use mpmath1.4.1,250 directed decimal digits, eight state unknowns
and radius10^-20. No SMT variables/assertions or UNSAT inference is
involved. Stored claimed bounds are not trusted by the replays.

## 3. Explicit valid original input, start and every matrix phase

Let x^0 be the root's normalized current vector, x^-1 its previous
vector, and x^t the successive current vectors, extended six-periodically.
Equation (1) gives positive uniquely determined gauges

\[
S_K((x^t)^2/x^{t-1})=\lambda_t x^{t+1},\qquad
\lambda_t=[S_K((x^t)^2/x^{t-1})]_4>0.                         \tag{4}
\]

Set the actual positive input and auxiliary start to

\[
\boxed{M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^{-1}.} \tag{5}
\]

These are valid initial data for the original BDRS algorithm. There
is no assumed reachability of a pair state for the unscaled kernel K.
For completeness, put a_-1=a0=1 and
a_(t+1)=lambda_t a_t^2/a_(t-1)>0. The all-time original updates are

\[
X^{t+1}=\lambda_t
 \operatorname{diag}\!\left(\frac r{K((x^t)^2/x^{t-1})}\right)
 K\operatorname{diag}(x^{t+1}),
\qquad
v^t=\frac{a_{t+1}}{a_t}\frac{x^{t+1}}{x^t}.                  \tag{6}
\]

At t=0, Mv^-1=K((x0)^2/x^-1), giving the first row factor directly;
the column update is S_K(z0)/x0=lambda0 x1/x0. At every later step,
the preceding row factor cancels against the next row update. Before
the column update the matrix is
(a_(t-1)/a_t)diag(r/Kz_t)Kdiag(x^t), so the column update is
(a_t/a_(t-1))lambda_t x^(t+1)/x^t. This is exactly (6) by the scalar
recursion. Thus (6) follows by induction for every original update.

The complete generic proof is
[projective-cycle realization](../../general/projective_cycle_realization/PROOF.md).
Its positive-current-first wrapper and arbitrary-gauge original update,
period and nonconvergence theorems now have a
[full Lean proof](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean),
independently rebuilt at **08:28:17.035083 UTC**. Concrete root existence
and this packet's literal binding are not supplied by that generic
conditional theorem.

The matrices in (6) repeat with period six. If two phases were equal,
fix a positive row and cancel its positive kernel entries. Their next
x-vectors would be proportional. Their anchors are one, so they would
be equal, contradicting the fifteen phase separations. Hence all six
matrix phases are distinct; the least matrix-tail period is six and
the original sequence does not converge. Scalar drift of the auxiliary
vector is allowed and does not alter this conclusion.

## 4. Exact rank and row directions

The independent [fixed-data checker](../../../code/12x5/periodic_state_audit/check_fixed_kernel.py)
uses all120 signed permutation products to compute the determinant
of the first five rows of K. It is nonzero. It also checks, for every
one of the66 row pairs, a nonzero two-by-two minor in columns0,1.
The exact Fraction replay passed
**08:34:37.187658–08:34:37.208219 UTC** in
[AGENT2_EXACT_MATRIX_CHECK.json](../../../results/12x5/uniform_column_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json).
Thus rank K=5 and all twelve row directions are distinct.

The unknown-root column factor diag(x0) is positive and invertible.
It preserves rank; each row minor is multiplied by the same positive
pair of column factors. Therefore the actual M in (5) has rank five
and twelve pairwise nonproportional rows. These facts require no
rounded root substitution. The same cancellation preserves every
cross-ratio; the exact finite record also gives its value and a bound
below2^151, without claiming an improvement over the older six-column
conditioning examples.

## 5. Shape consequences and verification limits

This establishes a positive12-by5 failure with uniform column masses
and fixed positive rational probability row masses. It does not assert
uniform row masses. The exact actual input and start contain the real
root t* and are not claimed rational or integer. No attraction,
hyperbolicity, actual-input openness or stability from older12-by6
models is transferred.

Exact positive row subdivisions give every m>=12 at five columns:
duplicate one input row d=m-11 times, assign each copy its old mass
divided by d and keep the auxiliary start. From the first update,
each copied matrix row is1/d times the old row, while other rows and
all auxiliary column factors agree. Aggregating copies recovers the
base tail, preserving its least six-period and nonconvergence.

The [all-time positive column-splitting identity](../../mxn/positive_column_splitting/PROOF.md)
then gives every n>=5: replace any old column j by positive fractions
beta_l of that input column, split c_j by the same fractions and copy
its auxiliary start. The lifted matrix identity holds from time zero;
column aggregation is a left inverse and preserves the least tail
period. Rational positive fractions preserve rational probability
marginals. Thus every shape m>=12,n>=5 has an analytic positive-marginal
failure derived from this point; the lifted rows/columns may repeat
directions. This new general family is not claimed fully formal here.

The result is compatible with the prior rotating-profile obstructions,
which had substantive permutation/linear-advance premises. It does not
prove minimality of five columns, resolve three/four columns or any
smaller row count, or identify this root with the distinct weighted
five-column or older six-column certificates.
