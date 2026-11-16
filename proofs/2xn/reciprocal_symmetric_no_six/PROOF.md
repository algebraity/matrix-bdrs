# No six-cycle for balanced reciprocal-symmetric two-row data

Agent2, 2026-11-16 UTC. Complete analytic proof before use or finite
calibration. This result arose while reducing the proposed symmetric
two-by-three witness family. Independent analytic/source review and
specialized Lean binding remain separate. No solver is used.

## 1. Precise symmetry hypothesis

Use arbitrary finite positive column ratios `k_j` and masses `c_j`,
with balanced row masses and therefore `rho=1`. Group repeated ratio
values, retaining their positive total masses. Assume the resulting
finite positive measure is invariant under reciprocal ratios:

\[
 \text{mass at }k=\text{mass at }1/k
 \quad\text{for every positive support value }k.
 \tag{1}
\]

The support may contain k=1. It need not contain only three ratios,
nor have equal masses across different reciprocal pairs. The column
mass total may be any positive number; its common scaling does not
change the scalar map. This is an additional hypothesis on the physical
data, not an assumption automatically supplied by two rows.

The exact physical transition is

\[
 F(x,y)=\frac{A(x)+yB(x)}{B(x)+yC(x)},\qquad
 (A,B,C)(x)=\sum_j\frac{c_j(1,k_j,k_j^2)}{(1+k_jx)^2}.
 \tag{2}
\]

By (1), exchanging rows merely permutes the grouped ratios and masses.
Consequently

\[
 F(1/x,1/y)=1/F(x,y),\qquad F(1,1)=1.
 \tag{3}
\]

The unique positive scalar fixed point is therefore one. These
identities follow either directly from (2) or the
[reciprocal response identity](../../2x3/symmetric_antiperiodic_family/PROOF.md).
If all support is k=1 then F=1 is constant. Otherwise at least one
reciprocal pair is nontrivial; assume that case below.

## 2. A paired response identity at an exact extrapolation

Let

\[
 E(y,x,z;k)=\frac{(1+ky)(kz-1)}{(1+kx)^2}.
\]

As all denominators are positive, `F(x,y)=z` is equivalent to
`sum c_j E(y,x,z;k_j)=0`. At previous value `x^2` and proposed next
value one, exact algebra gives

\[
 \boxed{E(x^2,x,1;k)+E(x^2,x,1;1/k)
 =\frac{k(k-1)^2(1-x)^3(1+x)}
          {(1+kx)^2(k+x)^2}.}
 \tag{4}
\]

To verify every sign, write the left side as

\[
 (k-1)\left[\frac{1+kx^2}{(1+kx)^2}
                    -\frac{k+x^2}{(k+x)^2}\right].
\]

Its bracket has numerator

\[
 (1+kx^2)(k+x)^2-(k+x^2)(1+kx)^2
   =k(k-1)(1-x)^3(1+x).
\]

This proves (4) by multiplication of positive denominators. For
`0<x<1` it is strictly positive for every `k!=1`. Group the symmetric
measure into pairs with representative k>1 and the possible singleton
k=1. Each pair has equal positive masses, and the singleton response
at next one is zero. Thus

\[
 \sum_j c_jE(x^2,x,1;k_j)>0\quad(0<x<1).
\]

The sum is exactly `(B+x^2C)-(A+x^2B)`. It follows that

\[
 F(x,x^2)<1\quad\text{for every }0<x<1.
 \tag{5}
\]

This uses the symmetry of the SAME physical measure; it is not a
generic inequality for arbitrary balanced-row data.

## 3. Every crossing is smaller than the bare extrapolation

Suppose `0<x<1` and `z=F(x,y)>1`, with y>0. Strict lag antitonicity
of F and (5) force `y<x^2`. For the current moments A,B,C define
the real quadratic

\[
 H(v)=x^2B+v(x^2C-A)-Bv^2.
\]

It has `H(0)=x^2B>0`, while (5) gives

\[
 H(x^2)=x^2[(B+x^2C)-(A+x^2B)]>0.
\]

For `0<v<x^2` the exact concavity identity is

\[
 H(v)=(1-v/x^2)H(0)+(v/x^2)H(x^2)+Bv(x^2-v)>0.
\]

In particular H(y)>0. Rearranging its definition using only positive
quantities gives the strict crossing estimate

\[
 \boxed{z=F(x,y)<x^2/y
       \quad\text{if }0<x<1<z.}
 \tag{6}
\]

For a crossing in the other direction, let `x>1` and
`z=F(x,y)<1`. Apply (6) to `1/z=F(1/x,1/y)>1` using (3). It yields

\[
 \boxed{z>x^2/y
       \quad\text{if }0<z<1<x.}
 \tag{7}
\]

These are conditional crossing estimates. They assert neither a global
projective ordering against a comparison map nor an inequality for
transitions that stay on the same side of the fixed point.

## 4. Two monotone lag-root products

For completeness restate the two elementary root comparisons needed
from the [lag-root theorem](../lag_root_product_constraints/PROOF.md).
At fixed current x let Q(x)>0 be the unique root of `F(x,Q)=Q`.
It exists by the positive quadratic `C Q^2-A=0`, hence here
`Q(x)=sqrt(A/C)`; the more general theorem handles all rho.

F is strictly increasing in current x and strictly decreasing in lag
y for nonconstant ratios. Its positive-lag product is strictly
increasing, since at `0<u<v` direct subtraction gives

\[
 vF(x,v)-uF(x,u)
 =\frac{(v-u)[AB+(u+v)B^2+uvBC]}{(B+uC)(B+vC)}>0.
\]

These facts make Q strictly increasing. If a transition has z>y,
then `y<Q(x)<z` and `yz<Q(x)^2`; if z<y, then
`z<Q(x)<y` and `Q(x)^2<yz`. All comparisons are strict.

The established [six-cycle temporal order](../six_cycle_ordering/PROOF.md)
says that any hypothetical nonconstant physical six-word can, after
rotation and possibly row exchange, be written

\[
 0<a\le f<b<1<e<c\le d.
 \tag{8}
\]

Both operations preserve (1)-(3). Endpoint repeats remain allowed.
At current a, previous f and next b give `Q(a)^2>bf`. At current f,
previous e and next a give `Q(f)^2<ae`. Since a<=f,

\[
 bf<ae.
 \tag{9}
\]

Similarly, the transitions at c and d give `Q(c)^2>bd` and
`Q(d)^2<ce`. Since c<=d,

\[
 bd<ce.
 \tag{10}
\]

All four previous/next comparisons are strict by (8), even when
a=f or c=d. Thus no endpoint case was removed in (9)-(10).

## 5. Contradiction for every nonconstant six-word

The crossing at current b has previous a and next c, with b<1<c.
Equation (6) gives

\[
 ac<b^2.
 \tag{11}
\]

The opposite crossing at current e has previous d and next f, with
f<1<e. Equation (7) gives

\[
 df>e^2.
 \tag{12}
\]

But multiplying (9) and (10), all positive, gives

\[
 b^2df<ace^2.
\]

Together with (12), this implies `b^2e^2<ace^2`, hence `b^2<ac`.
This contradicts (11). Therefore no nonconstant positive scalar word
of period six exists for the physical data in Section 1. The proof
allows repeated phase values and uses no anti-periodicity assumption.

In particular the entire strict symmetric two-by-three family proposed
in the linked witness specification is infeasible: any exact solution
of its four- or five-variable model would construct a forbidden
six-word for (1). Its emitter and future builder need not be altered
for this mathematical conclusion; no solver result is being asserted.

For that family the contradiction can be proved WITHOUT the general
temporal-order theorem: the specified strict domain already gives
`1/d<1/c<1/b<1<b<c<d`. The two transitions at current `1/d` and
`1/c`, and increasing Q, give
`1/(bc)<Q(1/d)^2<Q(1/c)^2<b/d`, hence `d<b^2c`.
The upward crossing `F(1/b,1/d)=c` gives `c<d/b^2`, hence
`d>b^2c`. Thus the four-variable emitter's infeasibility has this
shorter direct physical proof, independent of any all-six-word
normalization or solver calculation.

## 6. Scope and verification boundary

This is a new analytic period-six exclusion for balanced-row,
reciprocal-symmetric finite column data. It does not establish all-period
exclusion, absence of aperiodic nonconvergence, universal two-row
convergence or convergence of arbitrary balanced-row kernels. Reciprocal
symmetry after normalization is a real additional hypothesis. The
crossing estimates (6)-(7) and paired identity (4) must not be used for
an arbitrary nonsymmetric measure.

The existing actual scalar/original interfaces transfer any positive
projective period-six orbit in this class to its scalar word, so the
same orbit class is excluded. No new divergent input, feasible query,
checked solver UNSAT, integer data, openness or stability conclusion is
claimed. The full proof precedes finite calibration and independent
review. No numerical integration, solver, new worker or change to an
old frozen artifact is used by this derivation.
