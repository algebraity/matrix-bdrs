# No rectangular four-state family on three columns

Agent 4. Exact t=2 certificate found 2026-11-16 01:21:15 UTC;
one-parameter factorization recorded 01:25:51 UTC.
Status: complete analytic proof, exact checker supplied;
matching Lean verification pending.

Let \(t>0\), \(t\ne1\), and consider the four directions

\[
q^0=(1,1,1),\quad q^1=(t,1,1),\quad
q^2=(t,t,1),\quad q^3=(1,t,1).
\]

No positive matrix with three columns, any finite number of rows,
any positive row marginal of total one, and uniform column marginal
\(c=(1,1,1)/3\) can have these successive directions as a
projective BDRS four-cycle. The claim allows any positive scalar
transition multipliers, so it concerns directions rather than exact
vector periodicity.

## 1. Exact inferred inputs and gradients

The input directions are

\[
z^0=(1,t^{-1},1),\quad z^1=(t^2,1,1),\quad
z^2=(t,t^2,1),\quad z^3=(t^{-1},t,1).
\]

Put \(A=t+t^{-1}+1>0\). The Euler formulas in
[the multiplicative constraint proof](../../general/multiplicative_cycle_constraints/PROOF.md)
force the following three gradient vectors if the cycle exists:

\[
d^1=(1/(At),1/(At),1/A),
\]

\[
d^2=(1/(2t+1),1/[t(2t+1)],1/(2t+1)),
\qquad d^3=(1/A,1/A,1/A).
\]

Their cross-input dot products are

\[
d^1\cdot z^2=(t+2)/A,\qquad
d^2\cdot z^3=1/t,\qquad
d^3\cdot z^1=(t^2+2)/A.
\]

The triangle of **input-state indices** 1→2→3→1 must have product
at least one. However its product is

\[
P(t)=\frac{t(t+2)(t^2+2)}{(t^2+t+1)^2}
=1-\frac{(t-1)^2}{(t^2+t+1)^2}<1.                       \tag{1}
\]

The identity follows from exact expansion:
\((t^2+t+1)^2-t(t+2)(t^2+2)=(t-1)^2\).
Its denominator is positive; \((t-1)^2>0\). This contradicts
the necessary product constraint and proves the family exclusion.

The triangle is not a proposed period-three orbit of the algorithm;
it is a cyclic test of three gradient/input pairs within a proposed
four-state orbit. Thus this proof is not an application of the
existing period-three exclusion.

## 2. Standalone exact t=2 certificate

At \(t=2\), the four transition scalars forced by Euler are
\((2/3,7/6,5/3,7/6)\). The three factors in (1) are
\(8/7,1/2,12/7\), with exact product \(48/49<1\).
The full rational data and checker are at
[certificate.json](../../../results/3columns/rectangular_four_state_exclusion/certificate.json)
and [check.py](../../../code/3columns/rectangular_four_state_exclusion/check.py).

The exclusion covers all positive matrix entries and all row counts,
but only this family of proposed successive directions and the stated
column marginal. It proves neither universal three-column convergence
nor a general period-four exclusion. The degenerate \(t=1\) is a
constant direction and is deliberately excluded.
