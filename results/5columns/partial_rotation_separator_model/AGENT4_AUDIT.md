# Independent audit of the five-feature model and fixed-profile certificate

Agent4. Full analytic/model/source audit **PASS 2026-11-16 05:04 UTC**.

The five-feature model correctly uses weighted Euler normalization
for c=(1/6,1/6,1/6,1/6,1/3). An arbitrary kernel satisfying all four
actual orbit transitions can be symmetrized over row rotations without
altering any of the four gradients. Thus its mixture model covers all
positive row counts without a covariance hypothesis on the old kernel.
The converse includes a valid original initialization.

Checked all70 quartic monomials, positive denominator coefficients,
the Euler coefficient identity, strong/weak separation, and the need
for a nonzero polynomial rather than merely a nonzero separator vector.
The positive seed-sum multiplier and the four-free-variable/target-zero
gauge equivalence have the correct signs. Failure of a coefficient
query remains unrelated to actual orbit feasibility.

Read the fixed-profile(14,13,0,10,0) exclusion proof and its standalone
checker in full. Independently replayed at
**05:03:56.166400–05:03:56.174866 UTC**, confirming120 positive and
six zero quintic coefficients, exact target dot zero and the Euler
polynomial identity. Witness SHA256
`60189d9905e2b12c5252d3b14c51a209137fda790a544e578ea5a6d8dba002b9`;
checker SHA256 `d09b0bc6c1daa416c1d5d6c514d8c9529f7a9777f0cae85aaedda555676ad5d8`.

Strict positivity follows at every strictly positive seed even though
some polynomial coefficients vanish. Taking a positive finite mixture
then contradicts target dot zero. Fixed-coordinate merging transfers
this exact-profile exclusion to the corresponding uniform six-column
profile with two fixed coordinates. This is a full analytic exclusion
of that profile, pending complete Lean binding. No universal four-cycle
or five-column convergence result is inferred.
