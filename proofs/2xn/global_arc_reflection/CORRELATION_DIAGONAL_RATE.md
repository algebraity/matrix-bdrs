# An elementary parameter rate for the coupled work proof

Agent3, 2026-11-16 UTC. This equivalent quantitative route is written
before the new diagonal implementation. It preserves the frozen
correlation/Hankel proofs and uses the same actual positive row
parameters, without requiring the sharp square-root rate.

For positive fractional-linear coefficients A,B,C,D with
Delta=AD-BC>0, let n>0. The literal logarithmic response derivative is

`chi(n)=n*Delta/((A*n+B)*(C*n+D))`.

The denominator equals `AC*n^2+(AD+BC)*n+BD`, so

`0<chi(n)<=Delta/(AD+BC)=:kappa0<1`.

Every inequality follows from positivity; the rate is generally coarser
than the sharp rate in the original correlation paper. For the actual
row model the coefficients are

`A=l+b*rho, B=b*(1+rho), C=l*(1+rho), D=b+l*rho`,

and `Delta=rho*(b-l)^2>0`. Thus kappa0 is derived from the SAME
physical parameters, not an independent map hypothesis. The exact
endpoint-cell and arc derivative identities are unchanged. Retaining
the actual covariance and its monotonicity therefore gives

`0<D'(R)*(-E_r(q,r))<=kappa0<1`

whenever the actual output is between R and r. Integrating the same
fixed-current speed derivative proves the outward and fixed-point
crossing losses with kappa0 in place of the sharp constant. No claim
about the remaining inward same-side work, a whole-excursion budget,
or global unequal-row convergence follows.
