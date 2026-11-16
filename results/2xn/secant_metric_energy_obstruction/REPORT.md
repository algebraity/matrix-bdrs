# Corrected secant-metric energy increases on an unequal-state update

The proposed energy

    E(t,u)=V(t)+(H(t)-H(u))^2/2,
    H'=sqrt(mu*(p-a)/(logit(p)-logit(a))),

with the continuous extension at p=a, increases by **more than 1/8**
on a positive two-by-two original BDRS step. This rejects general
one-step monotonicity of this candidate. The two-column algorithm
itself is already proved convergent; no algorithmic nonconvergence
or periodic orbit is claimed.

The exact data are

    w=2^(-80), K=[[w^2,1],[1,1]],
    r=(1/2,1/2), c=(w,1-w), rho=1,
    previous scalar y=2, current scalar x=8/w=2^83.

The positive original input and initial multiplier are the rational
arrays M=diag(x,1) K diag(q(x)) and v=q(x)/q(y), where
q_j(z)=c_j/(1+k_j*z). Their exact entries, column sums and original
row update are recorded in the [finite certificate](certificate.json).
All three scalar states are strictly inside the attainable interval.

The [complete five-section proof](../../../proofs/2xn/secant_metric_energy_obstruction/PROOF.md)
was written before the checker. It uses the exact bound
mu(r)<=w*exp(r), a lower bound for logit(p) on the late segment,
and elementary logarithm inequalities. These give old metric length
less than 3/4, hence old kinetic energy less than 9/32. The actual
potential gain exceeds 3/7-55w/56. Dropping the nonnegative new
kinetic energy gives an energy increase exceeding
33/224-55w/56>1/8. No numerical quadrature, logarithm or square-root
approximation is required.

The standalone [exact checker](../../../code/2xn/secant_metric_energy_obstruction/check.py)
passed from **2026-11-16 15:06:34.067622 through 15:06:34.068223 UTC**.
It checks the physical rational step and every finite rational
premise used by the proof. Its integer/Fraction arithmetic is
unbounded; there is no parameter box, interval precision, solver,
solver variable, solver assertion, or period search. It does not
numerically evaluate the metric integral in place of the proof.

The valid [from-rest dissipation theorem](../../../proofs/2xn/secant_metric_diagonal_dissipation/PROOF.md)
is unchanged. Independent source/math audits retain their own
adjacent receipts. Specialized Lean binding is pending and no new
compiler or search worker was launched for this failed candidate.
This result does not settle eventual monotonicity, energies over
several steps, another metric, or universal two-row convergence.
