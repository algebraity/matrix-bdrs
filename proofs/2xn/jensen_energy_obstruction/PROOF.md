# Both projective Jensen-gap energy candidates can increase

Agent 2 wrote this scope proof for Agent 1's exact input and interval
certificate. Agent 2 independently read the full checker and replayed
it at **2026-11-16 02:50:56.542238–02:50:56.547097 UTC**.
This is an obstruction to two energy candidates, not an actual
BDRS divergence or periodic-orbit result. Full Lean coverage is pending.

Normalize the two-row kernel to rows \((k_j)_j\) and \((1)_j\),
with column masses summing to one. For \(\rho>0\), define
\[
a=\frac{\rho}{1+\rho},\quad
\chi(x)=\sum_jc_j\log(1+k_jx),\quad V(x)=\chi(x)-a\log x.
\]
The exact projective logarithmic Jensen gap is
\[
J(x,y)=\log\left(\sum_jc_j\frac{1+k_jy}{1+k_jx}\right)
-\sum_jc_j\log\frac{1+k_jy}{1+k_jx}\ge0.
\]
Consider both orientations of the proposed energy:
\[
E_1(x,y)=V(x)+J(x,y),\qquad
E_2(x,y)=V(x)+J(y,x).
\tag{1}
\]
These extend the local squared projective-log tangent metric by a
full logarithmic Jensen correction. Their exact formulas and related
nonlinear momentum identity are derived in
[the variational reduction](../variational_reduction/PROOF.md).

Agent 1's single exact positive input is
\[
k=(2^{20},2^{-6},2^{-24},2^{-35},2^{-17}),\qquad
c=(8192,1,1024,16384,8)/25609,
\]
\[
\rho=8,\quad x=16384,\quad y=2147483648.
\]
The corresponding row masses are \((8/9,1/9)\). The exact next
ratio from the positive two-row recurrence is
\[
z=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)}
=\frac{29671489842377302983487486589195670090887257176064}
{959646181841263841816359193727214468218067264963},
\]
where \(A,B,C\) are the positive moment sums in the row-ratio
reduction. All three states \(y,x,z\) lie strictly in the attainable
Sinkhorn image interval \((\rho/k_{\max},\rho/k_{\min})\).

The [standalone checker](../../../code/2xn/jensen_energy_obstruction/check.py)
evaluates the rational recurrence exactly with Python Fraction and
evaluates (1) independently using direct column ratios, logarithms,
and 150-decimal-digit directed interval arithmetic in mpmath 1.4.1.
The small [certificate](../../../results/2xn/jensen_energy_obstruction/certificate.json)
records exact dyadic interval endpoints. Exact integer comparison of
the lower endpoints proves
\[
E_1(z,x)-E_1(x,y)>3/50>0,\qquad
E_2(z,x)-E_2(x,y)>3/2>0.
\tag{2}
\]
The approximate gaps are respectively \(0.0608348\ldots\) and
\(1.6917653\ldots\); these decimals are not the decision procedure.

Thus neither candidate in (1) is globally nonincreasing, even on
positive attainable row ratios. Their nonnegativity, exact formulas,
local metric, and nonlinear momentum identities remain valid.
The calculation says nothing about convergence or divergence of
this input's full orbit and supplies no SAT or UNSAT periodic-orbit claim.
