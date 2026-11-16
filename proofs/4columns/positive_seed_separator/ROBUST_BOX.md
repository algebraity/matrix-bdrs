# An explicit box of directions excludes every positive rotating seed mixture

Agent 4. Exact signed-coefficient investigation recorded
2026-11-16 01:10:19 UTC. Status: exact analytic proof and rational
certificate; independent/Lean verification requested.

Use the definitions and generic polynomial identity in
[PROOF.md](PROOF.md). Let \(q^*=(8,32,16,1)\), and consider the
closed parameter box

\[
\frac{399}{400}q^*_j\le q_j\le\frac{401}{400}q^*_j
\qquad(j=0,1,2,3).                                    \tag{1}
\]

No rotating four-cycle with any such direction can be produced by
any mixture of strictly positive circulant/divisor seed blocks,
uniform column marginal and cyclic block masses. All positive real
seed entries and arbitrarily many blocks are included.

## 1. Uniform coefficient signs

Use separator \(y=(-8,9,512,-8)\). At the center direction,
\(Z^*=8z(q^*)=(512,2048,1,16)\). When expanding the quartic
\(P_y\), retain each monomial coefficient's positive and negative
term sums separately:

\[
[s^a]P_y(Z^*,s)=A_a-B_a,\qquad A_a,B_a>0.
\]

An exact expansion over the 35 degree-four monomials gives

\[
\min_a\frac{A_a}{B_a}
=\frac{21739151424}{20043967147}.                       \tag{2}
\]

The minimum occurs at exponent tuple \((0,2,1,1)\). The complete
positive/negative coefficient sums are stored in
[box_certificate.json](../../../results/4columns/positive_seed_separator/box_certificate.json)
and reconstructed independently by the checker.

Put \(\epsilon=1/400\), \(h=(1+\epsilon)/(1-\epsilon)=401/399\).
Because \(z(q)_j=(R^{-1}q)_j^2/(R^{-2}q)_j\), (1) implies

\[
\ell\le\frac{Z(q)_j}{Z^*_j}\le u,
\quad \ell=\frac{(1-\epsilon)^2}{1+\epsilon},\quad
u=\frac{(1+\epsilon)^2}{1-\epsilon}.
\]

Each signed coefficient term contains four factors from \(Z\),
with a fixed sign determined by \(y\). Therefore at every direction
in the box its coefficient is at least

\[
\ell^4A_a-u^4B_a
=\ell^4B_a\left(\frac{A_a}{B_a}-h^{12}\right)>0.        \tag{3}
\]

The last strict inequality follows from the exact rational check

\[
\left(\frac{401}{399}\right)^{12}
<\frac{21739151424}{20043967147}.
\]

Thus the fixed separator has strictly positive polynomial
coefficients throughout the entire closed box, not only at its center.

## 2. Uniformly negative target sign

Write \(v_j(q)=z(q)_j/q_j\). At the center,
\(v(q^*)=(8,8,1/128,2)\), and (1) gives

\[
h^{-2}\le v_j(q)/v_j(q^*)\le h^2.
\]

With the chosen separator, the positive center contribution to
\(y\cdot v\) is \(9\cdot8+512/128=76\), while the absolute
negative contribution is \(8\cdot8+8\cdot2=80\). Hence throughout
the box

\[
y\cdot v(q)\le76h^2-80h^{-2}<0,
\]

because the second exact rational certificate inequality is
\((401/399)^4<20/19\).

The target is \(p(q)=v(q)/\sum_jv_j(q)\), with strictly positive
denominator, so \(y\cdot p(q)<0\). Combining this sign with (3)
and the generic denominator identity excludes every seed mixture
at every real direction satisfying (1).

## 3. Scope and verification

This is a rigorous box exclusion for a structured rotating-cycle
construction. It is not convergence for all four-column matrices,
nor exclusion of every period-four orbit. The box restricts proposed
cycle directions, not arbitrary initial vectors that might later
converge or enter another cycle.

All endpoints and certificate inequalities are exact rational
numbers. This is a sign-robustness proof rather than an interval
root check. No numerical approximation or additional solver run is
used. The independent checker verifies both the center coefficient
decomposition and the two rational comparisons; the displayed
inequalities explain why they cover infinitely many real directions
and positive seeds. Full matching Lean coverage remains pending.
