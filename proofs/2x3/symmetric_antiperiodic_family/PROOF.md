# A small sufficient symmetric two-by-three six-cycle family

Agent2, 2026-11-16 UTC. Complete derivation before any query or finite
calibration. The coordinator supplied the outer/middle mass ratio and
independently checked the reciprocal-pair moment compression. This is a
conditional physical-witness family, not a feasible point or a complete
search over all two-row profiles. The coordinator owns any query builder
and solver process. No existing source or input is changed.

## 1. A positive symmetric physical model

For parameters `M>1` and `eta>0`, take column ratios and probability
masses

\[
 k=(1/M,1,M),\qquad
 c=(\eta,1,\eta)/(1+2\eta),\qquad
 r=(1/2,1/2),\quad\rho=1.
 \tag{1}
\]

Let `K_0j=k_j`, `K_1j=1`. Every physical entry and marginal is strictly
positive, and both marginal totals are one. The actual scalar map is

\[
 F(x,y)=\frac{\sum_j c_j(1+k_jy)/(1+k_jx)^2}
              {\sum_j c_jk_j(1+k_jy)/(1+k_jx)^2}.
 \tag{2}
\]

Its diagonal fixed point is exactly one. At `x=y=1`, reciprocal outer
ratios with equal masses contribute complementary fractions to the
numerator and denominator, and the middle ratio contributes equally.
Both sums are therefore `1/2`. Uniqueness is the previously proved
physical scalar fixed-point property.

The reciprocal ratio multiset and its masses coincide with the
original multiset. The exact row-exchange identity consequently gives

\[
 F(1/x,1/y)=1/F(x,y)\quad(x,y>0)
 \tag{3}
\]

for this SAME physical model. For a direct check, define the actual
response

\[
 E(y,x,z;k)=\frac{(1+ky)(kz-1)}{(1+kx)^2}.
\]

Positive denominators in (2) give `F(x,y)=z` if and only if
`sum c_j E(y,x,z;k_j)=0`. Exact substitution shows

\[
 E(1/y,1/x,1/z;1/k)=-\frac{x^2}{yz}E(y,x,z;k).
 \tag{4}
\]

Summing (4) and swapping the two outer columns proves (3).

## 2. Six phases from exactly three equations

For `1<b<c<d`, prescribe the word in TEMPORAL order

\[
 X=(1/d,1/b,c,d,b,1/c).
 \tag{5}
\]

It satisfies `X_(i+3)=1/X_i` modulo six. All six values are distinct;
their increasing order is `1/d<1/c<1/b<1<b<c<d`. In particular the
balanced fixed point lies strictly between the word's second and fifth
entries, as required by the known six-word order.

The following three equations are equivalent to all six phase
equations for (5):

\[
 F(1/d,1/c)=1/b,\qquad
 F(1/b,1/d)=c,\qquad
 F(c,1/b)=d.
 \tag{6}
\]

Indeed (3) supplies respectively `F(d,c)=b`, `F(b,d)=1/c`, and
`F(1/c,b)=1/d`. These are exactly the three missing transitions, with
the correct previous/current/next order. No trajectory reversal is
being used. Conversely six phase equations obviously include (6).

Every value of (2) lies strictly between `1/M` and `M`: its reciprocal
is the weighted mean of k with positive weights
`c_j(1+k_jy)/(1+k_jx)^2`, and both extreme ratios carry positive mass.
Thus (6) forces `d<M`. We may use the strict domain

\[
 1<b<c<d<M,\qquad\eta>0.
 \tag{7}
\]

This is necessary and discards no feasible point of this prescribed
family. It is not a bound on all positive original two-row inputs.

## 3. Positive denominator clearing, linear in eta

The common mass factor `1/(1+2eta)` cancels from every response
equation. Each reduced phase equation has the form

\[
 E_{mid,i}+\eta(E_{low,i}+E_{high,i})=0.
 \tag{8}
\]

The actual response components equal a COMMON positive factor times
the following numerator/denominator pairs. In each cell the displayed
denominator is already squared.

| phase | low numerator; denominator | middle numerator; denominator | high numerator; denominator |
|---|---|---|---|
| 0 | `(Mc+1)(1-Mb)`; `(Md+1)^2` | `(c+1)(1-b)`; `(d+1)^2` | `(c+M)(M-b)`; `(d+M)^2` |
| 1 | `(Md+1)(c-M)`; `(Mb+1)^2` | `(d+1)(c-1)`; `(b+1)^2` | `(d+M)(Mc-1)`; `(b+M)^2` |
| 2 | `(Mb+1)(d-M)`; `(M+c)^2` | `(b+1)(d-1)`; `(c+1)^2` | `(b+M)(Md-1)`; `(Mc+1)^2` |

The omitted common factors are, respectively, `d^2/(bc)`, `b^2/d`,
and `1/b`. They are strictly positive on (7). The table follows by
substituting the three triples `(previous,current,next)` from (6)
into E and cancelling only these factors.

For phase i write its three numerators as `l_i,m_i,h_i`, and its
three positive squared denominators as `L_i,U_i,H_i`. Define the
factored polynomial expressions

\[
 g_i=m_i L_iH_i,\qquad
 p_i=l_i U_iH_i+h_i L_iU_i.
 \tag{9}
\]

Multiplying (8) by `L_i U_i H_i>0` gives exactly

\[
 g_i+\eta p_i=0\quad(i=0,1,2).
 \tag{10}
\]

There is no remaining rational denominator or sign-dependent clearing.
The table and (9), rather than a large expanded coefficient list, are
the proposed polynomial emitter specification.

## 4. Lossless elimination of the positive mass ratio

On (7), `g_0<0` because its middle numerator is `(c+1)(1-b)<0`.
Thus (10) and `eta>0` imply `p_0>0` and uniquely determine

\[
 \eta=-g_0/p_0>0.
 \tag{11}
\]

Substituting in the other two equations proves an EXACT equivalence
between (7), (10) and the four-variable model

\[
 1<b<c<d<M,\quad p_0>0,\quad
 g_1p_0-g_0p_1=0,\quad g_2p_0-g_0p_2=0.
 \tag{12}
\]

For the reverse implication define eta by (11); positivity and all
three equations in (10) then follow by multiplication by `p_0>0`.
No zero-denominator or zero-mass branch is discarded: `g_0` is
strictly negative throughout the stated domain. Also `g_1,g_2>0`,
so feasibility automatically gives `p_1,p_2<0`; those signs need not
be added as new assumptions.

The [lag-root product constraints](../../2xn/lag_root_product_constraints/PROOF.md)
reduce within (5) to the single extra necessary cut

\[
 d<b^2c.
 \tag{13}
\]

Specifically the first two general cuts both reduce to (13); the
third reduces to `c<d`, and the other two already follow from (7).
The older opposite product `d<bc^2` is weaker than (13), since b<c.
Including (13) preserves equivalence to feasible actual words in this
family. It is optional for the sufficient witness implication: any
positive solution of (12) already gives all six physical transitions.

## 5. Optional reciprocal-pair parameter compression

One may instead use `T=M+1/M>2`. Put `P=1+Tx+x^2`. The sum of the
two outer-column moment terms is exactly

\[
 A_{pair}=\frac{2+2Tx+(T^2-2)x^2}{P^2},\quad
 B_{pair}=\frac{T+4x+Tx^2}{P^2},\quad
 C_{pair}=\frac{T^2-2+2Tx+2x^2}{P^2}.
 \tag{14}
\]

The unnormalized complete moments are the middle contribution
`(1,1,1)/(1+x)^2` plus eta times (14). Multiplying by their common
positive denominator gives another polynomial emitter without M.

For a current `x=U/V`, with U,V positive, let

\[
\begin{aligned}
 P_h&=V^2+TUV+U^2,\
 A_h&=2V^2+2TUV+(T^2-2)U^2,\
 B_h&=TV^2+4UV+TU^2,\
 C_h&=(T^2-2)V^2+2TUV+2U^2.
\end{aligned}
\]

For previous `Y/R` and next `Z/S`, all denominators positive, the
cleared phase equation is `g+eta p=0`, where

\[
 g=(Y+R)(Z-S)P_h^2,\qquad
 p=(U+V)^2[C_hYZ+B_h(ZR-YS)-A_hRS].
 \tag{15}
\]

Use `(U,V;Y,R;Z,S)=(1,d;1,c;1,b)`, `(1,b;1,d;c,1)` and
`(c,1;1,b;d,1)` for the three phases. Again `g_0<0`, so exactly the
same elimination in Section 4 applies.

The direct and compressed parameterizations have the same real
coverage within this family. For T>2 there is a unique M>1 solving
`M^2-TM+1=0`. Since `M+1/M` strictly increases on `(1,infinity)`,
`M>d>1` is equivalent to the polynomial condition

\[
 Td>d^2+1.
 \tag{16}
\]

Thus (12) may instead be emitted in four variables T,b,c,d using
(15), T>2, (16), and the same optional cut (13). Recovering M from
T may require a positive algebraic square root; no rational physical
data claim is made for a rational compressed tuple. A future builder
must choose and record which of these two equivalent encodings it uses.

## 6. A feasible tuple would be a valid original counterexample

Assume one of the equivalent strict models is feasible. Recover eta
and M as above, and form (1). For any scalar a>0 let

\[
 q_j(a)=c_j/(1+k_j a).
\]

Use the valid positive original matrix and auxiliary start

\[
 X^{(0)}_{ij}=K_{ij}q_j(1/b),\qquad
 v^{(0)}_j=q_j(1/b)/q_j(1/d).
 \tag{17}
\]

The [actual scalar realization](../../2xn/scalar_cycle_realization/PROOF.md)
binds the periodic scalar history starting at `(1/d,1/b)` to every
original update, allowing its positive common scaling factors.
One can also see the resulting matrices directly. For a transition
from previous y and current x, set
`a_i=r_i/[K(q(x)^2/q(y))]_i`. Their ratio is `a_0/a_1=F(x,y)=z`.
The column update then gives the actual output matrix

\[
 \mathcal B(z)_{0j}=c_j\frac{k_jz}{1+k_jz},\qquad
 \mathcal B(z)_{1j}=c_j\frac1{1+k_jz}.
 \tag{18}
\]

All common positive factors cancel. This holds at every subsequent
step by the same scalar/profile identities. The first output is
`B(c)`, followed by `B(d)`, `B(b)`, `B(1/c)`, `B(1/d)`, `B(1/b)`,
and repetition. Each first-row entry of B(z) strictly increases in z.
Therefore the six matrices are distinct, the matrix tail has least
period six, and the actual original matrix sequence cannot converge.

The initial matrix itself need not be one of those six tail phases.
No claim of period-six equality beginning at update zero is needed.
The physical input has rank two and three distinct column directions,
because its column ratios are `1/M,1,M` and positive column scaling
preserves them. All statements here are conditional on exact feasibility;
no feasible tuple or periodic matrix has been found by this derivation.

## 7. Emitter and verification scope

The [pure polynomial emitter proposal](../../../code/2x3/symmetric_antiperiodic_family/polynomials.py)
implements only the factored arithmetic in (9) or (15). It builds no
solver, asserts no query and launches no process. A separate coordinator-
owned builder would bind its chosen variable domain, both eliminants,
the strict sign `p_0>0` and any explicitly chosen necessary cut.

An exact candidate must be checked against the actual rational phase
equations and (17)-(18), with positive masses and denominators. SAT
from this family is still an unverified candidate until that independent
physical/original binding passes. UNSAT requires its own checked proof
and would concern only this symmetric, balanced-row, reciprocal-word
family. Neither outcome would by itself classify arbitrary two-row data
or aperiodic trajectories. No general completeness, rational density,
stability, openness or solver result is asserted here.
