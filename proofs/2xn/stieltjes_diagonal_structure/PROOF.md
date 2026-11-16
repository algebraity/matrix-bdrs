# The exact Stieltjes structure of every two-row recurrence

Agent 2. Derivative and Schwarzian identities independently audited
by Agent 4 during discovery. Full writeup recorded
**2026-11-16 02:40 UTC**; full Lean certification pending.
These are exact structural identities, not a global convergence claim.

## 1. The diagonal determines the whole second-order map

Normalize the positive two-row kernel to rows \((k_j)_j\) and
\((1)_j\), let \(c_j>0\), \(R=\sum_jc_j\), and let
\(\rho=r_1/r_2>0\). Set
\[
H(x)=\sum_j\frac{c_j}{1+k_jx},\quad
Q(x)=\sum_j\frac{c_jk_j}{1+k_jx},\quad
T(x)=\rho H(x)/Q(x),\qquad x>0.
\]
The exact two-row recurrence is
\[
F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)},\qquad
(A,B,C)=\sum_j\frac{c_j(1,k_j,k_j^2)}{(1+k_jx)^2}.
\tag{1}
\]
Here \(T(x)=F(x,x)\). Since \(H+xQ=R\),
\[
T(x)+\rho x=\frac{R\rho}{Q(x)}.
\tag{2}
\]
Thus the diagonal and \(\rho\) determine the entire recurrence,
without retaining the individual column parameters. Specifically,
write \(D=T+\rho x\); differentiation of (2), followed by
\(B=Q-xC\) and \(A=R-2xQ+x^2C\), gives
\[
A=\frac{R(T^2+\rho x^2T')}{D^2},\quad
B=\frac{R\rho(T-xT')}{D^2},\quad
C=\frac{R\rho(T'+\rho)}{D^2}.
\tag{3}
\]
Consequently
\[
F(x,y)=
\frac{T(x)^2+\rho x^2T'(x)+\rho y[T(x)-xT'(x)]}
{T(x)-xT'(x)+y[T'(x)+\rho]}.
\tag{4}
\]
The denominator in (4) is strictly positive by (3) and \(B,C>0\).
Direct subtraction and addition now yield the useful exact identities
\[
\frac{F(x,y)-T(x)}{F(x,y)+\rho x}
=T'(x)\frac{x-y}{T(x)+\rho y},
\tag{5}
\]
\[
F(x,y)+\rho x
=\frac{\tau(x)[T(x)+\rho y]}
{\tau(x)+\tau'(x)(y-x)},\qquad \tau(x)=T(x)+\rho x.
\tag{6}
\]
Identity (5), or equivalently (6), was also observed independently
by Agent 1. They identify precisely the allowed previous-state
dependence; it cannot be chosen independently of the diagonal map.

## 2. Explicit derivatives and nonnegative Schwarzian

Put \(u_j=k_j/(1+k_jx)\), and define
\[
C=\sum_jc_ju_j^2,\quad D_3=\sum_jc_ju_j^3,\quad
E_4=\sum_jc_ju_j^4,
\]
so \(Q=\sum_jc_ju_j\). From (2), using
\(Q'=-C,C'=-2D_3,D_3'=-3E_4\),
\[
T'=\rho\left(\frac{RC}{Q^2}-1\right),
\quad T''=\frac{2\rho R(C^2-QD_3)}{Q^3},
\tag{7}
\]
\[
T'''=\frac{6\rho R(Q^2E_4-2QCD_3+C^3)}{Q^4}.
\tag{8}
\]
The variance identity proves \(T'\ge0\). Cauchy's inequality
for vectors \((\sqrt{c_ju_j})_j\) and
\((\sqrt{c_ju_j^3})_j\) proves \(C^2\le QD_3\), hence
\(T''\le0\). The numerator in (8) is
\[
Q^2\sum_jc_ju_j^2(u_j-C/Q)^2\ge0.
\]
If at least two \(k_j\) differ, then the \(u_j\) differ,
all three inequalities are strict, and \(T'>0,T''<0,T'''>0\).
If all \(k_j\) agree, then \(T\) and \(F\) are constant.

For the nonconstant case define normalized moments
\(m_\ell=R^{-1}\sum_jc_ju_j^\ell\), including \(m_0=1\).
The Schwarzian derivative satisfies
\[
\mathcal S T:=\frac{T'''}{T'}-
\frac32\left(\frac{T''}{T'}\right)^2
=\frac{6}{(m_2-m_1^2)^2}
\det\begin{pmatrix}
1&m_1&m_2\\m_1&m_2&m_3\\m_2&m_3&m_4
\end{pmatrix}\ge0.
\tag{9}
\]
For completeness, substitute (7)--(8) and cancel the common
factors \(\rho\); the numerator before cancellation is
\[
(m_2-m_1^2)(m_1^2m_4-2m_1m_2m_3+m_2^3)
-(m_2^2-m_1m_3)^2,
\]
which equals \(m_1^2\) times the displayed determinant.
The determinant is a Gram determinant: with \(w_j=c_j/R\),
\[
\det=\sum_{i<j<\ell}w_iw_jw_\ell
(u_i-u_j)^2(u_i-u_\ell)^2(u_j-u_\ell)^2.
\tag{10}
\]
This follows from expanding the determinant of
\(\sum_jw_j(1,u_j,u_j^2)^T(1,u_j,u_j^2)\), or directly
by multilinearity and the Vandermonde determinant. It is positive
exactly when there are at least three distinct column ratios.
For exactly two distinct ratios \(T\) is nonconstant and its
Schwarzian is zero. The Schwarzian is undefined in the constant
case \(T'=0\), and no division by that quantity is made there.

## 3. A finite positive rational representation

Combine equal values among the reciprocal column ratios
\(s_j=1/k_j\), and list the distinct values as
\(0<s_1<\cdots<s_d\), with combined masses \(w_h>0\).
Then
\[
Q(x)=\sum_{h=1}^d\frac{w_h}{x+s_h},\qquad
\sum_hw_h=R.
\tag{11}
\]
For every interval \((-s_{h+1},-s_h)\), this rational function
is strictly decreasing because
\(Q'=-\sum_hw_h/(x+s_h)^2<0\). Its limits at the left
and right endpoints are respectively plus and minus infinity.
It has exactly one simple zero \(-t_h\) there, with
\(s_h<t_h<s_{h+1}\). These \(d-1\) zeros are all its
zeros: after clearing its \(d\) simple poles, the numerator
has degree \(d-1\), with positive leading coefficient \(R\).

By (2), the only poles of \(T\) are these simple zeros.
At each pole its residue is \(R\rho/Q'(-t_h)<0\).
At infinity, \(Q(x)=R/x-(\sum_hw_hs_h)/x^2+O(x^{-3})\),
so \(T\) has a finite limit. Partial fractions therefore give
\[
T(x)=a+\sum_{h=1}^{d-1}b_h\frac{x}{x+t_h},
\qquad
a=\frac{\rho R}{\sum_jc_jk_j}>0,\quad
b_h=-\frac{R\rho}{t_hQ'(-t_h)}>0.
\tag{12}
\]
The constant is fixed by evaluation at zero. When \(d=1\)
the sum is empty and \(T=a\). No unproved classification theorem
is used: (12) follows just from the simple zeros and rational
partial fractions above.

In particular, for every integer \(\ell\ge1\),
\[
(-1)^{\ell-1}T^{(\ell)}(x)
=\ell!\sum_h\frac{b_ht_h}{(x+t_h)^{\ell+1}}\ge0,
\tag{13}
\]
strictly when the sum is nonempty. Also
\(T-xT'=a+\sum_hb_hx^2/(x+t_h)^2>0\).
Concavity of \(\tau=T+\rho x\) gives from (6)
\[
0<F(x,y)+\rho x
\le\frac{\tau(x)[T(x)+\rho y]}{\tau(y)},
\tag{14}
\]
with strict inequality for \(x\ne y\) if the ratios are not
all equal. This is an exact tangent-concavity constraint on the
two-step map, additional to the generic order conditions.

## 4. Converse: this representation characterizes the finite class

Conversely, start with arbitrary \(\rho,R,a>0\) and any finite
sum
\[
T(x)=a+\sum_{h=1}^Nb_hx/(x+t_h),\qquad b_h,t_h>0,
\tag{15}
\]
combining repeated \(t_h\) so they are distinct. Let
\(\tau=T+\rho x\). Away from its negative poles,
\[
\tau'(x)=\rho+\sum_hb_ht_h/(x+t_h)^2>0.
\]
At a pole the residue is \(-b_ht_h<0\). Thus \(\tau\)
goes from minus infinity to plus infinity on every interval
between consecutive poles. It does the same on the left exterior
interval, since \(\tau(x)\sim\rho x\) at minus infinity.
On the right exterior interval its limit at the pole is minus
infinity, while \(\tau(0)=a>0\), so its unique zero there
lies strictly below zero. There are exactly \(N+1\) simple
negative zeros \(-s_j\): these account for the full degree
\(N+1\) of its numerator. If \(N=0\), the sole zero is
\(-a/\rho<0\), giving the same conclusion directly.

Define \(Q=R\rho/\tau\). At every zero \(-s_j\) of
\(\tau\) its residue is
\(c_j=R\rho/\tau'(-s_j)>0\). It has no other poles and
tends to zero at infinity, so its partial-fraction expansion is
\[
Q(x)=\sum_{j=1}^{N+1}\frac{c_j}{x+s_j},\qquad
\sum_jc_j=R,
\tag{16}
\]
the last identity following from \(Q(x)\sim R/x\).
Set \(k_j=1/s_j>0\). Then (16) is exactly
\(\sum_jc_jk_j/(1+k_jx)\), and (2) implies that the
ordinary diagonal map of this positive two-row kernel is the
prescribed \(T\). Its full scalar recurrence is precisely (4).
The row masses can be chosen as
\(r_1=R\rho/(1+\rho),r_2=R/(1+\rho)\).

Therefore the full finite two-row recurrence class is equivalently
parameterized by positive bounded rational maps of form (15),
together with (4). Both the diagonal and its allowed dependence
on the previous state are constrained. This characterization
does not establish convergence, exclude all period-six orbits,
or construct a nonconverging Sinkhorn instance.

## 5. Two positive semidefinite kernels at arbitrary positive knots

Agent 1 and Agent 2 independently observed the first kernel from
(12); Agent 1 supplied the second. These are exact necessary
conditions on candidate cycles, added **2026-11-16 02:45 UTC**.

For arbitrary positive knots \(x_1,\ldots,x_p\), define the
continuous divided differences
\[
L_{ij}=\begin{cases}
\dfrac{T(x_i)-T(x_j)}{x_i-x_j},&x_i\ne x_j,\\
T'(x_i),&x_i=x_j,
\end{cases}
\]
and
\[
M_{ij}=\begin{cases}
\dfrac{T(x_i)/x_i-T(x_j)/x_j}{x_j-x_i},&x_i\ne x_j,\\
\dfrac{T(x_i)-x_iT'(x_i)}{x_i^2},&x_i=x_j.
\end{cases}
\]
The positive partial fractions give the exact Gram identities
\[
L_{ij}=\sum_h\frac{b_ht_h}{(x_i+t_h)(x_j+t_h)},\qquad
M_{ij}=\frac{a}{x_ix_j}+
\sum_h\frac{b_h}{(x_i+t_h)(x_j+t_h)}.
\tag{17}
\]
For all real coefficients \(\lambda_1,\ldots,\lambda_p\),
\[
\sum_{ij}\lambda_iL_{ij}\lambda_j
=\sum_hb_ht_h\left(\sum_i\frac{\lambda_i}{x_i+t_h}\right)^2
\ge0,
\]
\[
\sum_{ij}\lambda_iM_{ij}\lambda_j
=a\left(\sum_i\frac{\lambda_i}{x_i}\right)^2+
\sum_hb_h\left(\sum_i\frac{\lambda_i}{x_i+t_h}\right)^2
\ge0.
\tag{18}
\]
Thus both matrices are positive semidefinite, even when some knots
coincide or the original column ratios repeat. Their ranks are at
most \(N\) and \(N+1\), respectively, when (15) has \(N\)
terms. No matrix-monotonicity theorem is being imported.

In particular every pair of distinct positive knots obeys
\[
[T(x_i)-T(x_j)]^2
\le T'(x_i)T'(x_j)(x_i-x_j)^2,
\tag{19}
\]
\[
\left[\frac{T(x_i)}{x_i}-\frac{T(x_j)}{x_j}\right]^2
\le
\frac{[T(x_i)-x_iT'(x_i)][T(x_j)-x_jT'(x_j)]}
{x_i^2x_j^2}(x_i-x_j)^2.
\tag{20}
\]
These are the nonnegative two-by-two principal determinants of
(17); all larger principal determinants must also be nonnegative.

Finally, at each phase of a scalar cycle write
\(x=x_i,y=x_{i-1},w=x_{i+1}\). Equation (5) is equivalently
the division-free exact polynomial identity
\[
(x-y)(\rho x+w)T'(x)
=(w-T(x))(T(x)+\rho y).
\tag{21}
\]
When \(x\ne y\), it prescribes the diagonal derivative as
\[
T'(x)=\frac{[w-T(x)][T(x)+\rho y]}
{(x-y)(\rho x+w)}.
\]
At repeated adjacent states (21) remains valid without division.
Together with \(T>0,T'\ge0\), its monotonicity and
concavity, (17)--(21) supply exact finite constraints on every
candidate cycle. No assertion is made that any fixed finite list
of these constraints suffices for a matrix realization or rules
out all period-six candidates.

## 6. Direct finite-sum proofs of both kernels without partial fractions

Agent 3 supplied this shorter route for formalization, recorded
**2026-11-16 02:54 UTC**. It proves the PSD constraints for the
actual matrix directly, without requiring Section 3's interlacing.

For each original column let \(s_j=1/k_j>0\), and at positive
knots \(x_i\) write
\[
Q_i=\sum_j\frac{c_j}{x_i+s_j}>0,\qquad A_i=x_iQ_i>0,
\qquad R=\sum_jc_j>0.
\]
Since \(T(x_i)=\rho R/Q_i-\rho x_i\), its continuous
divided-difference kernel is exactly
\[
L_{ih}=\frac{\rho R}{Q_iQ_h}
\sum_j\frac{c_j}{(x_i+s_j)(x_h+s_j)}-\rho.
\tag{22}
\]
For unequal knots this follows from subtracting the two reciprocals
\(1/Q_i,1/Q_h\); at equal knots it follows by differentiating
\(T=\rho R/Q-\rho x\), so (22) includes repeated knots.

For arbitrary real \(v_i\), put
\(u_j=\sum_i v_i/[Q_i(x_i+s_j)]\). Interchanging the
finite sums gives \(\sum_jc_ju_j=\sum_iv_i\), and hence
\[
\sum_{ih}v_iL_{ih}v_h
=\rho\left[R\sum_jc_ju_j^2-
\left(\sum_jc_ju_j\right)^2\right]\ge0.
\tag{23}
\]
The last inequality is the elementary weighted variance identity,
equivalently a nonnegative sum of weighted squared differences.

Also \(T(x)/x=\rho R/[xQ(x)]-\rho\), and
\[
\frac{x_h}{x_h+s_j}-\frac{x_i}{x_i+s_j}
=\frac{(x_h-x_i)s_j}{(x_i+s_j)(x_h+s_j)}.
\]
It follows that the second continuous kernel is
\[
M_{ih}=\frac{\rho R}{A_iA_h}
\sum_j\frac{c_js_j}{(x_i+s_j)(x_h+s_j)}.
\tag{24}
\]
The derivative of \(x/(x+s_j)\) proves the same equality
when the knots coincide. Thus
\[
\sum_{ih}v_iM_{ih}v_h
=\rho R\sum_jc_js_j
\left(\sum_i\frac{v_i}{A_i(x_i+s_j)}\right)^2\ge0.
\tag{25}
\]
Equations (22)--(25) provide direct formalization primitives for
both actual-matrix PSD conditions. They retain every positive
original column and do not assume the existence of the partial
fraction representation as an unproved premise. As before, these
are necessary interpolation constraints, with no claimed finite
criterion sufficient for realization.
