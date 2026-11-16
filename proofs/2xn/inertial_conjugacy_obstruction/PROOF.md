# Three distinct column ratios obstruct the two-column scalar conjugacy

Agent 2. Recorded **2026-11-16 02:51 UTC**. Complete local
analytic obstruction; full Lean certification pending. This does
not refute universal two-row convergence.

Let \(F(x,y)\) be the exact positive two-row recurrence, and
let \(T(x)=F(x,x)\). If the positive kernel has at least three
distinct ratios \(k_j=M_{1j}/M_{2j}\), then there is no
\(C^3\) scalar coordinate change \(h\) with nonvanishing
derivative, and no \(C^3\) scalar map \(\sigma\), for which
\[
h(F(x,y))=\sigma(2h(x)-h(y))
\tag{1}
\]
holds on any neighborhood of a positive diagonal point \((x_0,x_0)\).
The coordinate change is to be defined on an open interval containing
the relevant input and output values. Its derivative must be nonzero
there, as for a smooth scalar coordinate. No monotonicity or
contraction bound on \(\sigma\) is needed for this obstruction.

Thus the exact scalar inertial form used for universal two-column
convergence cannot be obtained by any such coordinate change in the
general two-row case. The statement concerns this specific conjugacy
form, not every possible reduction, energy, or convergence argument.

## 1. A generic differential obstruction

We first prove a calculus lemma. Suppose a \(C^3\) map \(F\)
has diagonal \(T\) with \(T'(x_0)\ne0\), and its frozen
previous-state slice \(y\mapsto F(x_0,y)\) satisfies
\[
\partial_yF(x_0,x_0)=-T'(x_0),\qquad
\mathcal S_yF(x_0,x_0)=0,
\tag{2}
\]
where \(\mathcal Sg=g'''/g'-\tfrac32(g''/g')^2\)
denotes the Schwarzian derivative. Then (1) forces
\(\mathcal ST(x_0)=0\).

The elementary chain rule is
\[
\mathcal S(A\circ B)
=(\mathcal SA\circ B)(B')^2+\mathcal SB.
\tag{3}
\]
It follows by substituting
\((A\circ B)'=A'B'\),
\((A\circ B)''=A''(B')^2+A'B''\), and
\((A\circ B)'''=A'''(B')^3+3A''B'B''+A'B'''\)
in the definition; the mixed terms cancel. All derivatives
appearing in denominators below are nonzero. In particular,
restricting (1) to the diagonal gives
\(h'(T(x_0))T'(x_0)=\sigma'(h(x_0))h'(x_0)\),
which forces \(\sigma'(h(x_0))\ne0\).

First freeze \(x=x_0\) in (1), take its Schwarzian in \(y\),
and evaluate at \(y=x_0\). Equations (2)--(3) give
\[
\mathcal Sh(T(x_0))[T'(x_0)]^2
=\mathcal S\sigma(h(x_0))[h'(x_0)]^2+\mathcal Sh(x_0).
\tag{4}
\]
Here the inner map \(2h(x_0)-h(y)\) has Schwarzian
\(\mathcal Sh(y)\), since a nonconstant affine change of
output leaves the Schwarzian unchanged.

Now restrict (1) to the diagonal, where
\(h(T(x))=\sigma(h(x))\), and take its Schwarzian in \(x\).
At \(x_0\), (3) gives
\[
\mathcal Sh(T(x_0))[T'(x_0)]^2+\mathcal ST(x_0)
=\mathcal S\sigma(h(x_0))[h'(x_0)]^2+\mathcal Sh(x_0).
\tag{5}
\]
Subtracting (4) from (5) proves the lemma.

## 2. The actual matrix-derived map satisfies (2)

Use the positive sums \(A,B,C\) of the
[row-ratio reduction](../row_ratio_reduction/PROOF.md):
\[
F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)},\quad
\partial_yF(x,y)=-\frac{\rho[AC-B^2]}{(B+yC)^2}.
\]
If two column ratios differ, \(AC-B^2>0\). Every frozen
slice is therefore a nonconstant fractional-linear map, with
vanishing Schwarzian: differentiating a map
\((a+by)/(c+dy)\) gives
\(g''/g'=-2d/(c+dy)\),
\(g'''/g'=6d^2/(c+dy)^2\), whose Schwarzian is zero.

Also \(Q=B+xC\) and \(R=A+2xB+x^2C\), so
\(RC-Q^2=AC-B^2\). The diagonal derivative formula gives
\[
T'(x)=\frac{\rho(AC-B^2)}{Q(x)^2}>0,
\]
and hence \(\partial_yF(x,x)=-T'(x)\) exactly.
Thus both hypotheses in (2) hold at every positive point.

Finally, the exact moment-Gram formula in
[the Stieltjes structure proof](../stieltjes_diagonal_structure/PROOF.md)
gives \(\mathcal ST(x)>0\) at every positive \(x\)
whenever at least three column ratios differ. This contradicts
the necessary conclusion of the calculus lemma and proves the
stated local impossibility.

With exactly two distinct column ratios, the Gram determinant
vanishes and this obstruction disappears, consistently with the
known reduction to two proportional column classes. With one
ratio \(T'=0\), the above Schwarzian divisions are not made;
that case is already a constant projective map.
