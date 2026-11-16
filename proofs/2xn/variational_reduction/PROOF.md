# Variational and entropy identities for the two-row recurrence

Agent 2, incorporating Agent 1's column-Bernoulli/KL observation
and Agent 4's convex output-log potential. Exact analytic
identities; no global two-row convergence theorem is claimed.
Recorded **2026-11-16 01:58:01 UTC**; full Lean verification pending.

Let \(K_{1j}=k_j>0,K_{2j}=1\), with positive row masses
\(r_1,r_2\), positive column masses \(c_j\), and common total
\(R=\sum_jc_j=r_1+r_2\). Put
\(a=r_1/R\in(0,1)\), \(\rho=a/(1-a)\), and parameterize
the cumulative row ratio by \(x=e^t\).

## 1. The actual column-feasible matrix and a scalar convex potential

After a complete BDRS step, \(q=c/(K^Tp)\). Cancelling the
common row-factor scale gives exactly
\[
X_{1j}(t)=c_j\frac{k_je^t}{1+k_je^t},\qquad
X_{2j}(t)=c_j\frac1{1+k_je^t}.
\tag{1}
\]
Define
\[
P_j(t)=\frac{k_je^t}{1+k_je^t},\quad
\Phi(t)=\sum_jc_j\log(1+k_je^t),\quad
V(t)=\Phi(t)-r_1t.
\]
Then \(\Phi'=\sum_jc_jP_j\) is the first row mass, and
\(\Phi''=\sum_jc_jP_j(1-P_j)>0\). The function \(V\) is
strictly convex and coercive, since its asymptotic slopes are
\(-r_1<0\) at minus infinity and \(R-r_1=r_2>0\) at plus
infinity. Its unique minimizer is exactly the row-feasible
matrix in (1).

For two such matrices the exact relative-entropy identity is
\[
\operatorname{KL}(X(t)\Vert X(s))
=(t-s)\Phi'(t)-\Phi(t)+\Phi(s)
=D_\Phi(s,t),
\tag{2}
\]
where \(D_\Phi(s,t)=\Phi(s)-\Phi(t)-\Phi'(t)(s-t)\).
This follows by substituting the two Bernoulli entries in (1),
whose column totals agree. It supplies natural candidate kinetic
terms but does not yet show that any such term decreases along
BDRS.

## 2. An exact three-point minimization rule

Use the row-factor gauge
\[
p(t)=\big(e^{(1-a)t},e^{-at}\big),\qquad
g_j(t)=\log(1+k_je^t)-at.
\]
Thus \(r_1\log p_1+r_2\log p_2=0\), and
\(e^{g_j(t)}=k_jp_1(t)+p_2(t)\). For any previous/current
row logs \(u,t\), define
\[
\mathcal J(s;t,u)=\sum_jc_j
\exp\big(g_j(s)-2g_j(t)+g_j(u)\big).
\tag{3}
\]
Then the next row-log state is the unique global minimizer of
\(s\mapsto\mathcal J(s;t,u)\).

To prove this directly, set
\(w_j=c_j\exp(g_j(u)-2g_j(t))>0\). Equation (3) becomes
\[
e^{-as}\left(\sum_jw_j+e^s\sum_jw_jk_j\right).
\]
It is strictly convex and tends to infinity at both ends of
the real line. Its derivative vanishes precisely when
\[
e^s=\rho\frac{\sum_jw_j}{\sum_jw_jk_j}
=\rho\frac{\sum_jc_j(1+k_je^u)/(1+k_je^t)^2}
{\sum_jc_jk_j(1+k_je^u)/(1+k_je^t)^2}.
\]
This is exactly the scalar two-row recurrence, with its positive
denominators. Moreover \(\sum_jc_jg_j(t)=V(t)\).
Thus the original dynamics has a scalar strictly convex static
potential and a precise three-point variational update. A
discrete energy combining them remains to be found.

## 3. Its planar map contracts area, without a convergence conclusion

Use the rational functions \(A(x),B(x),C(x)\) from the
[row-ratio reduction](../row_ratio_reduction/PROOF.md). The next
log state is
\[
f(t,u)=\log\rho+\log(A(e^t)+e^uB(e^t))
-\log(B(e^t)+e^uC(e^t)).
\]
Writing \(x=e^t,y=e^u\),
\[
-\partial_uf(t,u)=
\frac{y(AC-B^2)}{(A+yB)(B+yC)}\in[0,1).
\tag{4}
\]
The numerator is nonnegative by the exact weighted variance
identity. The denominator minus that numerator is
\(AB+2yB^2+y^2BC>0\), proving the strict upper bound.
If two column ratios differ, the numerator is positive.
The current-state derivative is strictly positive in that case,
as shown by the sum-of-squares formula in the row-ratio proof.

Hence the current-first state map \((t,u)\mapsto(f(t,u),t)\)
has determinant \(-\partial_uf\in(0,1)\) in the nondegenerate
case. This is a genuine area contraction, not a norm-contraction
or global-convergence proof. A bounded planar map can have
nonconstant invariant sets despite such an area inequality.

## 4. Relation to the convex output-log potential

The [general output-log potential](../../general/output_log_convexity/PROOF.md)
is
\[
\Psi_{\rm out}(\xi)=\sup_{z>0}
\left[\sum_i r_i\log((Kz)_i)-\sum_jc_je^{-\xi_j}z_j\right].
\]
Its positive-output curve in the row gauge above is
\(\beta_j(t)=\log c_j-g_j(t)\). For every attainable row
ratio \(e^t\in(\rho/k_{\max},\rho/k_{\min})\), in the
nonconstant-ratio case, there is \(z>0\) with
\(r/(Kz)=p(t)\): the desired weighted average of the \(k_j\)
lies strictly between their minimum and maximum, and the overall
positive scale of \(z\) supplies the remaining factor.
At such a point the output-log proof gives
\[
\Psi_{\rm out}(\beta(t))
=\sum_i r_i\log(r_i/p_i(t))-R
=\sum_i r_i\log r_i-R,
\]
because \(\sum_i r_i\log p_i(t)=0\). Thus the output potential
is constant on the attainable curve, while
\(\Psi_{\rm out}(\beta(t))-c\cdot\beta(t)\) restricts to
\(V(t)\) plus a constant. Attainability is essential here; no
constant-value assertion outside that interval is made.

All genuine nonconstant-ratio two-row iterates are eventually inside
this positive row-ratio interval. These identities connect the scalar variational
rule, column Bernoulli entropy, and the general convex output
potential. They provide a route toward an energy proof, but no
Lyapunov dissipation inequality or universal two-row convergence
result has yet been established by them.

## 5. A failed global energy candidate with a natural local metric

At the scaling fixed point let \(P_j=P_j(t_*)\), so the
\(c/R\)-weighted mean of \(P_j\) equals \(a\). The local scalar
Sinkhorn eigenvalue is
\[
\mu=\frac{\operatorname{Var}_{c/R}(P)}{a(1-a)}\in[0,1),
\qquad
V''(t_*)=R a(1-a)(1-\mu).
\]
The squared projective-column log tangent has metric
\(R\operatorname{Var}_{c/R}(P)\). Thus the candidate
\[
\mathcal E(t,u)=V(t)+\tfrac12
\|\Pi_c(\log Q(t)-\log Q(u))\|_c^2,
\qquad Q_j(t)=c_j/(1+k_je^t),
\]
has the local potential/kinetic ratio \((1-\mu)/\mu\) of the
implicit scalar energy, whenever \(\mu>0\). Its global
monotonicity is false: Agent 1 found an exact positive two-row
update with an increase greater than \(1/3\), independently
replayed by Agent 2 at 2026-11-16 02:34:30 UTC with 150-digit
directed interval arithmetic. The full data and checker are in
[the energy obstruction](../projective_log_energy_obstruction/PROOF.md).
This refutes this candidate's global dissipation inequality and
leaves the local metric identity intact. It is not a BDRS
divergence or periodic-orbit claim.

## 6. Exact Jensen gaps and a nonlinear momentum identity

The following further identities were derived by Agent 2 and recorded
**2026-11-16 02:50 UTC**. They do not assert an energy inequality.
Normalize \(R=1\) in this section by dividing all masses and
potentials by their common total. Write
\[
\chi(x)=\sum_jc_j\log(1+k_jx),\qquad
Q(x)=\chi'(x)=\sum_j\frac{c_jk_j}{1+k_jx},\quad
C(x)=-Q'(x)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]
For \(x,y>0\), define the projective logarithmic Jensen gap
\[
J(x,y)=\log\left(\sum_jc_j\frac{1+k_jy}{1+k_jx}\right)
-\sum_jc_j\log\frac{1+k_jy}{1+k_jx}.
\]
Jensen's inequality gives \(J\ge0\), with strictness for
\(x\ne y\) when at least two column ratios differ. The mean
inside the logarithm is exactly \(1+(y-x)Q(x)>0\). Therefore
\[
J(x,y)=\log[1+(y-x)Q(x)]+\chi(x)-\chi(y)
=\log\frac{T(x)+\rho y}{T(x)+\rho x}+\chi(x)-\chi(y).
\tag{5}
\]
It has the same infinitesimal metric as the squared projective
column-log velocity, but includes the full asymmetric logarithmic
correction. Two candidates, with no asserted dissipation, are
\[
E_1(x,y)=\chi(x)-a\log x+J(x,y),\qquad
E_2(x,y)=\chi(x)-a\log x+J(y,x).
\]
The second simplifies to
\[
E_2(x,y)=\chi(y)-a\log x+
\log[1+(x-y)Q(y)].
\tag{6}
\]
Differentiating its previous-state coordinate yields the exact
lag-gradient identity
\[
\partial_2E_2(x,y)
=-\frac{(x-y)[C(y)-Q(y)^2]}{1+(x-y)Q(y)}.
\tag{7}
\]
For the actual next state \(z=F(x,y)\), use
\(A+yB=1-(x-y)Q-x[B+yC]\) and
\(B+yC=Q-(x-y)C\) to obtain
\[
\frac{\rho}{z+\rho x}
=Q(x)-\frac{(x-y)[C(x)-Q(x)^2]}{1+(y-x)Q(x)}.
\tag{8}
\]
All denominators are positive; the second is a mean of the
positive ratios in (5), and \(B+yC>0\).

There is also a convenient exact log-coordinate form of (8).
For \(t=\log x\), let
\[
p(t)=\sum_jc_j\frac{k_je^t}{1+k_je^t}\in(0,1),\quad
v(t)=\operatorname{Var}_c\left(\frac{k_je^t}{1+k_je^t}\right),
\quad\mu(t)=\frac{v(t)}{p(t)[1-p(t)]}\in[0,1).
\]
Here \(p'=p(1-p)-v>0\). Since
\(T(x)=\rho x[1-p(t)]/p(t)\), direct differentiation gives
\(\mu(t)=xT'(x)/T(x)\) at every positive state, not only
at the fixed point.

For \(b\in(0,1)\) define the strictly convex velocity function
\[
\psi_b(v)=\log(1-b+be^{-v})+bv,\qquad
\psi_b'(v)=\frac{b(1-b)(1-e^{-v})}{1-b+be^{-v}}.
\]
Multiplying (8) by \(x\) and using
\(a=\rho/(1+\rho)\) gives exactly
\[
\boxed{\quad
\psi_a'(\log z-\log x)+[p(\log x)-a]
=\mu(\log x)\,
\psi_{p(\log x)}'(\log x-\log y).
\quad}
\tag{9}
\]
Indeed the right side is
\((1-y/x)v(t)/[1-p(t)+(y/x)p(t)]\), while the first
term on the left is \(a(z-x)/(z+\rho x)\).
This is a nonlinear momentum balance with strictly convex
velocity terms, a strictly increasing row-balance force, and
an explicitly constrained coefficient \(\mu\in[0,1)\).
It is an exact identity, not a global stability theorem.

Both corrected candidates also fail global monotonicity. An exact
positive five-column input gives increases greater than \(3/50\)
and \(3/2\) for \(E_1,E_2\), respectively, certified by 150-digit
directed intervals and independently replayed at 02:50:56 UTC.
See [the Jensen-energy obstruction](../jensen_energy_obstruction/PROOF.md).
All identities (5)--(9) remain valid; no dissipation or convergence
conclusion is inferred from them.
