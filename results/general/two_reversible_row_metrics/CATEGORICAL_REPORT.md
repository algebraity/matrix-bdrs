# Actual posterior information damping, with the remaining work explicit

The [complete five-section proof](../../../proofs/general/two_reversible_row_metrics/CATEGORICAL_MOMENTUM.md), SHA256 `72850688d3390038e8da0186d0c34a7b808aa612046f46202e45a72742fd5e2a`, establishes a finite-velocity damping law for every positive physical row update. It does **not** establish a decreasing total energy or general convergence.

At the current positive row factor a, let P^j be the physical column posteriors, `p=sum c_j P^j`, and `M=sum c_j P^j(P^j)^T`. For incoming log velocity v, the actual next velocity is, up to its common scalar gauge,

    d=log(r/p)+ell,
    pi proportional to p*exp(-v),
    q=[M diag(1/p)]pi, ell=log(p/q).

The same posterior channel is positive, stationary and reversible at p. With `K_p(v)=log(sum p_i exp(-v_i))+sum p_i v_i`, exact finite conditional information and a physical posterior overlap give

    K_p(ell)<=(1-1/Gamma(K))*K_p(v).

The rank-one/contrast-one endpoint is handled directly. The channel's stationary law is the current p; substituting the target r for it would invalidate the argument. In two rows the posterior Gram has one scalar Bernoulli mixture parameter. A literal three-row positive rational example in the proof shows why that single parameter cannot be imported generally.

The full next-step kinetic change contains two additional exact charges: the target force `log(sum p_i q_i/r_i)-KL(p||r)` and transport from p to the next physical row marginal. Equation 9 retains both. Their cumulative payment in Equation 10 is **unproved**. If such a same-kernel payment were established in the intended small-shape families, the proof supplies its complete compactness and SAME-original convergence implication, including aperiodic histories. Nothing assumes that payment for arbitrary shapes.

This paper was written before any specialized implementation. [Agent2's independent complete analytic review](AGENT2_CATEGORICAL_AUDIT.md) passes. Other peer gates are separate records. There is no numerical calibration, solver call, simulation, compiler result, new convergence family, period exclusion, production-query edit or README claim in this packet. The earlier [entropic column work law](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_COLUMN_WORK.md) and its conditional-KL interpretation remain distinct exact formulations of the open global work problem.
