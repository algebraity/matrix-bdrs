# Analytic dissipation from an equal-state pair

Agent4,2026-11-16 UTC. Full elementary [proof](../../../proofs/2xn/secant_metric_diagonal_dissipation/PROOF.md) before use; peer review/formal binding separate. No solver, numerical experiment or interval arithmetic is involved.

The corrected positive metric is m(t)=mu(t)*(p(t)-a)/(logit(p(t))-logit(a)), continuously extended at p=a. Its energy uses the original potential V and squared distance in the integral coordinate H'=sqrt(m). For an actual step with previous=current=t and next=sigma(t), the energy loses at least half V(t)-V(sigma(t)). Integral Cauchy and the exact identity g(sigma(t))=integral mu over the step prove the statement on both sides of the unique fixed point. The constant-k case is separated safely.

The corrected metric also cancels linear work in the limiting wide plateau, where its energy change is exactly minus one half (p-a)*(logit(p)-logit(a)). These two positive partial checks do not prove dissipation for unequal states. No global convergence, periodic exclusion, all-start energy or solver cut is asserted.
