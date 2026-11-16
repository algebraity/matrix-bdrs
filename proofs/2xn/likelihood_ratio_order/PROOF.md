# A polynomial likelihood-ratio order for two-row phase inputs

Agent2, 2026-11-16 UTC. Complete analytic derivation before use.
Independent review and specialized Lean binding remain pending.
This is a necessary phase-order test, not an all-period exclusion
or global two-row convergence theorem. No query was modified.

## 1. Actual scalar responses and a quadratic

For arbitrary positive finite column ratios k_j, positive masses c_j
and rho>0, the exact [two-row map](../row_ratio_reduction/PROOF.md) is

\[
F(x,y)=\rho\frac{\sum_jc_jW_{x,y}(k_j)}
                         {\sum_jc_jk_jW_{x,y}(k_j)},
\qquad W_{x,y}(k)=\frac{1+ky}{(1+kx)^2}.
\tag{1}
\]

All inputs x,y are positive, and all sums and denominators in (1)
are strictly positive. Compare (x,y) with another positive pair
(u,v), and write

\[
\begin{aligned}
A_0&=(y-v)-2(x-u),\\
A_1&=(y-v)(x+u)-2(x-u)(y+v),\\
A_2&=(y-v)xu-2(x-u)yv,\qquad Q(k)=A_0+A_1k+A_2k^2.
\end{aligned}
\tag{2}
\]

The positive weight likelihood ratio is

\[
R(k)=\frac{W_{x,y}(k)}{W_{u,v}(k)}
=\frac{1+ky}{1+kv}\left(\frac{1+ku}{1+kx}\right)^2.
\]

Direct differentiation, using only positive denominators, gives

\[
\frac{R'(k)}{R(k)}
=\frac{y-v}{(1+ky)(1+kv)}-
  \frac{2(x-u)}{(1+kx)(1+ku)}
=\frac{Q(k)}{(1+ky)(1+kv)(1+kx)(1+ku)}.
\tag{3}
\]

Thus Q<=0 on k>0 makes R nonincreasing there. If Q is not the
zero polynomial, R is strictly decreasing: a nonzero quadratic
cannot vanish on an interval, and its otherwise nonpositive
derivative is strictly negative on a nonempty open subinterval of
every interval. Integrating gives the strict decrease. One can
verify the polynomial fact by evaluating at three distinct points
and solving for its three coefficients.

## 2. The exact polynomial guard

A real quadratic Q is nonpositive on every k>0 if and only if

\[
\boxed{\quad A_0\le0,\quad A_2\le0,\quad
(A_1\le0\ \text{or}\ A_1^2\le4A_0A_2).\quad}
\tag{4}
\]

For sufficiency, if A_1<=0 all three monomial contributions are
nonpositive. Otherwise A_1>0 and (4) force A_2<0. Completing
the square gives

\[
Q(k)=A_2\left(k+\frac{A_1}{2A_2}\right)^2+
           \frac{4A_0A_2-A_1^2}{4A_2}\le0.
\]

For necessity, the limits at zero and infinity give A_0<=0 and
A_2<=0. If A_1>0, then A_2 cannot be zero because Q would
eventually be positive. Its maximum at the positive point
k=-A_1/(2A_2) must be nonpositive. Multiplication by the negative
number 4A_2 gives A_1^2<=4A_0A_2. This proves (4), including
all zero-coefficient boundary cases.

The simpler sufficient guard A_0,A_1,A_2<=0 is sometimes useful,
but (4) also permits a positive middle coefficient. For example,

    (x,y)=(1,1/4), (u,v)=(4,49/4)

gives (A_0,A_1,A_2)=(-6,15,-237/8) and
A_1^2=225<711=4A_0A_2. Thus this test can resolve inputs in
which current and previous states favor opposite output orders.

## 3. Positive finite covariance transfers the order to F

Put W^A_j=W_{x,y}(k_j), W^B_j=W_{u,v}(k_j), and define
N_A=sum c_j W^A_j, D_A=sum c_j k_j W^A_j, with N_B,D_B
defined similarly. Expanding the two products and combining
unordered pairs gives the exact identity

\[
N_A D_B-N_B D_A
=\sum_{i<j}c_ic_j(k_j-k_i)
      (W^A_iW^B_j-W^A_jW^B_i).
\tag{5}
\]

No order on the column indices is needed: since R is
nonincreasing, every summand is nonnegative whether k_i<=k_j
or k_j<=k_i. For example, if k_i<k_j, then R(k_i)>=R(k_j)
and the bracket is nonnegative. The two signs reverse together
in the other case. Therefore (4) implies

\[
\boxed{\quad F(x,y)\ge F(u,v).\quad}
\tag{6}
\]

If Q is nonzero and at least two column ratios differ, strict
decrease of R makes at least one term of (5) strictly positive.
Hence the inequality in (6) is then strict. If Q is identically
zero, (3) makes R constant and its limit at k=0 is one, so both
weight functions and responses are identical. If all column
ratios agree, F is the constant rho/k and no strict output
comparison is asserted.

## 4. Necessary constraints on cyclic words

For an actual positive scalar cyclic word, choose any two phases,
substitute their current and previous states into (2), and their
next states into (6). Whenever one next state is strictly smaller
than the other, guard (4) must fail. This is a condition solely
on the temporal states: the column masses, rho and the unknown
positive column ratios have canceled. If the word is nonconstant,
the existing constant-ratio case excludes an all-equal k support,
so the strict comparison also applies whenever Q is nonzero.

In particular A_0,A_1,A_2<=0 are incompatible with the opposite
strict next-state order. The exact guard (4) is stronger than
those three coefficient signs. Its largest polynomial degree in
the temporal states is four, since A_1^2 and A_0A_2 both have
degree four. It requires no derivative variables, root, logarithm,
square root or positive mass floor.

Common positive rescaling of x,y,u,v multiplies A_i by the
positive factor lambda^(i+1), and both sides of the discriminant
test by lambda^4. Thus the guard is unchanged by the documented
minimum-state scaling. It applies directly to the actual matrix
class through the fully proved scalar reduction. The constructive
positive Stieltjes converse gives its analytic transfer to the
Stieltjes periodic-search family; that combined specialized formal
binding is not asserted here.

## 5. Scope and verification

This is a total-positivity comparison of two positive reweightings
of the same finite column measure. It supplies conditional phase
ordering, not feasibility of any remaining word. No cyclic word,
kernel, nonconvergence or exclusion of all periods is constructed.
No solver benefit is inferred from this derivation. These guards
must receive the required independent review/formal binding before
being used as certified production assertions.

The [standalone checker](../../../code/2xn/likelihood_ratio_order/check.py)
reconstructs the finite covariance identity, quadratic derivatives
and exact output orders on rational fixtures, including constant
supports, equal input pairs and the positive-middle-coefficient
case. Finite calibration supplements the universal proof above.
