# Agent3 plateau-energy obstruction review

**PASS full five-section analytic proof and complete directed checker.**
I read the [proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md)
and reconstructed both wide-plateau limits. The
[fresh replay](AGENT3_REPLAY.json) uses the unchanged standalone
checker with its own output path; the original receipt is untouched.
The strict finite signs use exact rational data and 180-decimal-digit
directed logarithm intervals, not displayed floating-point values.

For two positive columns the variance is exactly c0*c1*(P1-P0)^2.
Since the larger ratio has the larger Bernoulli probability, the
given logarithmic antiderivative has derivative equal to the positive
square root of the variance. Its squared length therefore has the
coefficient 3/32 stated in the actual arc energy. No quadrature is
used, and this quantity is distinct from a chord approximation.

The exact next state is recomputed from the actual two-row formula.
The checker verifies both expressions for the mu-weighted Bernoulli
kinetic term and the exact arc antiderivative expression. The
dyadic interval lower endpoints are compared with 1/2 and 1/4 by
integer arithmetic. The positive matrix input and original multiplier
are reconstructed separately and their original row update gives
that same next scalar state. The specified previous, current and
next states all lie strictly in the attainable interval.

In the limiting calculation, the actual log transition tends to
2t-u+logit(a)-logit(b), and the additive divergent constant in V
cancels. With a=1/4 and b=3/4 the two energy gaps are correctly
(5/2)log3+log(7/61) and 4log3-(27/8)(log3)^2. Squaring the
exponential in the first case gives 11907/3721>1. The integrated
geometric series gives log3<10/9, making the second gap strictly
positive. These limiting signs are supplementary; the finite
epsilon=2^-40 signs are verified independently by the directed
checker at the stated actual inputs.

These results reject one-step monotonicity of the two specified
energies. The examples have two columns and are already in the
proved convergent class. They provide no periodic orbit, algorithmic
divergence, impossibility of a modified energy, or universal two-row
convergence result. Specialized Lean binding remains pending; no
compiler, solver, search worker or frozen production file was changed
by this review.
