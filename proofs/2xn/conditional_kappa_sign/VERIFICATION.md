# Exact Hankel derivative and same-physical conditional sign: Lean verification

Agent3, 2026-11-16 UTC. The complete canonical 21-module empty-cache
rebuild PASSED at 19:27:23.565938 UTC. The coordinator's independent
rebuild is recorded separately. This document is outside the frozen
source manifest.

## Exact scope and guards

For arbitrary finite positive weights, the adjacent moment minors and
three-by-three Hankel determinant are linked to their actual finite Gram
matrices. They are nonnegative. Two distinct ratio VALUES make the first
minor positive; three distinct ratio VALUES make the Hankel determinant
positive. Other repeated values are allowed. Positivity is proved from
the finite data, rather than required for an unrelated matrix.

For the SAME weights `a_i/(1+k_i*t)^p`, at every positive `t` and integer
`p>=1`, the full ratio derivative is

`L_p' = -p * M_(p-1),1 * H_(p+1) / D0_p^2`.

The quotient rule requires a positive first minor, supplied by the two
distinct-value witness. Its coefficient is nonpositive, and strictly
negative with three distinct values. The positive-domain strict
antitone theorem is proved as well. No division or strictness assertion
is applied across a one-support zero denominator.

For positive physical two-row ratios and masses, at current `x` and
lag `y` use exactly `w_i=c_i/((1+k_i*x)^2*(1+k_i*y))`. The actual physical
products satisfy

`kappa1-kappa0 = (x-y)^2*D0/W0^2 * Z(x,y)`,

where `Z=(W0/W1)^2-D1/D0`. At three distinct ratio values, `Z` is
strictly increasing in positive lag while the current is held FIXED.
The literal output defect of the SAME physical map, at arbitrary
positive row ratio, is

`log F(x,y) - 2 log F(x,x) + log F(y,y)`.

Its positive and negative signs equal those of `Z` away from the forced
diagonal zero `x=y`, with the positive-minor guard explicit. A client
propagates a positive actual defect to larger lags at the same current,
retaining both diagonal exclusions. The `p=1` lag and `p=2` current
derivatives of the SAME physical minor ratio are also exported.

This does not say the actual defect itself is monotone in lag. It does
not assign a sign to the CURRENT derivative of `Z`, whose ordinary-ratio
term also changes. It supplies no inter-current work budget, one-step
energy descent, velocity or forcing decay, new period exclusion,
unrestricted convergence theorem, solver verdict or production query
change. All previous frozen proofs and runtime inputs are unchanged.

## Complete chain

The [original factorization](PROOF.md), [all-class proof](ALL_CLASS_MONOTONICITY.md),
[direct derivative proof](DETERMINANT_DERIVATIVE.md) and
[formal route](FORMAL_DETERMINANT_ROUTE.md) precede implementation.

- `HankelAlgebra` proves the universal minor, quotient and product
  polynomial identities by real ring algebra.
- `GramMoments` proves finite positive-semidefinite Gram structure and
  strict positive definiteness from two or three distinct values. The
  coefficient-zero arguments use exact linear/quadratic roots.
- `PowerMoments` binds the actual finite derivatives, successor moment
  relation, positive bracket and all support-sensitive positivity.
- `PowerRatioDerivative` closes the guarded quotient rule and strict
  positive-domain antitonicity of that same moment ratio.
- `PhysicalConditionalMoments` binds the exact physical sums and both
  reciprocal products, proves their factorization, and specializes the
  all-column strict lag sign ordering.
- `ConditionalSignClients` connects the literal physical `F` defect to
  those same products, exports both sign equivalences and positive-sign
  propagation, and binds the literal `p=1,2` derivative families.

No spectral monotonicity, inverse interpolation or finite sample is used
as a substitute for a proof. Standard Mathlib Gram determinant APIs
provide the finite positive matrix facts and are checked through their
ordinary kernel dependencies.

## Frozen source and validation

[LEAN_SOURCE_MANIFEST.json](../../../results/2xn/conditional_kappa_sign/LEAN_SOURCE_MANIFEST.json)
has SHA256 `62eeb1c32ae93652b901051d001eb9d0720ab5e0313a5362d9340ab1d3f918a1`.
It pins 29 files, the exact 21-module import closure, six new bodies and
fifteen named final theorems in `BDRS.ConditionalMoments`. The canonical
[driver](../../../code/2xn/conditional_kappa_sign/check_lean.sh) compiles
every module with one compiler thread.

All new modules compiled individually, and all fifteen final named
theorems reported exactly `propext`, `Classical.choice`, `Quot.sound`.
The fresh complete whole21 replay ran from **19:24:40.808977 to
19:27:23.565938 UTC** in `.work/agent3-conditional-moments-cold-isolated`,
with an empty project object cache and its own unique log. Its
[final receipt](../../../results/2xn/conditional_kappa_sign/AGENT3_REBUILD.json)
checks process exit zero, all 21 ordered compiler exits and nonempty
objects, all 29 main/copied frozen hashes, both manifest hashes,
55 allowed-axiom reports and all fifteen named final theorems. Each final
theorem uses exactly the standard three axioms.

Independent full source/hash gates and the coordinator's separate
rebuild are recorded in the [result-side audit](../../../results/2xn/conditional_kappa_sign/LEAN_AUDIT.md)
as their final receipts become available. The separate coordinator run is
not inferred from Agent3's completed cold replay.

## Coordinator independent canonical rebuild

The coordinator independently ran the unchanged complete canonical21
entry point in an empty private project cache from
**19:27:21.428883 to 19:30:10.625277 UTC**. The separate
[ROOT_REBUILD.json](../../../results/2xn/conditional_kappa_sign/ROOT_REBUILD.json) checks all 29 main/copied frozen hashes,
all 21 compiler exits in dependency order, all nonempty module objects,
55 allowed-axiom reports and all fifteen final theorem reports. This
was a complete cold build, separate from Agent3's project cache.
