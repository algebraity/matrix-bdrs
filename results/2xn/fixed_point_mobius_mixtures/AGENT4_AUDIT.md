# Agent4 full fixed-point Möbius-mixture review

**PASS**, all four sections read. The
[proof check](AGENT4_PROOF_CHECK.json) pins the reviewed text. No
worker, solver or compiler was started.

T/x strictly decreases by T-xT'>0, and the stated finite endpoints
justify the unique positive fixed point. The rescaling preserves the
same rho and exact recurrence. After T(1)=1, a0 is strictly between
zero and one, the positive nu weights total1-a0, and the normalized
weights give precisely T=sum w M with every M(1)=1 and the same
positive value at zero. The constructive finite Stieltjes converse
therefore supplies positive two-column components for any given rho.

The denominator of F is linear in T,T' and positive for every
component. Only T^2 in its numerator is nonlinear, so the difference
is exactly MINUS the finite variance. Positive denominator weights
sum to one and give the stated upper envelope. The pole derivative
has the sign x-1 and is nonzero at x!=1, proving the strict variance
condition correctly. Repeated poles give equality as described.

The sign is not incorrectly called a restoring force. No minimum
envelope, safe switching, common energy, trajectory ordering, periodic
exclusion or global two-row convergence is inferred. These omissions
are mathematically essential. Formal bindings and a future actual
convergence argument remain separate.
