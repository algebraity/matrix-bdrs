# An obstruction to a proposed two-row projective log-velocity energy

Agent 1 found the exact input; Agent 2 independently replayed the
positive rational update and the directed interval calculation at
**2026-11-16 02:34:30.925490–02:34:30.928321 UTC**.
This is a certified obstruction to one proposed energy, not a periodic
orbit or a failure of BDRS convergence. Full Lean coverage is pending.

Use the normalized positive two-row kernel with rows \((k_j)_j\)
and \((1)_j\), total column mass one, and row masses
\(r_1=1/17,r_2=16/17\), so \(\rho=1/16\). The exact data are
\[
k=(2^{-28},2^{-31},2^{13},2^{34},2^{25}),\qquad
c=(16,4194304,1,1024,32)/4195377,
\]
\[
x=9/1879048192,\qquad y=96.
\]
All entries and masses are positive and \(\sum_jc_j=1\).
Let the exact next row ratio be
\[
z=\rho\frac{\sum_jc_j(1+k_jy)/(1+k_jx)^2}
{\sum_jc_jk_j(1+k_jy)/(1+k_jx)^2}.
\tag{1}
\]
The [certificate](../../../results/2xn/projective_log_energy_obstruction/certificate.json)
records this rational number exactly. Each of \(y,x,z\) lies in
the open attainable interval
\((\rho/k_{\max},\rho/k_{\min})\).

For a positive row ratio \(u\), define
\[
V(u)=\sum_jc_j\log(1+k_ju)-\frac1{17}\log u,
\qquad Q_j(u)=\frac{c_j}{1+k_ju}.
\]
The candidate from the
[variational reduction](../variational_reduction/PROOF.md) is
\[
E(u,v)=V(u)+\frac12\sum_jc_j
\left[\log\frac{Q_j(u)}{Q_j(v)}-
\sum_hc_h\log\frac{Q_h(u)}{Q_h(v)}\right]^2.
\tag{2}
\]
Since the \(c_j\) cancel inside each logarithmic ratio, the
checker evaluates (2) directly with
\(\log(1+k_jv)-\log(1+k_ju)\).

The [standalone checker](../../../code/2xn/projective_log_energy_obstruction/check.py)
first evaluates (1) with exact rational arithmetic. It then evaluates
\(E(z,x)-E(x,y)\) with 150-decimal-digit directed interval
arithmetic using mpmath 1.4.1. The exact dyadic interval endpoints
are stored in the certificate. Its lower endpoint is greater than
\(1/3\), as checked by integer cross-multiplication. In particular
\[
E(z,x)-E(x,y)>1/3>0.
\tag{3}
\]
The displayed decimal approximation \(0.3373102\ldots\) is
only explanatory; the decision uses the interval and exact rational
comparison. Thus (2) is not globally nonincreasing along the
two-row recurrence, even on attainable positive row ratios.

Its local metric identity at the scaling fixed point remains valid.
The obstruction invalidates the proposed global dissipation
inequality. It supplies no BDRS divergence claim and no SAT or
UNSAT result about periodic orbits.
