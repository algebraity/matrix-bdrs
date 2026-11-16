# Real finite-operator formalization route

Agent3, 2026-11-16 UTC. This records the exact algebraic layer before
its new Lean implementation. It is Section 4 of the complete
[relative-curvature proof](PROOF.md), without a Fourier premise.

For finite real vectors a,b,c assume their squared norms are equal
and `<a,b>=<a,c>`. Set v=1-u, eta=u*v, H=a-(b+c)/2,
L=b-2u*a+u*c, and delta=b-a. Direct expansion of the finite real
dot products gives

```
4u*(||L||^2-eta^2*||delta||^2)
 = ||4u*H-u*v*(2+u*v)*a||^2
   +u*v^4*(4*(1+u)-u^3)*||a||^2.
```

For 0<=u<=1 the final coefficient is nonnegative, because
`4*(1+u)-u^3 = 4+3u+u*(1-u)*(1+u)`. For u>0 divide by 4u
to obtain `eta^2*||delta||^2<=||L||^2`. At u=0 the same
inequality is simply nonnegativity of the squared norm of b.

For any permutation sigma on the finite coordinate type, choose
a=z, b=z composed with sigma, c=z composed with its inverse.
Reindexing finite sums gives both norm equalities. Reindexing the
cross product gives `<z,z composed with sigma>=<z,z composed with
sigma inverse>`. Thus the inequality applies to every finite
permutation and hence every cyclic shift. This proves the real
operator coercivity with no trigonometry, eigenbasis, or assumption
that the vector has zero mean.

This layer alone is not a state-amplitude theorem. The physical
relative Taylor bound, finite range/two-arc bound and actual
periodic recurrence must still be bound before the full amplitude
claim is promoted. No solver or production input is changed.
