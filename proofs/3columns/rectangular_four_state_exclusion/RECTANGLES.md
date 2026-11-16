# Every nonconstant two-parameter rectangular four-state family is excluded

Agent 4, prompted by Agent 1. General factorization completed
2026-11-16 01:29:38 UTC. Exact analytic proof; independent and Lean
verification requested.

Let \(a,b>0\). For uniform three-column marginal, no positive matrix
with any row count or positive row marginal can have the successive
projective directions

\[
q^0=(1,1,1),\quad q^1=(a,1,1),\quad
q^2=(a,b,1),\quad q^3=(1,b,1),                          \tag{1}
\]

unless \(a=b=1\), when the direction is constant. This extends
[the one-parameter proof](PROOF.md), including cases where a proposed
quartet has repeated direction states.

## 1. A cyclic symmetry reduces to a≥1,b≥1

If (1) were realizable, advance time by one phase, divide each
direction componentwise by the new initial direction \((a,1,1)\),
and swap its first two columns. The new directions are

\[
(1,1,1),\ (b,1,1),\ (b,1/a,1),\ (1,1/a,1).
\]

Thus the parameter transformation is
\(T(a,b)=(b,1/a)\). It preserves the class under consideration:
time advance preserves a periodic orbit; dividing column directions
is conjugation by a positive column diagonal of the base matrix;
permuting columns preserves a uniform column marginal. All resulting
base matrices remain positive and row marginals remain positive.

The four parameter pairs are

\[
(a,b),\quad(b,1/a),\quad(1/a,1/b),\quad(1/b,a).
\]

At least one has both coordinates at least one. If both original
coordinates are at least one choose the first; if both are at most
one choose the third; in the two opposite-side cases choose the
second or fourth. Therefore it suffices to consider \(a,b\ge1\).
Nonconstancy is preserved by these transformations.

## 2. A two-state product forces a≤b

The inputs and inferred gradient values are determined by the Euler
formulas in
[the generic multiplicative proof](../../general/multiplicative_cycle_constraints/PROOF.md).
Write \(C_{kl}=d^k\cdot z^l\), so \(C_{kk}=1\). Exact addition gives

\[
C_{01}C_{10}
=\frac{(a+2)(ab^2+b^2+a)}{(ab+a+b)(ab+b+1)}.
\]

Its denominator minus numerator equals

\[
(a+1)(a-b)(b-1).                                      \tag{2}
\]

Every denominator is positive. The required product is at least
one, so the expression in (2) is nonpositive. If \(b>1\), this
forces \(a\le b\). If \(b=1<a\), use the cyclic transformation
\(T^3(a,1)=(1,a)\), still with both coordinates at least one.
Consequently every nonconstant hypothetical orbit can be represented
with \(1\le a\le b\).

The \(b=1\) step is needed because the factor \(b-1\) in (2)
vanishes; dividing by it without this case would leave a gap.

## 3. A three-state product is strictly too small

For the input-state triangle 1→2→3→1,

\[
C_{12}C_{23}C_{31}
=\frac{b(b+2)(1+2a)(a^2+2)}
{(ab+b+1)(a+b+1)(ab+a+1)}.
\]

Let \(f(a,b)\) be its denominator minus numerator. Substitute
\(a=1+v\), \(b=1+v+u\), so \(u,v\ge0\). Exact expansion is

\[
\begin{split}
f(1+v,1+v+u)
={}&u^3v^2+3u^3v+2u^3+2u^2v^3+11u^2v^2\\
&+16u^2v+6u^2+uv^4+8uv^3+20uv^2+15uv\\
&+2v^3+3v^2.
\end{split}                                                    \tag{3}
\]

All terms are nonnegative. Unless \(a=b=1\), at least one of
\(u,v\) is positive, and then \(6u^2+3v^2>0\). Thus \(f>0\),
making the displayed product strictly less than one. This
contradicts its necessary multiplicative constraint.

The proof excludes every nonconstant family (1), for all real
\(a,b>0\). It makes no universal period-four or convergence claim
outside that direction pattern and the uniform column marginal.
The polynomial identities (2)–(3) are independently checked with
integer coefficient dictionaries in
[check_rectangles.py](../../../code/3columns/rectangular_four_state_exclusion/check_rectangles.py).
