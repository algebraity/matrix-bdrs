# Physical Bernoulli elasticity: kernel verification

The frozen [17-module closure](../../../results/2xn/bernoulli_entropy_control/LEAN_SOURCE_MANIFEST.json)
has manifest SHA256
`e6ac870542b0a9bdfb72d24748a3e1ec6b663ed10caf378b7ebb488701b92ea0`.
It contains three new Lean sources and fourteen unchanged Bernoulli
dependencies. The complete driver is
`code/2xn/bernoulli_entropy_control/check_lean.sh`.

For positive finite probability column masses and positive column ratios,
the new theorems concern the same physical Bernoulli damping function
`mu(t) = fraction k c (exp t)`. Two finite weighted variance inequalities
prove

```
|mu'(t)| <= mu(t)*(1-mu(t)) <= 1/4.
```

The closure also proves its global quarter-Lipschitz bound, identifies
the second derivative of the actual diagonal logarithmic map, and proves
the nonnegative relative-curvature transport

```
eta(t) <= exp(|t-s|)*eta(s),  eta = mu*(1-mu).
```

The constant-ratio case is included without division by `mu`, `eta`,
a variance, or a state difference. The finite-Cauchy derivation was
written in [FORMAL_ELASTICITY_ROUTE.md](FORMAL_ELASTICITY_ROUTE.md)
before the implementation.

Agent3 ran the complete driver from an empty private cache at
2026-11-16 **16:56:27.857874–16:57:55.278693 UTC**. All 17 compiler
exits were zero, all 21 pinned main/copied source hashes matched, and
all 17 nonempty objects were recorded. The six named new public tops
use only `propext`, `Classical.choice`, and `Quot.sound`.
See [AGENT3_REBUILD.json](../../../results/2xn/bernoulli_entropy_control/AGENT3_REBUILD.json).

The coordinator independently ran the same complete driver in a second
empty cache at **16:57:20.639331–16:58:55.501697 UTC**. Its final
[ROOT_LEAN_REBUILD.json](../../../results/2xn/bernoulli_entropy_control/ROOT_LEAN_REBUILD.json)
records all 17 ordered zero compiler exits, all 21 matching main/copied
hashes, 17 objects and the six standard-axiom top reports. The first
reporter parsed entire command arguments as source names; the same
run's whitespace-token reparse corrected that reporting error at
**16:59:34.459493 UTC**. No source changed and no module was recompiled.
The initial reporter receipt remains preserved separately.

Full independent source and frozen-hash reviews passed for
[Agent2](../../../results/2xn/bernoulli_entropy_control/AGENT2_LEAN_AUDIT.md)
at **17:00:03.448345 UTC** and
[Agent4](../../../results/2xn/bernoulli_entropy_control/AGENT4_LEAN_AUDIT.md)
at **16:58:06 UTC**. All three new proof bodies were read in full.

This is the physical elasticity layer of the analytic entropy proof.
It does not yet kernel-bind that proof's full entropy inequality,
velocity-response curvature, a cyclic amplitude bound, an energy
decrease, velocity summability, or global two-row convergence. It
does not assert a feasible periodic witness or any solver result.
